#!/usr/bin/env bash
set -euo pipefail

CLUSTER="${CLUSTER:?CLUSTER is not set}"
PVCS_DIR="${PVCS_DIR:?PVCS_DIR is not set}"
EXCLUSIONS_FILE="${EXCLUSIONS_FILE:?EXCLUSIONS_FILE is not set}"

if [[ ! -f "${EXCLUSIONS_FILE}" ]]; then
    echo "Exclusions file not found"
    exit 1
fi

# Check DNS and TCP connectivity before cloning any PVCs.
S3_ENDPOINT="${S3_ENDPOINT:?S3_ENDPOINT is not set}"
for attempt in 1 2 3; do
    # shellcheck disable=SC2016 # The child shell opens the socket under timeout.
    if timeout 2s bash -c 'true > "$1"' _ "/dev/tcp/${S3_ENDPOINT}/443"; then
        break
    fi
    echo "Cannot reach ${S3_ENDPOINT}:443 (attempt ${attempt}/3)" >&2
    if (( attempt == 3 )); then
        exit 1
    fi
    sleep 1
done

# temp_dir needs to be in /data as /tmp is a different partition and reflinks won't work.
mkdir -p /data/snapshots
temp_dir="$(mktemp -d -p /data/snapshots/)"
trap 'rm -rf "$temp_dir"' EXIT

for f in "${PVCS_DIR}"/*; do
    dir="$(basename "${f}")"

    if grep -qxF "${dir}" "$EXCLUSIONS_FILE"; then
        echo "Skipping directory ${f}"
        continue
    fi

    echo "Backing up directory ${f}"
    cp -a --reflink=always "${f}" "${temp_dir}"

    if [[ -f "/config/${dir}.kopiaignore" ]]; then
        echo "Copying .kopiaignore for ${dir}"
        cp "/config/${dir}.kopiaignore" "${temp_dir}/${dir}/.kopiaignore"
    fi

    kopia snap create "${temp_dir}/${dir}" --override-source="root@${CLUSTER}:${PVCS_DIR}/${dir}"
done

echo "Finished running backup"
