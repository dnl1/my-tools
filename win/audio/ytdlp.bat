@echo off
yt-dlp -f bestaudio -x --audio-format mp3 --audio-quality 0 -o "%%(title)s.%%(ext)s" %1
