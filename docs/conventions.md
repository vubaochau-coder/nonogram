# Quy ước code và quy trình

Áp dụng cho mọi thay đổi trên repo này, kể cả khi dùng công cụ AI. Các quy
ước này giống dự án chị em [Pixel Akari](https://github.com/vubaochau-coder/akari)
(`docs/roadmap.md` mục 2). Sửa quy ước chung thì sửa ở cả hai repo.

## Git

- **Tên nhánh không chứa tên AI** (`claude`, `copilot`, `gpt`, `cursor`…,
  không phân biệt hoa thường). Đặt tên theo nội dung: `feat/...`, `fix/...`,
  `refactor/...`, `chore/...`, `ci/...`, `docs/...`, `test/...`. Workflow
  `Branch name` chặn pull request từ nhánh vi phạm.
- Chỉ có một nhánh lâu dài là `main`. Nhánh phụ tạo từ `main` và mở pull
  request vào `main`; nhánh phụ tự xoá sau khi merge.
- Merge vào `main` thì bản thử nội bộ (flavor `dev`) tự lên Firebase App
  Distribution. Phát hành store: chạy tay `Store build` (flavor `store`).
- Commit message theo Conventional Commits, **tiếng Anh**: `feat`, `fix`,
  `refactor`, `docs`, `chore`, `test`, `ci`, `perf`, `style`; có thể kèm
  phạm vi: `fix(play): …`, `feat(checkin): …`.
- Mỗi pull request làm một việc. Đổi tên / chuyển file tách riêng khỏi thay
  đổi logic để dễ review.

## Số phiên bản

- `version: x.y.z+n` trong `pubspec.yaml`. Phần `x.y.z` (tên phiên bản người
  chơi thấy trên store) do **chính pull request tự nâng**; phần `+n` để
  nguyên: số build do `Store build` / `Distribute` tự tính (số lớn nhất trong
  tag store `v…+n` và trên Firebase App Distribution, cộng 1).
- Pull request có thay đổi người chơi thấy được thì nâng phiên bản **trong
  cùng PR** đó, theo bậc:
  - **patch** (`z`): sửa lỗi, chỉnh nhỏ giao diện / chữ / âm thanh, tối ưu,
    không thêm chức năng. Ví dụ: sửa chữ bị cắt, sửa lỗi lưu ván.
  - **minor** (`y`, `z` về 0): thêm tính năng hoặc đổi đáng kể cách chơi /
    cách dùng. Ví dụ: hướng dẫn màn vẽ, nút Lấp đầy đèn, mục "Game khác".
  - **major** (`x`, `y` và `z` về 0): chỉ khi chủ dự án yêu cầu (thiết kế
    lại lớn, mốc phát hành lớn). App `0.x` lên `1.0.0` cũng do chủ dự án
    quyết.
- **Ghi chú phát hành**: PR có thay đổi người chơi thấy được cũng sửa cả 15
  file `release_notes/<mã ngôn ngữ Play>.txt` trong cùng PR (`en-US`, `vi`,
  `es-ES`, `pt-BR`, `fr-FR`, `de-DE`, `it-IT`, `ru-RU`, `tr-TR`, `id`, `th`,
  `ja-JP`, `ko-KR`, `zh-CN`, `zh-TW`; danh sách ở `LANGUAGES` trong
  `.github/scripts/play_upload.py`; mỗi file ≤ 500 ký tự, mỗi ý một dòng bắt
  đầu bằng `• `, viết cho người chơi, thuật ngữ khớp bản dịch giao diện). File
  chưa đổi kể từ tag store mới nhất thì viết lại từ đầu; đã đổi thì thêm / gộp
  ý. CI dừng nếu thiếu file hoặc quá dài. `Store build` dừng nếu ghi chú chưa
  đổi kể từ bản store trước, rồi chỉ gửi ghi chú cho ngôn ngữ trang store trên
  Play đã có (ngôn ngữ chưa thêm thì bỏ qua, có cảnh báo; `es-419` dùng ghi chú
  `es-ES`).
- **Không nâng** khi PR chỉ có `docs`, `test`, `ci`, `refactor` không đổi
  hành vi, hoặc `chore` cho công cụ / quy trình.
- **So với bản store gần nhất**, không so với `main`: lấy phiên bản trong tag
  `v<x.y.z>+<n>` mới nhất, nâng theo bậc lớn nhất trong các thay đổi từ tag
  đó tới nay (tính cả PR này). `pubspec.yaml` đã bằng hoặc cao hơn kết quả
  thì giữ nguyên. Nhờ vậy nhiều PR giữa hai lần build store chỉ nâng một lần.
  Ví dụ: tag `1.0.0`, PR tính năng → `1.1.0`; PR tính năng tiếp theo → vẫn
  `1.1.0`; PR sửa lỗi → vẫn `1.1.0`. Sau khi build store `1.1.0`, PR sửa lỗi
  → `1.1.1`.
- Mô tả PR ghi một dòng: phiên bản mới, bậc đã chọn và lý do.
- Repo mới của họ Pixel chép nguyên mục này.

## Ngôn ngữ

- Tên biến, hàm, class: tiếng Anh.
- Tài liệu (`README.md`, `docs/`): tiếng Việt.
- Comment trong code: tiếng Anh cho code mới. Comment tiếng Việt có sẵn giữ
  nguyên, không cần dịch.

## Độ dài và cấu trúc

- Mỗi file Dart trong `lib/`, `test/`, `tools/` **tối đa 300 dòng**. Không
  tính file sinh tự động (`*.g.dart`, `lib/l10n/app_localizations*.dart`).
  Vượt ngưỡng thì tách widget con, tách nhóm logic hoặc tách nhóm test.
- Các file có trước quy ước nằm trong
  [`tools/conventions_baseline.txt`](../tools/conventions_baseline.txt) kèm
  số dòng hiện tại: được ngắn đi, **không được dài thêm**. Tách xong dưới 300
  dòng thì xoá dòng đó khỏi danh sách. **Không thêm file mới vào danh sách.**
- Mỗi hàm tối đa **50 dòng** (mục tiêu 40), lồng khối không quá **3 tầng**;
  ưu tiên early return. Chưa có công cụ kiểm tra tự động: review khi đọc code.
- Tách file: widget độc lập chuyển sang file riêng (đổi thành public). Chỉ
  dùng `part` / `part of` khi một `State` quá dài: chuyển một nhóm logic của
  nó thành mixin private trong file `part` (ví dụ
  `lib/checkin/check_in_flow.dart`).

## Tách engine khỏi UI

- `lib/engine/` là lõi game (model puzzle / trạng thái ô, luật, solver):
  **Dart thuần**, cấm `package:flutter/...`, `dart:ui` và mọi file `lib/`
  nằm ngoài `engine/`. Kiểu của Flutter (`Size`, `Offset`, `Axis`…) không
  dùng trong engine; hình học hiển thị nằm ở `screens/play/layout/`.
- `tools/` chỉ dùng `lib/engine/` trong code của app.
- `lib/models/` chứa dữ liệu trạng thái của app (snapshot ván dở, tiến độ,
  kho gợi ý).

## Đặt tên

- Chuẩn Dart: file / thư mục `snake_case`, class / enum `PascalCase`, biến /
  hàm `camelCase`.
- Màn hình đặt tên `*_screen.dart` (class `...Screen`), widget thành phần
  `*_widget.dart` hoặc nằm trong `widgets/` / `sections/`. Không dùng
  `*_page.dart` (`check_conventions` chặn).
- Từ vựng game dùng thống nhất, không thay bằng từ đồng nghĩa:

| Khái niệm | Trong code |
|---|---|
| Bàn chơi / ô | `board` / `cell` (`row`, `col`) |
| Dãy số gợi ý của hàng / cột | `clue` |
| Ô đã tô / ô đánh X / ô trống | `filled` / `marked` / `empty` (`NonogramCellState`) |
| Chế độ chạm tô / đánh X | `fill` / `mark` (`NonogramInteractionMode`) |
| Màn chơi (dữ liệu) | `puzzle` |
| Ván dở đã lưu | `snapshot` |
| Gợi ý mở ô / gậy phép | `hint` / `wand` |
| Ô đã khoá (mở bằng gợi ý, gậy phép) | `locked` |
| Ô cho sẵn trong dữ liệu màn | `pinned` |

## Kiểm tra trước khi push

```bash
dart format --output=none --set-exit-if-changed lib test tools
flutter analyze
dart run tools/check_conventions.dart
flutter test
```

Tất cả phải sạch / pass (`flutter analyze` 0 issue). CI chạy đúng các bước
này cho mọi push / pull request vào `main`; `Store build` chạy lại trước khi
build bản store.
