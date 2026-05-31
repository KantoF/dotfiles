#!/bin/bash
killall xwinwrap 2>/dev/null
killall feh 2>/dev/null

# Chọn file từ thư mục Wallpaper (cả ảnh lẫn video)
FILE=$(find ~/Wallpaper -name "*.mp4" -o -name "*.webm" -o -name "*.jpg" -o -name "*.png" | rofi -dmenu -p "🖼 Chọn wallpaper" -theme ~/.config/rofi/neon.rasi)

# Nếu không chọn gì thì dùng ảnh mặc định
if [ -z "$FILE" ]; then
    feh --bg-scale ~/Wallpaper/default.jpg
    exit
fi

# Kiểm tra là video hay ảnh
EXT="${FILE##*.}"
if [[ "$EXT" == "mp4" || "$EXT" == "webm" ]]; then
    xwinwrap -fs -fdt -ni -b -nf -ov -- mpv -wid WID --loop --no-audio --no-osc --no-osd-bar --panscan=1.0 "$FILE"
else
    feh --bg-scale "$FILE"
fi
