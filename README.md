# Lab 04 — Ansible quản lý ba node

Dùng một control node Linux và ba container Ubuntu 22.04. Hệ thống có hai node web và một node thuộc nhóm database để thực hành inventory. Hai playbook triển khai Apache, cấu hình theo vai trò và công cụ kiểm tra tình trạng hệ thống.

## Chuẩn bị và tạo node

Chạy trên Linux có Docker Engine, Compose v2, OpenSSH client, Python và Ansible 9 trở lên. Tại Windows, dùng môi trường Linux được cấp quyền có Docker hoạt động, ví dụ phòng máy. Mỗi container chỉ công bố SSH trên loopback. Script tạo cặp khóa SSH riêng của bài trong `.lab/`, mount khóa công khai vào container và lấy khóa máy chủ từ chính container. Git bỏ qua toàn bộ `.lab/`.

```bash
ansible --version
docker compose version
bash start-lab.sh
docker compose ps
ansible-inventory --graph
ansible all -m ping
```

Kết quả cần xác nhận là ba node đang chạy và cả ba phản hồi `pong`. Khi cổng 2201–2203 đã được dùng, chọn ba cổng loopback trống và đổi đồng bộ trong `compose.yml`, `inventory.ini` và `start-lab.sh`.

## Kiểm tra ad-hoc

```bash
ansible all -m command -a 'cat /etc/os-release'
ansible all -m command -a 'df -h /'
ansible all -m command -a 'free -m'
ansible webservers -m command -a hostname
ansible all -m file -a 'path=/tmp/ansible-test state=touch'
ansible all -m apt -a 'name=curl state=present update_cache=yes'
ansible all -m command -a 'curl --version'
ansible webservers -m copy -a 'content=Hello-from-Ansible dest=/tmp/hello.txt mode=0644'
ansible webservers -m command -a 'cat /tmp/hello.txt'
```

## Chạy playbook và kiểm tra kết quả

```bash
ansible-playbook playbook-webserver.yml --syntax-check
ansible-playbook playbook-full.yml --syntax-check
ansible-playbook playbook-webserver.yml
ansible webservers -m uri -a 'url=http://127.0.0.1/ status_code=200'
ansible-playbook playbook-full.yml
ansible all -m command -a /opt/myapp/health-check.sh
ansible all -m command -a 'cat /opt/myapp/config.env'
ansible-playbook playbook-webserver.yml
ansible-playbook playbook-full.yml
```

Inventory nhóm host để áp dụng cấu hình đúng nơi. Template HTML hiện tên node, còn template biến môi trường sinh vai trò `web` hoặc `database`. Các module `apt`, `template` và `service` đưa node về trạng thái mong muốn. Chạy lại ngay sau lần thành công và kiểm tra `changed=0`, `failed=0`, `unreachable=0` trong recap.

## Dọn tài nguyên và chuẩn bị minh chứng

```bash
docker compose down
docker compose ps --all
```

Dùng log của phiên chạy thật để thu ảnh ping ba node, ad-hoc, hai playbook và lần chạy lại. Gói cùng inventory, cấu hình, hai playbook và thư mục `templates/`, `files/` để playbook tái lập được. Giữ file họ tên/MSSV riêng cho hồ sơ Classroom. Bài kiểm thử hoàn chỉnh cần Docker và một Ansible control node chạy Linux.
