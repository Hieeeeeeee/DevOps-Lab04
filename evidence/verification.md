# Kết quả kiểm tra thực tế

Kiểm thử local trong lượt triển khai ngày 09/12/2026.

| Kiểm tra | Kết quả thực tế |
|---|---|
| `bash -n` | Qua kiểm tra cú pháp cho `start-lab.sh`, `docker/entrypoint.sh` và `files/health-check.sh` |
| YAML và inventory | PyYAML đọc Compose và hai playbook. Kiểm tra đường dẫn template/file tồn tại. Inventory và cấu hình đọc được qua configparser |
| Đối chiếu SSH | Tên, cổng và địa chỉ của cả ba host khớp giữa Compose, inventory và bootstrap. Cổng SSH bind trên loopback, volume khóa công khai chỉ đọc và inventory bật kiểm tra khóa máy chủ |
| Template Jinja2 | Render bằng `StrictUndefined` với dữ liệu kiểm tra. Sinh được ba cấu hình đúng vai trò và hai trang HTML có đúng hostname |

Phiên chạy thật bằng Docker và Ansible vẫn cần một control node Linux để xác minh ba host trả `pong`, lệnh ad-hoc, Apache và recap `changed=0`.
