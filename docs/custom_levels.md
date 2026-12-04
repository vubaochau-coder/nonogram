# Màn tự tạo (Sáng tạo)

Người chơi tự vẽ màn trong app rồi chia sẻ cho bạn bè bằng mã QR. Toàn bộ
chạy offline: không server, không domain, không tài khoản. Màn tự tạo **không
cộng xu, chuỗi điểm danh hay tiến độ** màn chính; hint và wand vẫn dùng được.

Mockup giao diện: canvas "Màn tự tạo & chia sẻ QR" (claude.ai, riêng tư của
chủ repo).

## Luồng

1. Trang chủ / tab Tôi → mục **Sáng tạo** → màn hình Sáng tạo (tab *Của tôi*
   và *Nhận được*, nút *Tạo màn mới*, *Quét QR*).
2. Màn hình tạo màn: lưới vô cực, vẽ thoải mái. Khi lưu, màn tự co lại vừa
   khít hình (bỏ hàng/cột trống ở mép).
3. **Lưu nháp**: không kiểm tra luật. **Chia sẻ**: kiểm tra luật (sóng nổi ô
   chạy qua lưới, nút bị khoá), chưa giải được bằng suy luận thì gợi ý ghim
   ô, đạt thì lưu rồi sang màn chia sẻ. Nút **Kiểm tra** trên thanh tiêu đề
   chạy cùng bước kiểm tra bất cứ lúc nào khi đang vẽ (không lưu, không
   chia sẻ), để biết sớm chỗ nào bạn bè sẽ phải đoán.
4. Lần lưu đầu hiện popup đặt tên: tên màn (bắt buộc) và tên người tạo (không
   bắt buộc, nhớ cho lần sau).
5. Màn chia sẻ: QR có logo app ở giữa, nút **Lưu ảnh QR** và **Hoàn tất**.
6. Bạn bè: Sáng tạo → Quét QR (camera hoặc ảnh trong thư viện) → xem trước
   (hình bị giấu) → chơi. Màn nhận được nằm ở tab *Nhận được*.

## Luật một màn hợp lệ

Code: `lib/engine/custom_level/custom_level_rules.dart`.

| Luật | Giá trị |
|---|---|
| Kích thước | Mỗi chiều 5–50 ô, không cần vuông |
| Nghiệm | Giải hết được bằng suy luận hàng/cột, không cần đoán (kéo theo nghiệm duy nhất) |
| Ô ghim | Chỉ ô tô, tối đa 5% số ô của màn và không quá 20 ô |
| Tên màn | Bắt buộc, tối đa 24 ký tự (và 72 byte UTF-8) |
| Tên người tạo | Không bắt buộc, tối đa 16 ký tự (và 48 byte UTF-8) |
| Ký tự | Không có ký tự điều khiển (xuống dòng, tab…) |
| Độ khó | App tự tính, thang 1–10 như màn chính |

Giới hạn byte để chặn trường hợp ký tự 4 byte (emoji) làm mã vượt dung lượng
QR; chữ tiếng Việt tối đa 3 byte/ký tự nên không bao giờ chạm giới hạn byte.

Bên nhận kiểm tra lại toàn bộ luật sau khi giải mã, không tin dữ liệu từ QR.

## Định dạng mã QR

Code: `lib/engine/custom_level/codec/custom_level_codec.dart`.

Mã là chuỗi chữ `NONO1-` + Base32 (RFC 4648, A–Z và 2–7, không đệm). Base32
nằm gọn trong chế độ alphanumeric của QR (5,5 bit/ký tự) nên gần như không
tốn hơn byte thô, và máy quét luôn trả về chuỗi chữ (đọc byte thô từ camera
không ổn định giữa Android và iOS). Số sau `NONO` là phiên bản định dạng: app
gặp phiên bản lạ thì báo cần cập nhật.

Dữ liệu (chuỗi bit, bit cao trước), sau đó là CRC-32 (4 byte) của phần dữ liệu:

| Trường | Bit |
|---|---|
| Cờ (dành sẵn, bằng 0) | 8 |
| Số hàng, số cột | 8 + 8 |
| Lời giải theo từng hàng, 1 = tô | hàng × cột |
| Số ô ghim, rồi từng ô dưới dạng `hàng × cột_tổng + cột` | 8 + n × w |
| Tên màn: số byte, rồi các byte UTF-8 | 8 + 8 × độ dài |
| Tên người tạo: như trên | 8 + 8 × độ dài |

