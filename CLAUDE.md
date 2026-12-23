# Quy tắc cho dự án Pixel Nonogram

Áp dụng cho mọi người và mọi công cụ AI (Claude, Copilot, Cursor...) làm việc
trên repo này.

## Nhánh

- **Tên nhánh không được chứa tên AI**: không dùng `claude`, `anthropic`,
  `copilot`, `chatgpt`, `gpt`, `openai`, `gemini`, `bard`, `cursor`, `codex`,
  `devin`... (không phân biệt hoa thường). Đặt tên theo nội dung thay đổi, ví
  dụ `feat/check-in-streak`, `fix/ad-not-ready-message`, `ci/store-build-tag`.
  Workflow `Branch name` chặn pull request từ nhánh vi phạm.
- Chỉ có một nhánh lâu dài là `main`. Nhánh phụ tạo từ `main` và mở pull
  request vào `main`. Bản thử (flavor `dev`) lên Firebase App Distribution
  bằng `Distribute` chạy tay; bản store (flavor `store`) build bằng `Store build` chạy
  tay.
- Nhánh phụ được xoá tự động sau khi pull request được merge (cài đặt
  "Automatically delete head branches" của repo). Không giữ lại nhánh đã
  merge.
- Commit message: Conventional Commits, tiếng Anh (`feat`, `fix`,
  `refactor`, `docs`, `chore`, `test`, `ci`, `perf`, `style`).

## Quy ước code (tóm tắt, chi tiết ở [`docs/conventions.md`](docs/conventions.md))

- File ≤ 300 dòng (trừ file sinh tự động), hàm ≤ 50 dòng, lồng khối ≤ 3 tầng.
  File cũ còn vượt ngưỡng nằm trong `tools/conventions_baseline.txt`: chỉ
  được ngắn đi; không thêm file mới vào danh sách.
- `lib/engine/` là Dart thuần: cấm Flutter, `dart:ui` và mọi file `lib/` ngoài
  `engine/`. `tools/` chỉ dùng `lib/engine/`.
- Màn hình `*_screen.dart` (không dùng `*_page.dart`), widget thành phần
  `*_widget.dart` hoặc trong `widgets/` / `sections/`.
- Tên trong code và comment mới bằng tiếng Anh; tài liệu bằng tiếng Việt.
  Comment tiếng Việt có sẵn không cần dịch.
- Dùng đúng từ vựng game trong `docs/conventions.md` (`clue`, `filled`,
  `marked`, `snapshot`, `hint`, `wand`…).

## Số phiên bản

Mỗi pull request có thay đổi người chơi thấy được tự nâng `x.y.z` trong
`version:` của `pubspec.yaml` (không đụng `+n`: số build do
`Store build` / `Distribute` tự tính): **patch** cho sửa lỗi / chỉnh nhỏ, **minor** cho tính năng
mới, **major** chỉ khi chủ dự án yêu cầu. Tính so với tag store mới nhất
(`v<x.y.z>+<n>`): đã nâng đủ bậc từ tag đó thì không nâng nữa. PR chỉ có
docs / test / ci / refactor thì không nâng. Chi tiết: [`docs/conventions.md`](docs/conventions.md), mục "Số phiên bản".

## Ghi chú phát hành

PR có thay đổi người chơi thấy được cũng sửa **cả 15 file** trong
`release_notes/` (mỗi ngôn ngữ của app một file, tên theo mã ngôn ngữ của
Google Play: `en-US`, `vi`, `es-ES`, `pt-BR`, `fr-FR`, `de-DE`, `it-IT`,
`ru-RU`, `tr-TR`, `id`, `th`, `ja-JP`, `ko-KR`, `zh-CN`, `zh-TW`; mỗi file ≤ 500
ký tự, mỗi ý một dòng bắt đầu bằng `• `, viết cho người chơi, dùng đúng thuật
ngữ trong bản dịch giao diện): file chưa đổi kể từ tag store mới nhất thì viết
lại từ đầu, đã đổi thì thêm / gộp ý. CI báo lỗi nếu thiếu file hoặc quá dài.
`Store build` tự đẩy bản build cùng ghi chú lên Google Play và gửi duyệt; chỉ
gửi ghi chú cho ngôn ngữ trang store đã có (ngôn ngữ chưa thêm trên Play Console
bị bỏ qua, có cảnh báo).

## Trước khi push

```bash
dart format --output=none --set-exit-if-changed lib test tools
flutter analyze
dart run tools/check_conventions.dart
flutter test
python3 .github/scripts/play_upload.py --check-notes release_notes
```

Tất cả phải sạch / pass.
