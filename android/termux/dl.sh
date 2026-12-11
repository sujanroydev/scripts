dl() {
    if [ "$1" = "-U" ]; then
        if ! pip install -U "yt-dlp[default]"; then
            echo "Warning: yt-dlp update failed. Continuing with dl script update."
        fi
        curl -fL https://raw.githubusercontent.com/sujanroydev/scripts/main/android/termux/dl.sh -o "$HOME/scripts/dl.sh" || return $?
        source "$HOME/scripts/dl.sh" || return $?
        echo "yt-dlp and dl script updated."
        return 0
    fi

    local format="$1"
    local url="$2"
    local dir="$3"
    local is_url=false

    case "$format" in
        v)
            format="360p"
            ;;
        2k)
            format="1440p"
            ;;
        4k)
            format="2160p"
            ;;
        8k)
            format="4320p"
            ;;
        16k)
            format="8640p"
            ;;
        a)
            format="128k"
            ;;
    esac

    if [ -z "$format" ] || [ -z "$url" ]; then
        echo "Usage: dl [format] [URL or search]"
        echo
        echo "Video: v _p 240p 360p 480p 720p 1080p 2k 4k 8k 16k"
        echo "Audio: a _k 64k 128k 256k"
        return 1
    fi

    if [[ "$url" =~ ^https?:// ]]; then
        is_url=true
    else
        url="ytsearch1:$url"
    fi

    if [[ -z "$dir" ]]; then
        dir="Downloads"
    fi

    case "$format" in
        _p|240p|360p|480p|720p|1080p|1440p)
            local height="${format%p}"

            if $is_url; then
                local path="/storage/emulated/0/Videos/%(playlist_title|$dir)s/%(playlist_index&{} - |)s%(title)s.%(ext)s"
            else
                local path="/storage/emulated/0/Videos/$dir/%(title)s.%(ext)s"
            fi

            if [ "$format" = "_p" ]; then
                yt-dlp \
                    -f "bestvideo+bestaudio/best" \
                    --merge-output-format mp4 \
                    -o "$path" \
                    "$url"
                return $?
            fi

            yt-dlp \
                -f "bestvideo[height<=${height}][vcodec^=avc1]+bestaudio[acodec^=mp4a]/bestvideo[height<=${height}]+bestaudio/best[height<=${height}]" \
                --merge-output-format mp4 \
                -o "$path" \
                "$url"
            ;;

        _k|64k|128k|256k)
            if $is_url; then
                local path="/storage/emulated/0/Music/%(playlist_title|$dir)s/%(playlist_index&{} - |)s%(title)s.%(ext)s"
            else
                local path="/storage/emulated/0/Music/$dir/%(title)s.%(ext)s"
            fi

            if [ "$format" = "_k" ]; then
                yt-dlp \
                    -f "bestaudio" \
                    -x \
                    --audio-format mp3 \
                    --audio-quality 0 \
                    -o "$path" \
                    "$url"
                return $?
            fi

            yt-dlp \
                -f "bestaudio" \
                -x \
                --audio-format mp3 \
                --audio-quality "$format" \
                -o "$path" \
                "$url"
            ;;

        *)
            echo "Invalid format: $format"
            echo
            echo "Video: v _p 240p 360p 480p 720p 1080p 2k 4k 8k 16k"
            echo "Audio: a _k 64k 128k 256k"
            return 1
            ;;
    esac
}
