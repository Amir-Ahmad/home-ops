#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="${SRC_DIR:?SRC_DIR is not set}"
DEST_DIR="${DEST_DIR:?DEST_DIR is not set}"
DEST_USER="${DEST_USER:?DEST_USER is not set}"
SSH_KEY_PATH="${SSH_KEY_PATH:?SSH_KEY_PATH is not set}"

# temp_dir needs to be in /data as /tmp is a different partition and reflinks won't work.
mkdir -p /data/snapshots
temp_dir="$(mktemp -d -p /data/snapshots/)"
trap 'rm -rf "$temp_dir"' EXIT

echo "Cloning up directory ${SRC_DIR}"
cp -a --reflink=always "${SRC_DIR}" "${temp_dir}"

echo "Starting sync from ${SRC_DIR} to ${DEST_DIR}"

rsync -ia --stats \
    --numeric-ids \
    --delete \
    --exclude-from=/scripts/nas_exclusions \
    --rsync-path="sudo rsync" \
    -e "ssh -i ${SSH_KEY_PATH} -l ${DEST_USER} -o StrictHostKeyChecking=no" \
    "${temp_dir}/" "${DEST_DIR}/"

echo "Finished running sync"
