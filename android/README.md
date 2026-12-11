# Android

Android scripts and utilities for **Termux**.

## Download Utility

`dl.sh` provides a simple `dl` command for downloading videos and audio using `yt-dlp`.

### Features

- YouTube URLs and search queries
- Video downloads from 240p to 1440p
- Best-quality video with `_p`
- MP3 audio from 64k to 256k
- Best-quality audio with `_k`
- Playlist support
- Automatic output organization

## Setup

termux-setup-storage # Allow termux to download files into your phone's storage
pkg update && pkg upgrade # Update all packages
pkg install python python-pip # Install Python and pip
pip install -U "yt-dlp[default]" # Install yt-dlp with default dependencies
pkg install ffmpeg # OPTIONAL: Install ffmpeg

### 1. Install Termux and Install required packages

Install Termux from **F-Droid** or the official GitHub releases.

Then open Termux and run:

```bash
termux-setup-storage
pkg update -y && pkg upgrade -y
pkg install -y python python-pip ffmpeg curl
pip install -U "yt-dlp[default]"
```

### 4. Download the Script

You don't need Git.

```bash
mkdir -p ~/scripts
curl -L https://raw.githubusercontent.com/sujanroydev/scripts/main/android/termux/dl.sh -o ~/scripts/dl.sh
echo 'source ~/scripts/dl.sh' >> ~/.bashrc
source ~/.bashrc
```

## Usage

```bash
dl <format> <URL or search> <custom folder>
```

### Video

```bash
dl v "https://youtube.com/watch?v=..."
dl _p "https://youtube.com/watch?v=..."
dl 360p "https://youtube.com/watch?v=..."
dl 720p "lofi music"
dl 1080p "https://youtube.com/watch?v=..." Movies
```

| Format  | Description            |
| ------- | ---------------------- |
| `v`     | 360p                   |
| `_p`    | Best available quality |
| `240p`  | Up to 240p             |
| `360p`  | Up to 360p             |
| `480p`  | Up to 480p             |
| `720p`  | Up to 720p             |
| `1080p` | Up to 1080p            |
| `1440p` | Up to 1440p            |

### Audio

```bash
dl a "https://youtube.com/watch?v=..."
dl _k "https://youtube.com/watch?v=..."
dl 64k "some song"
dl 128k "https://youtube.com/watch?v=..."
dl 256k "https://youtube.com/watch?v=..."
```

| Format | Description                  |
| ------ | ---------------------------- |
| `a`    | 128 kbps                     |
| `_k`   | Best available audio quality |
| `64k`  | 64 kbps                      |
| `128k` | 128 kbps                     |
| `256k` | 256 kbps                     |

## Search

You can use a search query instead of a URL:

```bash
dl 720p "javascript tutorial"
dl 128k "song name"
```

The first YouTube search result is downloaded.

## Output

Videos are saved to:

```text
/storage/emulated/0/Videos/Downloads
```

Audio is saved to:

```text
/storage/emulated/0/Music/Downloads
```

Playlists are automatically organized into folders using their playlist name.

## Update

Update `yt-dlp` and download the latest version of the script:

```bash
dl -U
```

The script reloads itself after updating.

To update `yt-dlp` separately:

```bash
pip install -U "yt-dlp[default]"
```

## Quick Setup

If you already have Termux installed, you can set everything up with:

```bash
termux-setup-storage
pkg update -y && pkg upgrade -y
pkg install -y python python-pip ffmpeg curl
pip install -U "yt-dlp[default]"
mkdir -p ~/scripts
curl -L https://raw.githubusercontent.com/sujanroydev/scripts/main/android/termux/dl.sh -o ~/scripts/dl.sh
echo 'source ~/scripts/dl.sh' >> ~/.bashrc
source ~/.bashrc
```

Then:

```bash
dl 720p "your video"
```
