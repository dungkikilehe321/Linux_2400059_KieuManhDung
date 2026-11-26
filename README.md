# Bài thực hành Linux và Lập trình mã nguồn mở

## Thông tin sinh viên
- **Họ và tên:** Nguyễn Văn A
- **MSSV:** 22103001
- **Lớp:** ................

## Giới thiệu
Bài thực hành gồm các script Bash quản lý hệ thống, xử lý dữ liệu sinh viên
và sao lưu dữ liệu; mã nguồn được quản lý bằng Git và đưa lên GitHub.

## Cấu trúc thư mục
```
MSSV_HoTen_Linux/
├── data/sinhvien.txt
├── scripts/
│   ├── hethong.sh
│   ├── quanlysv.sh
│   └── saoluu.sh
├── logs/
│   ├── hethong.log
│   └── backup.log
├── backup/
└── README.md
```

## Mô tả chức năng

### 1. `scripts/hethong.sh` – Kiểm tra hệ thống
Hiển thị tên người dùng, tên máy, ngày giờ, phiên bản kernel, dung lượng RAM,
ổ đĩa; kiểm tra mạng bằng ping tới google.com.vn và ghi kết quả vào `logs/hethong.log`.

### 2. `scripts/quanlysv.sh` – Quản lý sinh viên
Menu gồm: hiển thị danh sách, tìm theo mã, thống kê đạt/không đạt,
tính điểm trung bình, sinh viên điểm cao nhất, sắp xếp điểm giảm dần.

### 3. `scripts/saoluu.sh` – Sao lưu dữ liệu
Nén thư mục `data` thành `backup/backup_YYYYMMDD_HHMMSS.tar.gz`,
ghi log vào `logs/backup.log` và liệt kê các bản sao lưu.

## Hướng dẫn sử dụng

### Cấp quyền thực thi
```bash
chmod +x scripts/*.sh
```

### Chạy chương trình
```bash
./scripts/hethong.sh
./scripts/quanlysv.sh
./scripts/saoluu.sh
```

## Kết quả thực hiện
- `hethong.sh`: in thông tin hệ thống và thông báo trạng thái mạng.
- `quanlysv.sh`: 7 sinh viên đạt, 3 không đạt; điểm TB = 6.60;
  cao nhất là SV010 (9.5).
- `saoluu.sh`: tạo file `.tar.gz` trong `backup/` và ghi log.
