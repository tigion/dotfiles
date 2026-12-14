#!/usr/bin/env bash
# exiftool "-AllDates=2001:09:13 12:00:00" Bild\ 451.jpg

DRY_RUN=0
BACKUP=0

START_DATETIME=$1
INTERVAL=1
FOLDER=${2:-.}

set -euo pipefail

# Checks if exiftool is installed.
if ! command -v exiftool &>/dev/null; then
  echo "Error: exiftool is not installed."
  exit 1
fi

EXIF_OPTS=(-m -q)

# Checks start datetime format.
if ! date -j -f "%Y:%m:%d %H:%M:%S" "$START_DATETIME" &>/dev/null; then
  echo "Error: Invalid start datetime format. Use 'YYYY:MM:DD HH:MM:SS'."
  exit 1
fi

# Checks if the folder exists.
if [[ ! -d "$FOLDER" ]]; then
  echo "Error: '$FOLDER' is not a valid directory."
  exit 1
fi

images=()
while IFS= read -r -d '' file; do
  images+=("${file#./}")
done < <(find "$FOLDER" -maxdepth 1 -type f \( -name '*.jpg' -o -name '*.JPG' -o -name '*.jpeg' -o -name '*.m4v' -o -name '*.mp4' \) -print0 | sort -z -V)
# done < <(find "$FOLDER" -maxdepth 1 -type f \( -name '*.jpg' -o -name '*.JPG' -o -name '*.jpeg' \) -print0 | sort -z -V)

datetime="$START_DATETIME"
for image in "${images[@]}"; do
  printf "Update '%s' -> %s\n" "$image" "$datetime"
  if [[ $DRY_RUN -eq 1 ]]; then
    echo "Dry run: exiftool ${EXIF_OPTS[@]} -AllDates=\"$datetime\" \"$image\""
  else
    exiftool "${EXIF_OPTS[@]}" -AllDates="$datetime" "$image"
  fi

  # Increment the date by the specified interval (in seconds)
  datetime=$(date -j -f "%Y:%m:%d %H:%M:%S" -v+"$INTERVAL"S "$datetime" "+%Y:%m:%d %H:%M:%S") # macOS
  # datetime=$(date -d "$datetime + $INTERVAL second" +"%Y:%m:%d %H:%M:%S") # Linux
done
