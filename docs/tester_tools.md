# Công cụ tester

Chỉ có ở bản build `--flavor dev` (bản `store` không có). Mở: tab **Tôi →
Tester → Công cụ tester**.

Bản release chỉ chứa mã tester khi build kèm `--dart-define=FLAVOR=dev`
(workflow Distribute đã truyền sẵn). Bản store không có cờ này nên trình biên
dịch bỏ hẳn mọi màn hình và hàm tester (`kTesterToolsCompiled` trong
`lib/core/app_flavor.dart`). Code mới ngoài `lib/tester/` gọi tới công cụ
tester phải đặt sau điều kiện `kTesterToolsCompiled`.

| Mục | Dùng để test |
| --- | --- |
| **Ngày & điểm danh** | Tua giờ của game ±1 / +7 ngày (không đổi giờ điện thoại), điểm danh liền nhiều ngày tới quà mốc, xoá dữ liệu điểm danh. Lượt trong ngày của gói premium cũng hết hạn theo ngày đã tua. Lùi ngày thì tự gỡ chặn chống chỉnh giờ. |
| **Gói không quảng cáo** | Chọn **Cửa hàng giả** (mặc định, không tốn tiền) hoặc **Google Play** thật. Với cửa hàng giả: chọn kết quả khi bấm mua (thành công / chờ thanh toán / huỷ / lỗi), hoàn tất giao dịch chờ, coi như đã mua, giả lập hoàn tiền (thu hồi gói). |
| **Màn chơi** | Nút ⚡ **Giải ngay** trên thanh tiêu đề màn chơi (màn ngang: cột trái): tô đúng đáp án, hoàn thành màn như khi tự giải (lưu tiến độ, hiệu ứng, màn kết quả). **Hoàn thành tới màn x / tổng**: coi như đã giải các màn 1..x (xoá ván dở), màn x + 1 là màn tiếp theo; nút **Tới màn cuối** (chỉ còn màn cuối để test giải xong toàn bộ), **Hoàn thành hết**, **Xoá tiến độ** (như người chơi mới). |
| **Kho gợi ý / gậy phép** | +10 gợi ý, +10 gậy phép, hoặc đưa về 0 để test nút xem quảng cáo có thưởng. |
| **Quảng cáo & đánh giá** | Bỏ giãn cách 10 phút của quảng cáo xen kẽ; đặt lại lời mời đánh giá (hỏi lại từ màn đã giải thứ 5); gọi ngay thẻ đánh giá của Play (chỉ hiện ở bản cài từ Google Play). |
| **Đồng ý quảng cáo (GDPR)** | Giả lập người dùng ở EEA: xoá lựa chọn đồng ý đã lưu rồi hỏi lại, để thấy hộp thoại đồng ý và nút **Quyền riêng tư quảng cáo** (tab Tôi → Thêm, hộp Cài đặt trong màn chơi) như người dùng châu Âu. Có nút mở thẳng hộp thoại đổi lựa chọn. |

Cài đặt tester lưu trong box Hive riêng `nonogram_tester_v1`, không lẫn với
dữ liệu người chơi.

## Test hộp thoại đồng ý (EEA)

Vào **Công cụ tester → Đồng ý quảng cáo (GDPR)** và bật **Giả lập người dùng
ở EEA**. Máy đang dùng tự được khai báo là máy thử nghiệm của SDK đồng ý
(UMP), nên không cần chép mã từ logcat. Hộp thoại đồng ý hiện ra; sau đó nút
**Quyền riêng tư quảng cáo** xuất hiện ở tab Tôi.

Khung xám trong mục này là trạng thái thật của UMP (`Consent status`, `Form
available`, lỗi gần nhất…). Dòng `This device` là mã thử nghiệm của máy. Mã
này phụ thuộc khoá ký app: bản `dev` từ Firebase và bản tải từ Google Play
trên cùng một máy có mã khác nhau.

Muốn kiểm tra lại như người dùng mới: bấm **Xoá lựa chọn & hỏi lại**. Tắt giả
lập thì app quay về vùng thật của máy (ở Việt Nam nút sẽ ẩn).

## Test với Google Play thật

1. Play Console → Cài đặt → **Thử nghiệm giấy phép**: thêm Gmail của tester.
2. Sản phẩm trong ứng dụng `remove_ads` phải đang hoạt động.
3. Cài app từ kênh **Thử nghiệm nội bộ**, chọn **Google Play** trong công cụ
   tester rồi mua bằng "thẻ thử nghiệm".
4. Muốn mua lại: Play Console → **Quản lý đơn hàng** → hoàn tiền và thu hồi
   đơn thử, rồi mở lại app.
