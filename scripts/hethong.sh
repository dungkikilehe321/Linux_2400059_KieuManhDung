#!/bin/bash
BASEDIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$BASEDIR/logs/hethong.log"

{
    echo "===== THONG TIN HE THONG ====="
    echo "Nguoi dung : $(whoami)"
    echo "May tinh   : $(hostname)"
    echo "Ngay gio   : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Kernel     : $(uname -r)"
    echo
    echo "----- RAM -----"
    free -h
    echo
    echo "----- O DIA -----"
    df -h
    echo
    echo "----- KET NOI MANG -----"
    if ping -c 2 -W 3 google.com.vn > /dev/null 2>&1; then
        echo "Co ket noi mang"
    else
        echo "Khong xac nhan duoc ket noi mang"
    fi
} | tee "$LOG"
