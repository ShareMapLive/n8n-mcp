# n8n (docker compose)

n8n chạy local. Tài khoản owner khai báo thẳng bằng env trong service `n8n`
(`N8N_INSTANCE_OWNER_MANAGED_BY_ENV=true`), không cần qua màn hình setup.

## Chạy

```bash
cp .env.example .env
./scripts/hash-password.sh 'MatKhau123'   # dán vào N8N_INSTANCE_OWNER_PASSWORD_HASH (giữ nháy đơn)
openssl rand -hex 32                      # dán vào N8N_ENCRYPTION_KEY
docker compose up -d
```

Mở http://localhost:5678, đăng nhập bằng `N8N_INSTANCE_OWNER_EMAIL` + password gốc (password bạn đã hash).

## Đổi email / password

1. `./scripts/hash-password.sh 'MatKhauMoi123'`
2. Dán hash vào `N8N_INSTANCE_OWNER_PASSWORD_HASH` trong `.env`, **bọc trong nháy đơn** `'...'` để Compose không hiểu `$` là biến.
3. `docker compose up -d`

n8n ghi đè owner theo `.env` **mỗi lần khởi động** — password đổi trong UI sẽ bị trả về khi restart.

## Lưu ý

- n8n chỉ nhận **bcrypt hash**, không nhận password thường.
- Không đổi `N8N_ENCRYPTION_KEY` sau khi đã lưu credentials.
- Dữ liệu nằm trong volume `n8n-mcp_n8n_data`. Xóa sạch: `docker compose down -v`.
- API key (cho MCP / tool bên ngoài): Settings → n8n API → Create API key. API base: `http://localhost:5678/api/v1`.
