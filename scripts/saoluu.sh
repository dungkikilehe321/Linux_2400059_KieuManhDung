#!/bin/bash
BASEDIR="$(cd "$(dirname "$0")/.." && pwd)"
DATA="$BASEDIR/data"
BACKUP="$BASEDIR/backup"
LOG="$BASEDIR/logs/backup.log"

# 1. Kiem tra thu muc data
if [ ! -d "$DATA" ]; then
    echo "Loi: Thu muc data khong ton tai!"
    exit 1
fi

mkdir -p "$BACKUP" "$BASEDIR/logs"

# 2. Nen thu muc data
TENFILE="backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$BACKUP/$TENFILE" -C "$BASEDIR" data

# 3. Kiem tra ket qua
if [ $? -eq 0 ]; then
    TRANGTHAI="THANH CONG"
    echo "Sao luu thanh cong: $TENFILE"
else
    TRANGTHAI="THAT BAI"
    echo "Sao luu that bai!"
fi

# 4. Ghi log
echo "$(date '+%Y-%m-%d %H:%M:%S') | $TENFILE | $TRANGTHAI" >> "$LOG"

# 5. Hien thi danh sach file da sao luu
echo "--- Danh sach file da sao luu ---"
ls -lh "$BACKUP"
# Chi giu lai 5 ban sao luu moi nhat
cd "$BACKUP" && ls -1t backup_*.tar.gz | tail -n +6 | xargs -r rm --
echo "Da giu lai toi da 5 ban sao luu moi nhat."
