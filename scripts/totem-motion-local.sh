#!/usr/bin/env bash
# Render an existing GIF or clip without calling a generation API.
set -euo pipefail
input="${1:?Uso: bash scripts/totem-motion-local.sh entrada.gif [saida.mp4]}"
output="${2:-totem-motion.mp4}"
command -v ffmpeg >/dev/null || { echo "Instale FFmpeg."; exit 1; }
ffmpeg -hide_banner -y -i "$input" -vf "tpad=stop_mode=clone:stop_duration=1.3,minterpolate=fps=30:mi_mode=mci:mc_mode=aobmc:me_mode=bidir:vsbmc=1,scale=720:720:force_original_aspect_ratio=decrease:flags=lanczos,pad=720:720:(ow-iw)/2:(oh-ih)/2,format=yuv420p" -an -c:v libx264 -crf 20 -preset fast -movflags +faststart "$output"
echo "Renderização local concluída: $output"
