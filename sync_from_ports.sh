#!/bin/sh
# Update every port in this repository from the official ports tree.
# Nothing is committed; review the result with "git status" and "git diff".

set -e

PORTSDIR=${PORTSDIR:-/usr/ports}
cd "$(dirname "$0")"

if [ -n "$(git status --porcelain)" ]; then
    echo "Commit or stash your changes first." >&2
    exit 1
fi

# Fail early if the ports tree cannot be read.
git -C "${PORTSDIR}" rev-parse HEAD

for makefile in */*/Makefile; do
    port=${makefile%/Makefile}
    if ! git -C "${PORTSDIR}" cat-file -e "HEAD:${port}" 2>/dev/null; then
        echo "WARNING: ${port} is not in ${PORTSDIR}, skipped" >&2
        continue
    fi
    rm -rf "${port}"
    git -C "${PORTSDIR}" archive HEAD "${port}" | tar -xf -
done

git status --short
