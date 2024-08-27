#!/bin/bash
          for url in $(yq eval '.episodes[].asset_url' "podcast_config_audio.yaml"); do
            echo "Processing URL: $url"
            video_file=  mp3_url="${url%.mp3}.mp4"
            echo "Processing URL: $url"

            if curl --output /dev/null --silent --head --fail "$mp3_url"; then
              echo "$mp3_url already exists."
            else
              echo "$mp3_url does not exist. Converting $url to mp3..."

              # Use ffmpeg to convert the .mp4 file to .mp3
              # Assuming $url is a valid local file path or accessible URL
              ffmpeg -i "$video_file" $(basename $url)

              echo "Conversion complete: ${url%.mp4}.mp3"
            fi
          done
