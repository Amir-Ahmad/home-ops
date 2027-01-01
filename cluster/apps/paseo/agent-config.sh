#!/bin/sh
set -eu

repo="$HOME/.local/share/agent-config"
url=https://github.com/amirahmad/agent-config.git

gitlab() {
    git -c 'credential.https://github.com.helper=!glab auth git-credential' "$@"
}

if [ -d "$repo/.git" ]; then
    gitlab -C "$repo" pull --ff-only origin main
else
    gitlab clone --branch main --single-branch "$url" "$repo"
fi
unset GITLAB_TOKEN

cd "$repo"
mise trust mise.toml
mise install
mise apply
