#!/usr/bin/env python3
"""Uploads an app bundle to Google Play and sends the release for review,
like fastlane supply: new edit → upload bundle → set the track's release
(full rollout, release notes per language) → commit.

Usage: play_upload.py <package> <aab> <track> <release-notes-dir>
       play_upload.py --check-notes <release-notes-dir>
  track: internal | alpha (closed testing) | production
  release-notes-dir: one <language>.txt per language (en-US.txt, vi.txt...)
Env:   PLAY_SERVICE_ACCOUNT_JSON (service account invited in Play Console)
"""

import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path

from google_token import access_token

API = "https://androidpublisher.googleapis.com/androidpublisher/v3/applications"
UPLOAD = "https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications"
SCOPE = "https://www.googleapis.com/auth/androidpublisher"
NOTES_LIMIT = 500


def release_notes(directory: Path) -> list:
    notes = []
    for path in sorted(directory.glob("*.txt")):
        text = path.read_text(encoding="utf-8").strip()
        if not text:
            sys.exit(f"::error::{path} is empty")
        if len(text) > NOTES_LIMIT:
            sys.exit(f"::error::{path} has {len(text)} characters (Play allows {NOTES_LIMIT})")
        notes.append({"language": path.stem, "text": text})
    if not notes:
        sys.exit(f"::error::No release notes in {directory}")
    return notes


class Play:
    def __init__(self, package: str, token: str):
        self.package = package
        self.token = token

    def call(self, method: str, url: str, body=None, content_type="application/json"):
        # Google answers 411 to a POST without a body: send an empty one.
        data = json.dumps(body).encode() if isinstance(body, dict) else body or b""
        request = urllib.request.Request(url, data=data, method=method, headers={
            "Authorization": f"Bearer {self.token}", "Content-Type": content_type})
        try:
            with urllib.request.urlopen(request, timeout=600) as response:
                raw = response.read()
        except urllib.error.HTTPError as error:
            sys.exit(f"::error::Play API {method} {url.split('?')[0]}: "
                     f"{error.code} {error.read().decode(errors='replace')}")
        return json.loads(raw) if raw else {}

    def publish(self, aab: Path, track: str, notes: list) -> None:
        base = f"{API}/{self.package}/edits"
        edit = self.call("POST", base, {})["id"]
        bundle = self.call(
            "POST", f"{UPLOAD}/{self.package}/edits/{edit}/bundles?uploadType=media",
            aab.read_bytes(), "application/octet-stream")
        version_code = str(bundle["versionCode"])
        print(f"Uploaded bundle {version_code}")
        self.call("PUT", f"{base}/{edit}/tracks/{track}", {
            "track": track,
            "releases": [{"versionCodes": [version_code], "status": "completed",
                          "releaseNotes": notes}],
        })
        self.call("POST", f"{base}/{edit}:commit")
        print(f"Committed: {version_code} on track {track}, sent for review")


def main() -> None:
    if sys.argv[1] == "--check-notes":
        for note in release_notes(Path(sys.argv[2])):
            print(f"{note['language']}: {len(note['text'])} characters")
        return
    package, aab, track, notes_dir = sys.argv[1:5]
    if track not in ("internal", "alpha", "production"):
        sys.exit(f"::error::Unknown track {track}")
    notes = release_notes(Path(notes_dir))
    account = json.loads(os.environ["PLAY_SERVICE_ACCOUNT_JSON"])
    Play(package, access_token(account, SCOPE)).publish(Path(aab), track, notes)


if __name__ == "__main__":
    main()
