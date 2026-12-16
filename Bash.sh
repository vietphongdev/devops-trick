# Tạo file .env từ mẫu và sinh mật khẩu ngẫu nhiên an toàn
cp .env.example .env
sed -i "s/change_me_with_openssl_rand/$(openssl rand -hex 24)/g" .env

# Phân quyền 600 để chỉ chủ sở hữu mới đọc được file .env
chmod 600 .env

# Kiểm tra cú pháp file compose (không in gì nghĩa là hợp lệ)
docker compose config -q

# Triển khai và chờ tất cả service đạt trạng thái healthy (Nguyên tắc 4 & 10)
docker compose up -d --wait

# Kiểm tra trạng thái và healthcheck
docker compose ps
