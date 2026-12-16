#!/bin/bash
mkdir -p backup
cp *.html *.css *.txt *.jpg Dockerfile *.sh backup/ 2>/dev/null
echo "Backup done in backup folder!"
ls -l backup/