`w` là số bit của `hàng × cột − 1`. Byte cuối đệm bit 0.

### Dung lượng

Trường hợp xấu nhất (50×50, 20 ô ghim, tên dài nhất): 469 byte dữ liệu +
4 byte CRC = 473 byte → **763 ký tự** (`CustomLevelCodec.maxCodeLength`, có
test). Đo bằng gói `qr`: QR version 25 mức sửa lỗi H chứa tối đa 779 ký tự
alphanumeric, version 24 không đủ. Vì vậy:

- Dùng mức **H** (sửa được 30% dữ liệu) để bù phần logo che giữa QR. Logo
  chiếm tối đa 20% cạnh QR.
- Version 25 (117 module) là mốc trên cùng: QR dày hơn thì quét từ màn hình
  điện thoại khác hay trượt. **Không nới thêm kích thước hay độ dài tên**.
- Màn thường gặp nhỏ hơn nhiều: màn 10×8 tên ngắn ra mã dưới 60 ký tự, QR
  version 5 (37 module).

## Kiểm tra giải được và gợi ý ghim ô

Code: `lib/engine/custom_level/custom_level_solvability.dart`.

- `analyze`: suy luận hàng/cột từ lưới trống (cộng ô ghim), trả về các ô không
  suy ra được. Màn hình tạo màn tô viền vàng các ô này.
- `suggestPins`: ghim từng ô tô một, mỗi bước chọn ô giúp suy luận đi xa nhất,
  tới khi giải được hoặc hết hạn mức. Cùng cách với
  `tools/image_levels/solver.mjs` (`findPins`). Mỗi bước thử tối đa 200 ô
  (rải đều) để hình nhiễu không làm treo: hình nhiễu ngẫu nhiên 50×50 mất
  khoảng 5 giây để kết luận không ghim được; hình vẽ bình thường dưới 0,1 giây.
  Luôn chạy trong isolate.

## Độ khó

Code: `lib/engine/custom_level/custom_level_difficulty.dart`. Cùng công thức
với `difficultyMetrics` trong `tools/image_levels/ordering.mjs` (kích thước,
tỉ lệ điểm bắt đầu, số vòng quét); test so khớp với điểm của màn có sẵn.
Màn có sẵn lấy nhãn 1–10 theo thứ hạng trong bộ màn, màn tự tạo không có thứ
hạng nên dùng khoảng điểm của từng nhãn (`labelBounds`). Bộ màn có sẵn đổi
thì đo lại các mốc này.

## Lưu trữ

Code: `lib/data/custom_levels/`, `lib/models/custom_level_entry.dart`.

- Box Hive riêng `custom_levels_v1` (không đổi tên), tách khỏi tiến độ màn
  chính, nên chơi màn tự tạo không chạm vào màn đã giải, ván dở, xu hay chuỗi
  điểm danh. Khoá: `level:<id>` (màn), `progress:<id>` (ván dở, mỗi màn một
  ván), `author` (tên người tạo nhập lần trước).
- Id: màn của tôi `m-…` (thời gian + số ngẫu nhiên); màn nhận được `r-…` lấy
  từ mã (hai CRC-32 của mã chuẩn hoá), nên quét lại cùng một mã ra cùng một
  màn.
- Trạng thái: của tôi *Nháp* / *Đã kiểm tra*; nhận được *Mới* / *Đang chơi* /
  *Đã giải* (kèm thời gian tốt nhất).
- **Lưu nháp** (`saveDraft`) không kiểm tra gì. **Chia sẻ** (`saveChecked`):
  màn hình tạo màn chạy `CustomLevelRules.allIssues` trong isolate trước,
  kho chỉ kiểm tra lại phần cấu trúc (nhanh). Sửa hình thì bỏ ván chơi thử cũ.
- Nhận màn (`receive`): giải mã, kiểm tra **toàn bộ** luật (kể cả giải được),
  rồi phân biệt: màn mới, đã nhận rồi, màn của chính mình, mã không đọc được,
  màn sai luật.
- Danh sách *Nhận được*: màn chưa giải lên trước, rồi mới nhận trước.

## Giao diện

