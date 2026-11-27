#!/bin/bash

set -e

PUSH=false
PLATFORM=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --push) PUSH=true ;;
    --platform)
      if [ "$#" -lt 2 ] || [ -z "$2" ] || [[ "$2" == --* ]]; then
        echo "Missing value for --platform" >&2
        exit 1
      fi
      PLATFORM="$2"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      echo "Usage: $0 [--push] [--platform linux/amd64]" >&2
      exit 1
      ;;
  esac
  shift
done

BUILD_ARGS=()
if [ -n "$PLATFORM" ]; then
  BUILD_ARGS+=(--platform "$PLATFORM")
fi

VERSION="2.0.0-alpha.1"
IMAGE_NAME="zbjumper/builder-node"
TAG="${IMAGE_NAME}:${VERSION}-node26"

echo "Building: ${TAG}"
docker build "${BUILD_ARGS[@]}" -t "${TAG}" -f node26/Dockerfile .

if [ "$PUSH" = true ]; then
  echo "Pushing: ${TAG}"
  docker push "${TAG}"
fi
