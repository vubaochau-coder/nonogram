#!/usr/bin/env python3
"""Prints the next build number (versionCode) shared by Store build and
Distribute: the largest number used on either side, plus one.

- Store side: tags `v<x.y.z>+<n>` on origin (one per store build).
- Firebase side: `buildVersion` of the releases on Firebase App Distribution.

Env: SERVICE_ACCOUNT_JSON (service account allowed to read App Distribution),
     FIREBASE_APP_ID. Standard library only (signs the OAuth token with
     openssl), so the runner needs no pip install.
"""

import base64
import json
import os
import re
import subprocess
import sys
import tempfile
import time
import urllib.parse
import urllib.request

API = "https://firebaseappdistribution.googleapis.com/v1"
SCOPE = "https://www.googleapis.com/auth/cloud-platform"


def store_max() -> int:
    out = subprocess.run(
        ["git", "ls-remote", "--tags", "origin", "v*"],
        check=True, capture_output=True, text=True,
    ).stdout
    numbers = [int(m) for m in re.findall(r"refs/tags/v[^+\s]*\+(\d+)$", out, re.M)]
    return max(numbers, default=0)


def b64url(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()


def access_token(account: dict) -> str:
    now = int(time.time())
    header = b64url(json.dumps({"alg": "RS256", "typ": "JWT"}).encode())
    claims = b64url(json.dumps({
        "iss": account["client_email"], "scope": SCOPE,
        "aud": account["token_uri"], "iat": now, "exp": now + 600,
    }).encode())
    unsigned = f"{header}.{claims}"
    with tempfile.NamedTemporaryFile("w", suffix=".pem") as key:
        key.write(account["private_key"])
        key.flush()
        signature = subprocess.run(
            ["openssl", "dgst", "-sha256", "-sign", key.name],
            input=unsigned.encode(), check=True, capture_output=True,
        ).stdout
    body = urllib.parse.urlencode({
        "grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
        "assertion": f"{unsigned}.{b64url(signature)}",
    }).encode()
    with urllib.request.urlopen(account["token_uri"], body) as response:
        return json.load(response)["access_token"]


def firebase_max(app_id: str, token: str) -> int:
    project_number = app_id.split(":")[1]
    url = f"{API}/projects/{project_number}/apps/{app_id}/releases"
    best, page = 0, ""
    while True:
        query = urllib.parse.urlencode({"pageSize": 100, "pageToken": page})
        request = urllib.request.Request(
            f"{url}?{query}", headers={"Authorization": f"Bearer {token}"})
        with urllib.request.urlopen(request) as response:
            data = json.load(response)
        for release in data.get("releases", []):
            version = release.get("buildVersion", "")
            if version.isdigit():
                best = max(best, int(version))
        page = data.get("nextPageToken", "")
        if not page:
            return best


def main() -> None:
    account = json.loads(os.environ["SERVICE_ACCOUNT_JSON"])
    app_id = re.sub(r"\s", "", os.environ["FIREBASE_APP_ID"])
    store = store_max()
    firebase = firebase_max(app_id, access_token(account))
    number = max(store, firebase) + 1
    print(f"Largest build number: store {store}, Firebase {firebase}", file=sys.stderr)
    print(number)


if __name__ == "__main__":
    main()
