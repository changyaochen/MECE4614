#!/usr/bin/env bash

# Source commands run in the caller's shell and can change its behavior.
if [ -z "${BASH_VERSION:-}" ]; then
    printf '%s\n' 'Run the installer using Bash.' '  bash ./setup.sh' >&2
    return 1 2>/dev/null || exit 1
fi
if [[ -n "${BASH_SOURCE[0]-}" && "${BASH_SOURCE[0]}" != "$0" ]]; then
    printf '%s\n' 'Run the installer using Bash.' '  bash ./setup.sh' >&2
    return 1
fi

readonly DEFAULT_DOWNLOADS_URL='https://changyaochen.github.io/MECE4614/downloads'
readonly COURSE_FOLDER_NAME='industrial-machine-vision'
readonly UV_VERSION='0.14.0'
readonly PYTHON_VERSION='3.13'

download_file() {
    local url=$1
    local destination=$2
    curl --fail --silent --show-error --location --retry 3 \
        --proto '=https' --proto-redir '=https' "$url" -o "$destination"
    if [[ ! -s "$destination" ]]; then
        echo "The download from $url was empty." >&2
        return 1
    fi
}

installed_uv_version() {
    local uv=$1
    "$uv" --version 2>/dev/null | awk '$1 == "uv" { print $2 }'
}

install_uv() {
    local tools_folder=$1
    local stage_folder=$2
    local uv="$tools_folder/uv"

    if [[ "$(installed_uv_version "$uv" || true)" == "$UV_VERSION" ]]; then
        echo "  uv $UV_VERSION is already installed."
        return
    fi

    download_file "https://astral.sh/uv/$UV_VERSION/install.sh" "$stage_folder/install-uv.sh"
    env -u UV_INSTALL_DIR UV_UNMANAGED_INSTALL="$tools_folder" \
        sh "$stage_folder/install-uv.sh"
    if [[ "$(installed_uv_version "$uv" || true)" != "$UV_VERSION" ]]; then
        echo "The uv installer did not install the expected version ($UV_VERSION)." >&2
        return 1
    fi
}

download_course_files() {
    local downloads_source=$1
    local course_folder=$2
    local stage_folder=$3
    local file
    local -a files=(pyproject.toml uv.lock check-setup.py course-check-camera.py update.sh update.ps1)

    # Fetch all files before replacing the environment configuration.
    for file in "${files[@]}"; do
        echo "  $file"
        if [[ "$downloads_source" == https://* ]]; then
            download_file "$downloads_source/$file" "$stage_folder/$file"
        else
            cp "$downloads_source/$file" "$stage_folder/$file"
        fi
    done

    for file in "${files[@]}"; do
        mv "$stage_folder/$file" "$course_folder/$file"
    done
}

cleanup() {
    local status=$1
    local stage_folder=$2
    rm -rf -- "$stage_folder" || true
    if (( status != 0 )); then
        echo "❌ Setup did not complete. Check the error and run the setup command again." >&2
    fi
}

# A subshell keeps directory changes and the cleanup trap within setup.
main() (
    set -euo pipefail

    local downloads_source=${1:-$DEFAULT_DOWNLOADS_URL}
    if [[ $# -gt 1 ]]; then
        echo "Usage: bash setup.sh [HTTPS downloads URL or local directory]" >&2
        exit 1
    fi

    # A direct invocation from the course checkout uses its local assets.
    if [[ $# -eq 0 && -n "${BASH_SOURCE[0]-}" ]]; then
        local script_folder
        script_folder=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
        if [[ -f "$script_folder/downloads/uv.lock" ]]; then
            downloads_source="$script_folder/downloads"
        fi
    fi

    if [[ "$downloads_source" == https://* ]]; then
        downloads_source=${downloads_source%/}
    elif [[ -d "$downloads_source" ]]; then
        downloads_source=$(cd -- "$downloads_source" && pwd -P)
    else
        echo "Use an HTTPS downloads URL or an existing local downloads directory." >&2
        exit 1
    fi

    local default_folder="$HOME/$COURSE_FOLDER_NAME"
    local course_folder=${IMV_HOME:-}
    if [[ -z "$course_folder" ]]; then
        if { exec 3<>/dev/tty; } 2>/dev/null; then
            printf 'Project directory [%s]: ' "$default_folder" >&3
            IFS= read -r course_folder <&3 || course_folder=''
            exec 3>&-
        fi
        course_folder=${course_folder:-$default_folder}
    fi
    if [[ "$course_folder" == '~' ]]; then
        course_folder=$HOME
    elif [[ "$course_folder" == '~/'* ]]; then
        course_folder="$HOME/${course_folder:2}"
    fi
    mkdir -p "$course_folder"
    cd "$course_folder"
    course_folder=$(pwd -P)
    local tools_folder="$course_folder/.tools"
    mkdir -p "$tools_folder"

    local stage_folder
    stage_folder=$(mktemp -d "$course_folder/.setup.XXXXXX")
    trap 'cleanup "$?" "$stage_folder"' EXIT

    echo "Setting up Industrial Machine Vision in $course_folder"
    echo "🧰 [1/4] Checking uv $UV_VERSION..."
    install_uv "$tools_folder" "$stage_folder"

    echo "📦 [2/4] Downloading course files..."
    download_course_files "$downloads_source" "$course_folder" "$stage_folder"
    rm -rf -- "$stage_folder"

    echo "🐍 [3/4] Setting up Python $PYTHON_VERSION and the locked packages..."
    UV_PROJECT_ENVIRONMENT=.venv "$tools_folder/uv" sync \
        --locked --managed-python --no-build --python "$PYTHON_VERSION"

    echo '🔎 [4/4] Checking the Python environment...'
    .venv/bin/python check-setup.py

    printf "\n✅ Setup complete. To capture an image from your laptop's webcam:\n"
    printf '  cd %q\n' "$course_folder"
    echo '  .venv/bin/python course-check-camera.py 0 frame.png'
)

main "$@"
