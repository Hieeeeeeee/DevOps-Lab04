# Kết quả kiểm tra thực tế

Kiểm thử local trong lượt triển khai ngày 09/12/2026.

bash -n thành công trên start-lab.sh, docker/entrypoint.sh và files/health-check.sh. PyYAML đọc Compose và hai playbook, xác nhận ba dịch vụ cùng các đường dẫn template/files. Inventory và config được đọc qua configparser. Chưa có Docker/Ansible live.
