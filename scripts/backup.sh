#!/bin/bash

SOURCE="$1"
DEST="$2"

if [ -z "$SOURCE" ] || [ -z "$DEST" ]; then
    echo "Error: penggunaan backup.sh <source> <destination>"
    exit 3
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: folder sumber tidak ditemukan"
    exit 3
fi

if [ -z "$(ls -A "$SOURCE")" ]; then
    echo "Error: folder sumber kosong"
    exit 3
fi

mkdir -p "$DEST"

if [ ! -w "$DEST" ]; then
    echo "Error: folder tujuan tidak bisa ditulis"
    exit 3
fi

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE="$DEST/backup_$TIMESTAMP.tar.gz"

if [[ -e "$ARCHIVE" || -L "$ARCHIVE" || -e "$ARCHIVE.sha256" || -L "$ARCHIVE.sha256" ]]; then
    echo "Error: nama arsip sudah digunakan"
    exit 3
fi

if ! tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    rm -f -- "$ARCHIVE"
    echo "Error: proses backup gagal"
    exit 3
fi

ARCHIVE_NAME="${ARCHIVE##*/}"
if ! (cd -- "$DEST" && sha256sum -- "$ARCHIVE_NAME" > "$ARCHIVE_NAME.sha256"); then
    rm -f -- "$ARCHIVE" "$ARCHIVE.sha256"
    echo "Error: pembuatan checksum gagal"
    exit 3
fi

echo "Backup berhasil: $ARCHIVE"
echo "Checksum: $ARCHIVE.sha256"
exit 0
