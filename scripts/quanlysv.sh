#!/bin/bash
BASEDIR="$(cd "$(dirname "$0")/.." && pwd)"
FILE="$BASEDIR/data/sinhvien.txt"

# Kiem tra su ton tai cua file du lieu
if [ ! -f "$FILE" ]; then
    echo "Loi: Khong tim thay file du lieu $FILE"
    exit 1
fi

hien_thi() {
    echo "--------------------------------------------"
    printf "%-8s %-20s %s\n" "MA SV" "HO VA TEN" "DIEM"
    echo "--------------------------------------------"
    awk -F',' '{printf "%-8s %-20s %s\n", $1, $2, $3}' "$FILE"
}

tim_kiem() {
    read -p "Nhap ma sinh vien can tim: " ma
    ma=$(echo "$ma" | tr '[:lower:]' '[:upper:]')
    ketqua=$(grep -i "^$ma," "$FILE")
    if [ -n "$ketqua" ]; then
        echo "$ketqua" | awk -F',' '{printf "Ma SV: %s | Ho ten: %s | Diem: %s\n", $1, $2, $3}'
    else
        echo "Khong tim thay sinh vien co ma: $ma"
    fi
}

thong_ke() {
    awk -F',' '
        $3 >= 5 { dat++ }
        $3 <  5 { khongdat++ }
        END {
            printf "So sinh vien dat (>= 5)      : %d\n", dat
            printf "So sinh vien khong dat (< 5) : %d\n", khongdat
        }' "$FILE"
}

diem_tb() {
    awk -F',' '{ tong += $3; n++ }
        END { if (n > 0) printf "Diem trung binh: %.2f\n", tong/n }' "$FILE"
}

diem_cao_nhat() {
    max=$(cut -d',' -f3 "$FILE" | sort -nr | head -1)
    echo "Sinh vien co diem cao nhat (diem $max):"
    awk -F',' -v m="$max" '$3 == m {printf "%s - %s - %s\n", $1, $2, $3}' "$FILE"
}

sap_xep() {
    echo "--------------------------------------------"
    printf "%-8s %-20s %s\n" "MA SV" "HO VA TEN" "DIEM"
    echo "--------------------------------------------"
    sort -t',' -k3 -nr "$FILE" | awk -F',' '{printf "%-8s %-20s %s\n", $1, $2, $3}'
}

while true; do
    echo
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"
    read -p "Nhap lua chon: " chon

    case $chon in
        1) hien_thi ;;
        2) tim_kiem ;;
        3) thong_ke ;;
        4) diem_tb ;;
        5) diem_cao_nhat ;;
        6) sap_xep ;;
        0) echo "Tam biet!"; break ;;
        *) echo "Lua chon khong hop le! Vui long chon tu 0 den 6." ;;
    esac
done
