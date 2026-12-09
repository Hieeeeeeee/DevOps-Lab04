# Kết quả kiểm tra thực tế

Kiểm thử local trong lượt triển khai ngày 09/12/2026.

| Kiểm tra | Kết quả thực tế |
|---|---|
| `bash -n` | Qua kiểm tra cú pháp cho `start-lab.sh`, `docker/entrypoint.sh` và `files/health-check.sh` |
| YAML và inventory | PyYAML đọc Compose và hai playbook. Kiểm tra đường dẫn template/file tồn tại. Inventory và cấu hình đọc được qua configparser |
| Đối chiếu SSH | Tên, cổng và địa chỉ của cả ba host khớp giữa Compose, inventory và bootstrap. Cổng SSH bind trên loopback, volume khóa công khai chỉ đọc và inventory bật kiểm tra khóa máy chủ |
| Template Jinja2 | Render bằng `StrictUndefined` với dữ liệu kiểm tra. Sinh được ba cấu hình đúng vai trò và hai trang HTML có đúng hostname |

## Ansible và Docker trên GitHub Actions

[Lượt chạy 48346991099](https://github.com/Hieeeeeeee/DevOps-Lab04/actions/runs/48346991099) tại commit `1de073f` xác minh trên control node Ubuntu do GitHub cấp.

| Kiểm tra trên runner | Kết quả thực tế |
|---|---|
| Ba managed node | Docker Compose build image và khởi động ba container. Ansible inventory, SSH và lệnh `ping` thành công trên cả ba host |
| Ad-hoc | Chạy được các lệnh kiểm tra hệ điều hành, filesystem, bộ nhớ và hostname |
| Playbook webserver | Cài và bật Apache trên hai web node. Hai node phục vụ HTTP 200 và đúng trang đã render |
| Playbook full | Cấu hình cả ba node. Script health check và đọc cấu hình chạy thành công |
| Idempotence | Lần chạy lại có `changed=0`, `unreachable=0` và `failed=0` trên hai web node và cả ba node của playbook full |
| Dọn tài nguyên | `docker compose down` dừng và xóa container. Kiểm tra không còn container trong project |

[Lượt đầu](https://github.com/Hieeeeeeee/DevOps-Lab04/actions/runs/48345812136) gặp lỗi cập nhật index `jammy-security` khi Ansible tự cài `python3-apt`. Image managed node mới cài sẵn phụ thuộc và chia sẻ index đã xác minh cho các container trong thời gian cache của playbook.