Code: `lib/screens/create/` (lối vào: `widgets/create_entry_card_widget.dart`
trên trang chủ và tab Tôi).

- **Màn hình Sáng tạo** (`create_hub_screen.dart`, bố cục như Pixel Akari):
  nút chữ *Quét QR* trên thanh tiêu đề, tab *Của tôi (n)* / *Nhận được (n)*
  ngay dưới, nút nổi *Tạo màn mới*. Tab trống có icon, câu hướng dẫn và câu
  "không nhận thưởng"; danh sách không có ghi chú. Có màn mới nhận thì mở
  sẵn tab *Nhận được*. Mỗi ô màn: hình, tên, dòng "cỡ · độ khó · tên người
  tạo" (nháp không có độ khó), chip trạng thái; màn của tôi đã kiểm tra có
  nút icon QR. Bấm màn của tôi để sửa, bấm màn nhận được để chơi; giữ lâu để
  xoá. Màn nhận được chưa giải hiện ô "?" thay cho hình.
- **Màn hình tạo màn** (`editor/`): `LevelEditorController` chỉ lưu các ô tô
  (tập hợp toạ độ, kể cả toạ độ âm) và đếm ô theo hàng/cột để biết khung
  hình; `EditorCanvasPainter` chỉ vẽ phần lưới đang hiện trên màn hình. Một
  ngón: vẽ hoặc kéo (bàn tay) theo công cụ; với bút, nét bắt đầu từ ô đã
  tô sẽ xoá (chạm ô đã tô là xoá ô đó); hai ngón: luôn kéo và phóng to.
  Nút cục tẩy là **Xoá hết**: xoá cả hình trong một bước, Hoàn tác một lần
  là lấy lại (kể cả ô ghim). Hoàn tác theo từng nét (tối đa 200). Thanh công cụ ở trên, *Lưu nháp* /
  *Chia sẻ* ở dưới cùng.
- **Hướng dẫn màn vẽ** (`editor/editor_guide.dart`): lần đầu mở màn vẽ thì
  tự hiện một lượt hướng dẫn 6 bước, mỗi bước khoanh sáng một chỗ và có thẻ
  giải thích: Bút, Di chuyển (kể cả kéo / phóng to bằng hai ngón), Xoá hết +
  Hoàn tác / Làm lại, tên màn (chạm để đổi), Kiểm tra, Lưu nháp / Chia sẻ.
  Có nút *Bỏ qua*. Đánh dấu đã xem ngay khi hiện (`OnboardingPreferences`,
  key `editor_guide_seen` trong box `nonogram_preferences_v1`); nút **?**
  trên thanh tiêu đề mở lại bất cứ lúc nào. Dùng chung khung hướng dẫn với
  màn chơi (`lib/screens/coach/`).
- **Kiểm tra khi Chia sẻ**: chạy `checkLevelForSharing` trong isolate
  (`compute`), hiện ít nhất 0,9 giây. Trong lúc đó: sóng nổi ô giống hiệu ứng
  giải xong (`SolveWavePainter.cellProgress`) nhưng chỉ nổi 7% thay vì 16% và
  lặp lại, nút bị khoá, thanh công cụ thay bằng dòng tiến trình.
- **Chơi màn tự tạo**: dùng lại màn chơi (`NonogramPlayScreen` với
  `CustomLevelPlay`). Ván dở và lần giải lưu vào kho màn tự tạo; không ghi
  tiến độ màn chính, không hỏi đánh giá app (lời mời đánh giá chỉ tính màn
  chính). Rời màn kết quả có thể hiện quảng cáo xen kẽ, dùng chung giới hạn
  tần suất với màn chính (`leaveCustomCompletion`); người mua gói không quảng
  cáo thì không hiện. Chia sẻ không gắn quảng cáo để không cản việc lan truyền.
  Màn kết quả có nút *Về Sáng tạo* thay cho *Màn tiếp*.
  Màn hình tạo màn không có *Chơi thử*: người tạo đã biết lời giải. Xoá màn
  làm ở màn hình Sáng tạo (giữ lâu một màn).

## Đồng bộ với Pixel Akari

