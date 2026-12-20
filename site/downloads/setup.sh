#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 || "$1" != https://* ]]; then
    echo "Usage: bash setup.sh <HTTPS downloads URL from the course website>" >&2
    exit 1
fi

downloads_url=${1%/}
course_folder=${IMV_HOME:-"$HOME/industrial-machine-vision"}
mkdir -p "$course_folder"
cd "$course_folder"
course_folder=$(pwd -P)
tools_folder="$course_folder/.tools"
uv="$tools_folder/uv"
mkdir -p "$tools_folder"

stage_folder=$(mktemp -d "$course_folder/.setup.XXXXXX")
trap 'rm -rf -- "$stage_folder"' EXIT
trap 'echo "Setup did not complete. Check the error and your internet connection, then run the setup command again." >&2' ERR

download() {
    curl --fail --silent --show-error --location --retry 3 \
        --proto '=https' --proto-redir '=https' "$1" -o "$2"
    if [[ ! -s "$2" ]]; then
        echo "The download from $1 was empty." >&2
        return 1
    fi
}

echo "Setting up Industrial Machine Vision in $course_folder"

if [[ ! -x "$uv" ]]; then
    echo "Installing the course-local uv package manager..."
    download "https://astral.sh/uv/install.sh" "$stage_folder/install-uv.sh"
    env -u UV_INSTALL_DIR UV_UNMANAGED_INSTALL="$tools_folder" \
        sh "$stage_folder/install-uv.sh"
    if [[ ! -x "$uv" ]]; then
        echo "The uv installer did not create $uv." >&2
        exit 1
    fi
fi

echo "Downloading the course environment and example programs..."
files=(pyproject.toml uv.lock check-setup.py)
if [[ ! -e capture-frame.py ]]; then
    files+=(capture-frame.py)
fi

# Fetch all files before replacing the environment configuration.
for file in "${files[@]}"; do
    download "$downloads_url/$file" "$stage_folder/$file"
done

for file in "${files[@]}"; do
    if [[ "$file" == capture-frame.py && -e "$file" ]]; then
        continue
    fi
    mv "$stage_folder/$file" "$course_folder/$file"
done

echo "Installing Python and the locked course packages..."
export UV_PROJECT_ENVIRONMENT="$course_folder/.venv"
export UV_PYTHON_INSTALL_DIR="$tools_folder/python"
export UV_CACHE_DIR="$tools_folder/cache"
export UV_PYTHON_INSTALL_BIN=0
"$uv" sync --locked --managed-python --no-build --python 3.11

echo "Checking the Python installation and image-processing libraries..."
.venv/bin/python check-setup.py

printf '\nSetup complete. To capture an image from your laptop\047s webcam:\n'
printf '  cd %q\n' "$course_folder"
echo '  .venv/bin/python capture-frame.py 0 frame.png'
