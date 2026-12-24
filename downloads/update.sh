#!/usr/bin/env bash

if [ -z "${BASH_VERSION:-}" ]; then
    printf '%s\n' 'Run the updater using Bash.' '  bash ./update.sh' >&2
    return 1 2>/dev/null || exit 1
fi
if [[ -n "${BASH_SOURCE[0]-}" && "${BASH_SOURCE[0]}" != "$0" ]]; then
    printf '%s\n' 'Run the updater using Bash.' '  bash ./update.sh' >&2
    return 1
fi

main() (
    set -euo pipefail

    local course_folder
    course_folder=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
    local site_url=${IMV_SITE_URL:-https://changyaochen.github.io/MECE4614}
    site_url=${site_url%/}
    if [[ "$site_url" != https://* ]]; then
        echo 'The course website URL must use HTTPS.' >&2
        exit 1
    fi

    local stage_folder
    stage_folder=$(mktemp -d "$course_folder/.update.XXXXXX")
    trap 'rm -rf -- "$stage_folder"' EXIT
    echo '📥 Checking for course updates...'
    curl --fail --silent --show-error --location --retry 3 \
        --proto '=https' --proto-redir '=https' "$site_url/setup.sh" -o "$stage_folder/setup.sh"
    if [[ ! -s "$stage_folder/setup.sh" ]]; then
        echo 'The installer download was empty. Please try again.' >&2
        exit 1
    fi
    IMV_HOME="$course_folder" bash "$stage_folder/setup.sh" "$site_url/downloads"
    echo '✅ Course update complete.'
)

main "$@"
