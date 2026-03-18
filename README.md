# Windows CLI Helpers

Small collection of Windows `.bat` scripts for everyday terminal tasks, with a simple installer that adds the local command folder to your user `PATH`.

## What this project includes

- `install.bat`: adds the `win` directory to the user `PATH`
- `install-deps.bat`: installs external dependencies for audio and media commands
- `win\deps-check.bat`: checks whether common dependencies are available in `PATH`
- `win\nginx-start.bat`: starts nginx from the configured installation directory
- `win\nginx-stop.bat`: stops a running nginx instance
- `win\nginx-test.bat`: validates nginx configuration
- `win\nginx-reload.bat`: reloads nginx configuration
- `win\nginx-restart.bat`: stops and starts nginx
- `win\freeport.bat`: shows and kills the process using a given port
- `win\audio\demucs.bat`: runs `demucs` with a PATH-friendly wrapper
- `win\audio\audio-info.bat`: prints audio metadata through `ffprobe`
- `win\audio\splitstems.bat`: splits an audio file into stems with a default Demucs model
- `win\audio\grabstems.bat`: downloads audio and immediately splits stems
- `win\audio\karaoke.bat`: exports an instrumental karaoke file from an input track
- `win\audio\export-audio.bat`: exports audio files with default `ffmpeg` presets
- `win\audio\ytdlp.bat`: downloads audio with `yt-dlp` and converts it to MP3
- `win\whoport.bat`: shows which process is using a port
- `win\killport.bat`: kills the process attached to a port

## Structure

```text
.
|-- install.bat
|-- install-deps.bat
|-- README.md
`-- win/
    |-- audio/
    |   |-- audio-info.bat
    |   |-- demucs.bat
    |   |-- export-audio.bat
    |   |-- grabstems.bat
    |   |-- karaoke.bat
    |   |-- splitstems.bat
    |   `-- ytdlp.bat
    |-- deps-check.bat
    |-- freeport.bat
    |-- killport.bat
    |-- nginx-reload.bat
    |-- nginx-restart.bat
    |-- nginx-start.bat
    |-- nginx-stop.bat
    |-- nginx-test.bat
    |-- whoport.bat
```

## Setup

1. Clone or download this repository.
2. Run `install-deps.bat` to install external tools such as `Python`, `yt-dlp`, `ffmpeg`, and `demucs`.
3. Run `install.bat` to add `win` and `win\audio` to your user `PATH`.
4. Restart your terminal.

After setup, the commands in `win` and `win\audio` can be executed from any directory.

## Available commands

### `ytdlp`

Downloads the best available audio from a URL and converts it to MP3.

```bat
ytdlp "https://www.youtube.com/watch?v=EXAMPLE"
```

Current behavior:

- uses `yt-dlp`
- extracts audio only
- converts output to `mp3`
- saves the file using the video title

Dependencies:

- `yt-dlp`
- `ffmpeg` available in `PATH`

### `demucs`

Runs Demucs directly through a local wrapper.

```bat
demucs --help
```

The wrapper tries, in order:

- `demucs`
- `python -m demucs`
- `py -m demucs`

### `splitstems`

Splits an input file into stems using Demucs.

```bat
splitstems song.mp3
splitstems song.mp3 htdemucs_ft stems
```

Defaults:

- model: `htdemucs`
- output directory: `stems`

### `grabstems`

Downloads audio from a URL and immediately runs stem separation.

```bat
grabstems "https://www.youtube.com/watch?v=EXAMPLE"
grabstems "https://www.youtube.com/watch?v=EXAMPLE" htdemucs_ft stems
```

Defaults:

- model: `htdemucs`
- output directory: `stems`

### `karaoke`

Generates a karaoke-style export from an input track by splitting stems and exporting the instrumental result.

```bat
karaoke song.mp3
karaoke song.mp3 exports\song-karaoke.mp3
```

Default output:

- `exports\<input-name>-karaoke.mp3`

### `export-audio`

Exports an input file using `ffmpeg` presets.

```bat
export-audio input.wav
export-audio input.wav flac
export-audio input.wav wav exports\clean.wav
```

Supported formats:

- `mp3` with `320k`
- `wav` as `pcm_s16le`
- `flac`

Default output directory:

- `exports`

### `audio-info`

Displays audio metadata using `ffprobe`.

```bat
audio-info song.mp3
```

Typical output includes:

- codec
- duration
- bitrate
- sample rate
- channel count

### `whoport`

Shows connections and PIDs associated with a port.

```bat
whoport 3000
```

Typical use cases:

- check which process is occupying port `3000`
- confirm the PID before killing a process

### `killport`

Kills the process currently using the provided port.

```bat
killport 3000
```

Expected flow:

1. the script finds the PID through `netstat`
2. it runs `taskkill /PID <pid> /F`
3. it prints `Done.`

### `nginx-start`

Starts nginx using `NGINX_HOME` or the default path `C:\nginx-1.28.0`.

```bat
nginx-start
```

### `nginx-stop`

Stops nginx using `nginx.exe -s stop`.

```bat
nginx-stop
```

### `nginx-reload`

Reloads nginx configuration using `nginx.exe -s reload`.

```bat
nginx-reload
```

### `nginx-test`

Validates nginx configuration using `nginx.exe -t`.

```bat
nginx-test
```

### `nginx-restart`

Stops and starts nginx using the local wrappers.

```bat
nginx-restart
```

### `freeport`

Shows which process is using a port and then attempts to kill it.

```bat
freeport 3000
```

### `deps-check`

Checks whether common tools are available in `PATH`.

```bat
deps-check
```

Current checks:

- `winget`
- `yt-dlp`
- `ffmpeg`
- `ffprobe`
- `python`
- `demucs`
- `nginx`
- `nssm`

## Dependency installation

`install-deps.bat` uses `winget` to install:

- `Python` if it is not already available
- `yt-dlp`
- `ffmpeg` via `Gyan.FFmpeg`

It also installs:

- `demucs` through `pip`

If `winget` is not available, the script stops and asks you to install the tools manually.

## Requirements

- Windows
- `cmd` or PowerShell
- permission to update the current user's `PATH`
- `winget` if you want to use `install-deps.bat`
- `pip` support through Python if you want Demucs installed automatically

## Notes

- `install.bat` updates only the current user's `PATH`
- `install.bat` adds both `win` and `win\audio`
- `install.bat` does not duplicate entries if the directories are already present
- nginx scripts use `C:\nginx-1.28.0` by default and can be redirected with `NGINX_HOME`
- `killport` may attempt to kill more than one PID if multiple entries are returned for the same port
- newly installed tools may require a terminal restart before they are available
