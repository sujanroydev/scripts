function dl {
    param(
        [Parameter(Position = 0)]
        [string]$Format,

        [Parameter(Position = 1)]
        [string]$Url,

        [Parameter(Position = 2)]
        [string]$Dir = "Downloads"
    )

    if ($Format -eq "-U") {
        yt-dlp -U
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Warning: yt-dlp update failed. Continuing with dl script update."
        }

        Invoke-WebRequest `
            -Uri "https://raw.githubusercontent.com/sujanroydev/scripts/main/windows/powershell/dl.ps1" `
            -OutFile "$HOME\scripts\dl.ps1" `
            -ErrorAction Stop
        . "$HOME\scripts\dl.ps1"
        Write-Host "yt-dlp and dl script updated."
        return
    }

    # Short aliases
    switch ($Format) {
        "v" { $Format = "360p" }
        "2k" { $Format = "1440p" }
        "4k" { $Format = "2160p" }
        "8k" { $Format = "4320p" }
        "16k" { $Format = "8640p" }
        "a" { $Format = "128k" }
    }

    # Validate input
    if ([string]::IsNullOrWhiteSpace($Format) -or [string]::IsNullOrWhiteSpace($Url)) {
        Write-Host "Usage: dl [format] [URL or search] [custom folder]"
        Write-Host ""
        Write-Host "Video: v _p 240p 360p 480p 720p 1080p 2k 4k 8k 16k"
        Write-Host "Audio: a _k 64k 128k 256k"
        return
    }

    if ([string]::IsNullOrWhiteSpace($Dir)) {
        $Dir = "Downloads"
    }

    # Track whether the input was a direct URL
    $IsUrl = $Url -match '^https?://'

    # If input isn't a URL, search YouTube
    if (-not $IsUrl) {
        $Url = "ytsearch1:$Url"
    }

    switch -Regex ($Format) {

        '^(_p|240p|360p|480p|720p|1080p|1440p|2160p|4320p|8640p)$' {
            $outputDir = "D:\Videos"
            New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

            if ($IsUrl) {
                $outputPath = "$outputDir\%(playlist_title|$Dir)s\%(playlist_index&{} - |)s%(title)s.%(ext)s"
            }
            else {
                $outputPath = "$outputDir\$Dir\%(title)s.%(ext)s"
            }

            # Best available video quality
            if ($Format -eq "_p") {
                yt-dlp `
                    -f "bestvideo+bestaudio/best" `
                    --merge-output-format mp4 `
                    -o "$outputPath" `
                    "$Url"

                return $LASTEXITCODE
            }

            # Fixed video quality
            $height = $Format -replace 'p$', ''

            yt-dlp `
                -f "bestvideo[height<=$height][vcodec^=avc1]+bestaudio[acodec^=mp4a]/bestvideo[height<=$height]+bestaudio/best[height<=$height]" `
                --merge-output-format mp4 `
                -o "$outputPath" `
                "$Url"

            return $LASTEXITCODE
        }

        '^(_k|64k|128k|256k)$' {
            $outputDir = "D:\Music"
            New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

            if ($IsUrl) {
                $outputPath = "$outputDir\%(playlist_title|$Dir)s\%(playlist_index&{} - |)s%(title)s.%(ext)s"
            }
            else {
                $outputPath = "$outputDir\$Dir\%(title)s.%(ext)s"
            }

            # Best MP3 quality
            if ($Format -eq "_k") {
                yt-dlp `
                    -f "bestaudio" `
                    -x `
                    --audio-format mp3 `
                    --audio-quality 0 `
                    -o "$outputPath" `
                    "$Url"

                return $LASTEXITCODE
            }

            # Fixed audio bitrate
            yt-dlp `
                -f "bestaudio" `
                -x `
                --audio-format mp3 `
                --audio-quality "$Format" `
                -o "$outputPath" `
                "$Url"

            return $LASTEXITCODE
        }

        default {
            Write-Host "Invalid format: $Format"
            Write-Host ""
            Write-Host "Video: v _p 240p 360p 480p 720p 1080p 2k 4k 8k 16k"
            Write-Host "Audio: a _k 64k 128k 256k"
            return 1
        }
    }
}
