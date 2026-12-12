#!/usr/bin/env bash
# Uso: apply_wallpaper.sh /caminho/do/wallpaper
# Imagem: so o awww (com animacao). Video: frame no awww + mpvpaper depois da transicao.

wp="$1"
[[ -f "$wp" ]] || { echo "arquivo nao encontrado: $wp" >&2; exit 1; }

frame="$HOME/.cache/wallpaper_frame.png"

# Ajuste a animacao aqui:
#   tipos: wipe, grow, outer, center, fade, simple, left, right, top, bottom, wave, random
#   duracao em segundos
DURATION=0.8
TRANSITION=(--transition-type wipe --transition-angle 45 --transition-duration "$DURATION" \
            --transition-fps 60 --transition-bezier 0.65,0.05,0.36,1)

ext="${wp##*.}"
ext="${ext,,}"

# Garante que o daemon esta de pe
pgrep -x awww-daemon >/dev/null || { nohup awww-daemon >/dev/null 2>&1 & sleep 0.5; }

pkill -x mpvpaper 2>/dev/null
pkill -x hyprpaper 2>/dev/null

case "$ext" in
    mp4|webm|mkv|mov)
        ffmpeg -y -loglevel error -ss 00:00:01 -i "$wp" -frames:v 1 "$frame" \
            || ffmpeg -y -loglevel error -i "$wp" -frames:v 1 "$frame"

        awww img "$frame" "${TRANSITION[@]}"
        sleep "$DURATION"

        nohup mpvpaper -o "no-audio loop hwdec=auto vo=gpu --profile=fast" "*" "$wp" >/dev/null 2>&1 &
        disown

        echo "video" > "$HOME/.cache/current_wallpaper_type"
        colors_src="$frame"
        ;;
    *)
        awww img "$wp" "${TRANSITION[@]}"

        echo "image" > "$HOME/.cache/current_wallpaper_type"
        colors_src="$wp"
        ;;
esac

echo "$wp" > "$HOME/.cache/current_wallpaper"

# Cores em segundo plano, para nao atrasar nada. Apague esta linha se nao quiser o wallust.
wallust run "$colors_src" >/dev/null 2>&1 &
