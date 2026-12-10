#!/usr/bin/env bash

set -eu
set -o pipefail

REPO="Totto16/totto-custom-clang-tidy-module"
RELEASE_TAG="nightly"

usage() {
    echo "Usage: $0 <llvm-version> [architecture]"
    echo ""
    echo "Architectures: arm64, x86_64"
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
    usage
    exit 1
fi

LLVM_VERSION="$1"

if [[ $# -eq 2 ]]; then
    ARCH="$2"
else
    case "$(uname -m)" in
    aarch64 | arm64)
        ARCH="arm64"
        ;;
    x86_64 | amd64)
        ARCH="x86_64"
        ;;
    *)
        echo "Unsupported architecture: $(uname -m)" >&2
        exit 1
        ;;
    esac
fi

case "$ARCH" in
arm64 | x86_64) ;;
*)
    echo "Unsupported architecture: $ARCH" >&2
    usage
    exit 1
    ;;
esac

FILENAME="TottoTidyModule-clang-tidy-${LLVM_VERSION}-${ARCH}.so"

URL="https://github.com/${REPO}/releases/download/${RELEASE_TAG}/${FILENAME}"

DEST="TottoTidyModule.so"

echo "Downloading TottoTidyModule"
echo "  LLVM:         ${LLVM_VERSION}"
echo "  Architecture: ${ARCH}"
echo "  File:         ${FILENAME}"
echo ""

not_found() {
    echo "Can't find requested file" >&2
    exit 1
}

if command -v curl >/dev/null 2>&1; then
    curl -fsSI "$URL" >/dev/null 2>&1 || not_found

    curl -fL --retry 3 "$URL" -o "$DEST"
elif command -v wget >/dev/null 2>&1; then
    wget --spider -q "$URL" || not_found
    wget -O "$DEST" "$URL"
else
    echo "Error: curl or wget is required" >&2
    exit 1
fi

chmod +x "$DEST"

echo ""
echo "Successfully downloaded: $DEST"
