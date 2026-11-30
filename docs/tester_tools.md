# Công cụ tester

Chỉ có ở bản build `--flavor dev` (bản `store` không có). Mở: tab **Tôi →
Tester → Công cụ tester**.

| Mục | Dùng để test |
| --- | --- |
| **Ngày & điểm danh** | Tua giờ của game ±1 / +7 ngày (không đổi giờ điện thoại), điểm danh liền nhiều ngày tới quà mốc, xoá dữ liệu điểm danh. Lượt trong ngày của gói premium cũng hết hạn theo ngày đã tua. Lùi ngày thì tự gỡ chặn chống chỉnh giờ. |
| **Gói không quảng cáo** | Chọn **Cửa hàng giả** (mặc định, không tốn tiền) hoặc **Google Play** thật. Với cửa hàng giả: chọn kết quả khi bấm mua (thành công / chờ thanh toán / huỷ / lỗi), hoàn tất giao dịch chờ, coi như đã mua, giả lập hoàn tiền (thu hồi gói). |
| **Màn chơi** | Nút ⚡ **Giải ngay** trên thanh tiêu đề màn chơi (màn ngang: cột trái): tô đúng đáp án, hoàn thành màn như khi tự giải (lưu tiến độ, hiệu ứng, màn kết quả). |
| **Kho gợi ý / gậy phép** | +10 gợi ý, +10 gậy phép, hoặc đưa về 0 để test nút xem quảng cáo có thưởng. |
| **Quảng cáo & đánh giá** | Bỏ giãn cách 5 phút của quảng cáo xen kẽ; đặt lại lời mời đánh giá (hỏi lại từ màn đã giải thứ 5). |
| **Đồng ý quảng cáo (GDPR)** | Giả lập người dùng ở EEA: xoá lựa chọn đồng ý đã lưu rồi hỏi lại, để thấy hộp thoại đồng ý và nút **Quyền riêng tư quảng cáo** (tab Tôi → Thêm, hộp Cài đặt trong màn chơi) như người dùng châu Âu. Có nút mở thẳng hộp thoại đổi lựa chọn. |

Cài đặt tester lưu trong box Hive riêng `nonogram_tester_v1`, không lẫn với
dữ liệu người chơi.

## Test hộp thoại đồng ý (EEA)

Giả lập EEA chỉ có tác dụng trên máy ảo và trên máy có trong
`AdTestDevices.ids` (`lib/ads/ad_config.dart`). Thêm một máy thật:

1. Cài bản `dev`, mở app khi đang cắm cáp, xem logcat.
2. Tìm dòng có `addTestDeviceHashedId("...")` (hoặc `setTestDeviceIds`), chép
   mã trong ngoặc vào `AdTestDevices.ids`.
3. Build lại, vào **Công cụ tester → Đồng ý quảng cáo (GDPR)** và bật **Giả
   lập người dùng ở EEA**. Hộp thoại đồng ý hiện ra; sau đó nút **Quyền riêng
   tư quảng cáo** xuất hiện ở tab Tôi.

Muốn kiểm tra lại như người dùng mới: bấm **Xoá lựa chọn & hỏi lại**. Tắt giả
lập thì app quay về vùng thật của máy (ở Việt Nam nút sẽ ẩn).

## Test với Google Play thật

1. Play Console → Cài đặt → **Thử nghiệm giấy phép**: thêm Gmail của tester.
2. Sản phẩm trong ứng dụng `remove_ads` phải đang hoạt động.
3. Cài app từ kênh **Thử nghiệm nội bộ**, chọn **Google Play** trong công cụ
   tester rồi mua bằng "thẻ thử nghiệm".
4. Muốn mua lại: Play Console → **Quản lý đơn hàng** → hoàn tiền và thu hồi
   đơn thử, rồi mở lại app.