Chốt 2026-12-02: Sáng tạo của hai game dùng **một chuẩn chung**. Bố cục màn
Sáng tạo và ô màn theo Akari (gọn hơn); hộp thoại, thông báo, màn quét QR,
màn xem trước khi nhận và chữ theo Nonogram. Phần do luật mỗi game giữ
riêng: Nonogram có sóng nổi ô và sheet ghim ô khi kiểm tra; Akari tự đặt /
tỉa số và khoanh ô phải đoán trên lưới. Cùng bảng nằm ở `docs/roadmap.md`
của Akari (mục "Giao diện đồng bộ với Pixel Nonogram"); đổi chuẩn thì sửa cả
hai.

| Thành phần | Chuẩn chung | Pixel Nonogram cần đổi | Pixel Akari cần đổi |
|---|---|---|---|
| Thẻ Sáng tạo ở trang chủ / tab Tôi | Tiêu đề "Sáng tạo" + mô tả **một dòng ngắn** "Tự vẽ màn và chia sẻ cho bạn bè"; icon riêng của mỗi game | Rút gọn mô tả (`createSubtitle`) | Không |
| Màn Sáng tạo | Bố cục của Akari: thanh tiêu đề có nút chữ **Quét QR**, tab ngay dưới thanh tiêu đề, nút nổi **Tạo màn mới**. Tab có số: **Của tôi (n)** / **Nhận được (n)**. Danh sách không có dòng ghi chú; trạng thái trống là icon + một câu + câu "Màn tự tạo không nhận thưởng và không tính vào tiến độ màn chính". Có màn mới nhận thì mở sẵn tab Nhận được | Bỏ thẻ lớn Tạo màn mới, hàng Quét QR và các dòng ghi chú; dùng bố cục trên | Thêm số vào tab, câu "không nhận thưởng" ở trạng thái trống, mở sẵn tab Nhận được |
| Ô màn trong danh sách | Kiểu Akari: hình thu nhỏ, tên, dòng "cỡ · độ khó · tên người tạo", chip trạng thái dòng dưới. Màn của tôi đã kiểm tra có **nút icon QR** ở cuối; màn nhận được không có nút, chạm cả ô để chơi. Giữ lâu để xoá | Đổi nút Chia sẻ tròn thành nút icon QR, bỏ nút Chơi / Chơi lại, thêm độ khó và tên người tạo. Màn nhận được chưa giải **vẫn giấu hình** (ô "?") vì hình là lời giải | Không |
| Hàng công cụ màn vẽ | **Vẽ / Di chuyển / Xoá hết \| Hoàn tác / Làm lại** | Không | Gộp Ô đen và Đèn thành một nút **Vẽ**: chạm ô trống → ô đen → đèn → xoá; kéo một ngón vẽ liền ô đen, bắt đầu kéo trên ô đen thì xoá; đèn chỉ đặt bằng chạm. Lời nhắc trên lưới viết lại theo cách này |
| Hướng dẫn màn vẽ | Lần đầu mở màn vẽ tự hiện lượt hướng dẫn **khoanh sáng từng nút** (thẻ có icon, tiêu đề, giải thích, "x/y", *Bỏ qua* / *Tiếp* / *Đã hiểu*), đi theo thứ tự: công cụ → tên màn → Kiểm tra → Lưu nháp / Chia sẻ; nút **?** trên thanh tiêu đề (cạnh Kiểm tra) mở lại. Khung hướng dẫn giống hướng dẫn màn chơi của Nonogram | Thêm (6 bước) | Thêm (chép khung `screens/coach/` của Nonogram; các bước theo công cụ của Akari) |
| Đang kiểm tra | Khoá Kiểm tra, Lưu nháp, Chia sẻ; hàng công cụ đổi thành thanh tiến trình kèm một dòng mô tả; chạy **ít nhất 0,9 giây**. Chữ trên các nút **giữ nguyên** | Không đổi chữ nút Chia sẻ thành "Đang kiểm tra" (đang bị cắt chữ) | Khoá nút, thanh tiến trình, thời gian tối thiểu |
| Hộp thoại (đặt tên, xoá, thoát khi chưa lưu) | Chuẩn Nonogram: tiêu đề lớn, câu mô tả, nhãn trên ô, dấu `*` bắt buộc, ô nhập có viền, báo lỗi khi trống, nút Lưu khoá khi chưa có tên, "Nhớ cho lần sau"; xoá có tên màn trong tiêu đề, nút đỏ | Không | Theo chuẩn |
| Thông báo ngắn | Toast của Nonogram (`toastification`, `ToastUtils`: thẻ có icon và nút đóng), cả app | Không | Thay `SnackBar` bằng toast |
| Chia sẻ | Hỏi tên **một lần** (lần lưu đầu); sau đó dùng lại, đổi tên bằng chạm tiêu đề màn vẽ. Màn QR giữ như hiện tại | Không | Bỏ việc hỏi tên lại mỗi lần Chia sẻ |
| Màn quét QR | Chuẩn Nonogram: tiêu đề "Quét QR màn chơi", câu hướng dẫn dài, nút rộng "Chọn ảnh QR từ thư viện", báo không dùng được camera ngay trong khung | Sửa lỗi quét lặp: nhận được màn rồi thì không đọc mã nữa (đang báo "Bạn đã có màn này rồi" ngay lần đầu và mở lại màn xem trước nhiều lần) | Theo chuẩn |
| Nhận màn | **Màn xem trước** của Nonogram: "<tên> gửi bạn một màn", tên, cỡ, độ khó, bàn chưa lộ lời giải, **Chơi ngay** / **Để sau (đã lưu vào Nhận được)**, ghi chú khi đã có màn này | Không | Thêm màn xem trước thay cho thông báo + chuyển tab |
| Chữ | Theo Nonogram ("Hoàn tất", "Quét QR màn chơi", "Thoát mà không lưu?"…), mọi ngôn ngữ | Không | Đổi các khoá Sáng tạo trong `lib/l10n/*.arb` |

