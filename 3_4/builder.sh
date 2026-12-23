#!/bin/sh
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <github-repo> <dockerhub-repo>" >&2
  exit 1
fi

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

git clone "https://github.com/${GITHUB_REPO}.git" "$TMP_DIR"
docker build -t "$DOCKERHUB_REPO" "$TMP_DIR"
docker push "$DOCKERHUB_REPO"

