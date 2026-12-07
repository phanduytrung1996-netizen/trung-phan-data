# Trung Phan Data v1.0.0 — Phần Mềm Quản Lý Dữ Liệu Vận Hành, Kho & Thống Kê (Miễn Phí · Mã Nguồn Mở MIT)

> **Tác giả:** Trung Phan AI — Trạm AI Bình Dân  
> **Bản dùng thử trực tiếp (không cần cài đặt):** https://trungphanshop.phanduytrung1996.workers.dev/quan-ly-du-lieu-kho.html

## Tính năng chính trong v1.0.0
1. **Tổng quan kho & cảnh báo sắp hết hàng:** Biểu đồ so sánh Tồn thực tế so với Định mức tối thiểu + cảnh báo đỏ khi chạm ngưỡng.
2. **Sổ nhập / xuất / sản xuất 1 bảng duy nhất (`DATA_NHAP`):** Bỏ hẳn cách tạo 30 sheet ngày dễ rối; mọi phát sinh `NHAP`, `XUAT`, `SAN_XUAT` đều gom sạch về 1 sổ duy nhất.
3. **Tự động tính tồn kho tức thì:** Công thức minh bạch `Tồn cuối = Tồn đầu + Nhập/SX − Xuất`, tự lọc nhanh theo mã hoặc tên vật tư.
4. **Theo dõi đổi hàng, hàng lỗi & chi phí phát sinh:** Ghi nhận từng sự cố kèm nguyên nhân, trạng thái xử lý và xuất thẳng **Biên bản Đổi hàng Word (`.doc`)** chuẩn Times New Roman.
5. **Nhập hàng loạt từ Excel (`.csv`) & Báo cáo Zalo 1 chạm:** Có bước kiểm tra đối chiếu mã hàng lỗi trước khi lưu; xuất `DATA_NHAP.csv`, `TON_KHO.csv` (UTF-8 mở Excel không lỗi dấu) và sao lưu/khôi phục `.json`.

## Hai cách sử dụng (100% miễn phí)
- **Cách 1 — Dùng ngay trên trình duyệt (Bản Lite):** Mở link trên, bấm **Nạp dữ liệu mẫu** để trải nghiệm, sau đó bấm **Xóa trắng để nhập mới**. Dữ liệu lưu trực tiếp trên máy của bạn (`localStorage`).
- **Cách 2 — Tự cài lên Cloudflare riêng của đơn vị (Bản Full D1 — 0đ):**
  1. Tải thư mục này về máy (cần cài sẵn Node.js).
  2. Bấm đúp `cai-dat.cmd` để tạo cơ sở dữ liệu Cloudflare D1 riêng và đưa lên mạng miễn phí.
  3. Khi có bản cập nhật mới (`v1.0.1`, `v1.0.2`...), bấm đúp `cap-nhat.cmd` — dữ liệu cũ được giữ nguyên.

## Nguyên tắc chia sẻ & May đo riêng
- **Tính năng phục vụ chung cho cộng đồng:** Hoàn toàn miễn phí (giấy phép MIT). Rất mong nhận góp ý lỗi và đề xuất tính năng tại Nhóm Facebook [Trạm AI Bình Dân](https://www.facebook.com/groups/1475668587266042).
- **Nhu cầu may đo riêng** theo đúng quy trình kho xưởng, định mức nguyên liệu BOM, quản lý lô/hạn dùng hoặc kết nối báo cáo tự động riêng cho doanh nghiệp (không chia sẻ công khai): Liên hệ trực tiếp Fanpage [Trung Phan AI - Trạm AI Bình Dân](https://www.facebook.com/profile.php?id=61597516460862).