## Nền tảng

- `mobile_scanner` dùng bản ML Kit nhúng trong app (mặc định): app nặng thêm
  khoảng 3–10 MB, nhưng quét được ngay từ lần đầu, không cần mạng và không
  cần Google Play services (máy Huawei đời mới, bản cài ngoài CH Play). Muốn
  đổi sang bản tải qua Google Play services (khoảng 600 KB) thì thêm
  `dev.steenbakker.mobile_scanner.useUnbundled=true` vào
  `android/gradle.properties`.
- Android: quyền `CAMERA` (camera không bắt buộc, vẫn quét từ ảnh được) và
  `WRITE_EXTERNAL_STORAGE` cho Android 10 trở xuống (lưu ảnh QR).
- iOS: `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`,
  `NSPhotoLibraryAddUsageDescription` trong `Info.plist`.
- Chưa thử trên máy thật: cần kiểm tra quét QR màn hình-qua-màn hình (logo ở
  giữa), lưu ảnh vào thư viện, và quyền camera trên Android lẫn iOS.

## Kế hoạch

| Bước | Nội dung | Trạng thái |
|---|---|---|
| 1 | Engine: model, luật, mã QR, kiểm tra giải được, gợi ý ghim, độ khó, co khung | ✅ |
| 2 | Lưu trữ: Hive box riêng (Của tôi / Nhận được), id lấy từ mã, ván dở từng màn | ✅ |
| 3 | Màn hình tạo màn: lưới vô cực, công cụ, Lưu nháp / Chia sẻ, popup tên | ✅ |
| 4 | Chia sẻ và quét: `qr_flutter`, `mobile_scanner`, `gal`, `image_picker` | ✅ |
| 5 | Lối vào (trang chủ, tab Tôi), màn hình Sáng tạo, nhận màn, chơi màn tự tạo không cộng thưởng, l10n | ✅ |
| 6 | Thử trên máy thật (Android, iOS): quét QR có logo, lưu ảnh, quyền | ⬜ |
| 7 | Sửa lỗi quét lặp (nhận được rồi vẫn đọc mã, màn xem trước báo "đã có" và mở lại nhiều lần); khi kiểm tra không đổi chữ nút Chia sẻ | ✅ |
| 8 | Theo [chuẩn chung với Akari](#đồng-bộ-với-pixel-akari): mô tả thẻ trang chủ một dòng, màn Sáng tạo bố cục Akari (nút nổi, Quét QR trên thanh tiêu đề, bỏ ghi chú), ô màn có nút icon QR, độ khó và tên người tạo | ✅ |
| 9 | Hướng dẫn màn vẽ: lần đầu tự hiện, nút **?** mở lại, khoanh sáng từng công cụ (dùng chung khung với hướng dẫn màn chơi) | ✅ |
