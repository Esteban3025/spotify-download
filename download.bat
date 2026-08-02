@echo off
if not exist "musica" mkdir "musica"

for /f "usebackq delims=" %%A in (canciones.txt) do yt-dlp -x --audio-format mp3 --audio-quality 0 -o "musica\%%(title)s.%%(ext)s" "ytsearch1:%%A audio"