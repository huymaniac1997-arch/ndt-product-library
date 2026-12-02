# NDT – Thư viện hình ảnh sản phẩm

## Bản hiện tại
Đây là bản giao diện chạy thử (MVP) có thể:
- Thêm/sửa/xóa sản phẩm
- Chọn nhiều hình cho mỗi sản phẩm
- Phân loại theo nhóm
- Tìm theo tên
- Tải ảnh về thiết bị

## Chạy thử
Mở `index.html` bằng trình duyệt. Bản này lưu tạm trong bộ nhớ trình duyệt (localStorage), vì vậy dữ liệu chưa đồng bộ online giữa các thiết bị.

## Để đưa lên online thật
Cần tạo dự án Supabase:
1. Tạo project tại https://supabase.com
2. Tạo Storage bucket tên `product-images` (private hoặc public tùy chính sách truy cập).
3. Tạo bảng `products` với các cột: `id uuid primary key default gen_random_uuid()`, `name text not null`, `category text not null`, `notes text`, `created_at timestamptz default now()`.
4. Tạo bảng `product_images` với các cột: `id uuid primary key default gen_random_uuid()`, `product_id uuid references products(id) on delete cascade`, `image_path text not null`, `created_at timestamptz default now()`.
5. Bật Row Level Security và thiết lập đăng nhập/quyền truy cập trước khi dùng dữ liệu thật.
6. Cấu hình Supabase URL và anon key trong ứng dụng; không đưa service-role key vào trình duyệt.

**Lưu ý:** Chưa cấu hình tài khoản, cơ sở dữ liệu hoặc lưu trữ đám mây trong gói này. Không dùng bản localStorage làm nơi lưu trữ duy nhất cho ảnh quan trọng.
