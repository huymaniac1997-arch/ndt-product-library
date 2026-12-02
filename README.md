# NDT – Thư viện hình ảnh sản phẩm

## Bản Supabase online
- Khách truy cập không cần đăng nhập: xem, tìm kiếm và tải ảnh.
- Chỉ tài khoản đăng nhập mới thấy chức năng thêm/sửa/xóa.
- Dữ liệu sản phẩm lưu trong Supabase Database; ảnh lưu trong Storage bucket `product-images`.
- Website đã được điền Project URL và Publishable key của dự án NDT.

## Cài đặt lần đầu
1. Mở Supabase Dashboard → SQL Editor → New query.
2. Mở `setup.sql`, sao chép toàn bộ nội dung và chạy (Run).
3. Trong Supabase → Authentication → Sign In / Providers (hoặc Settings), tắt cho phép người dùng tự đăng ký (Allow new users to sign up).
4. Vào Authentication → Users → Add user, tạo email và mật khẩu quản trị của bạn. Không chia sẻ mật khẩu này.
5. Chỉ tạo tài khoản quản trị mà bạn tin tưởng. SQL cho phép mọi tài khoản đã đăng nhập ghi dữ liệu, vì vậy không bật đăng ký công khai.
6. Đưa `index.html` mới lên GitHub, thay file cũ trong repository đang kết nối Vercel. Vercel sẽ tự deploy lại.

## Lưu ý bảo mật
- Publishable key nằm trong mã frontend là bình thường; key này không phải mật khẩu.
- Tuyệt đối không đưa Secret key / service_role key vào website.
- Bucket ảnh là public để khách có thể xem/tải ảnh; chỉ tài khoản đã đăng nhập mới được upload hoặc xóa.
- Không bật public sign-up. Nếu cần thêm quản trị viên, tạo tài khoản từ Dashboard.
