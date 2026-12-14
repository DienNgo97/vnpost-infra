# vnpost-infra

Hạ tầng dùng chung cho 4 hệ thống VNPOST Map: MySQL 8, Redis 7, MinIO, Prometheus, Grafana và Meilisearch (tuỳ chọn).

## Chạy

```bash
cp .env.example .env      # điền mật khẩu và khoá; .env không bao giờ được commit
docker compose up -d                  # MySQL, Redis, MinIO, Prometheus, Grafana
docker compose --profile search up -d # thêm Meilisearch
```

| Dịch vụ | Địa chỉ |
| --- | --- |
| MySQL | `localhost:3306` (schema `vnp_map`, `vnp_moderation`, `vnp_appeal`, `vnp_report`) |
| Redis | `localhost:6379` |
| MinIO API / Console | `localhost:9000` / `http://localhost:9001` |
| Meilisearch | `http://localhost:7700` |
| Prometheus | `http://localhost:9090` |
| Grafana | `http://localhost:3000` |

Mọi cổng chỉ mở trên `127.0.0.1`. Schema được tạo một lần khi volume MySQL mới được tạo (`mysql/init/01-schemas.sh`).

Prometheus đọc `/actuator/prometheus` của 4 service chạy trên máy (cổng 8081 đến 8084).
