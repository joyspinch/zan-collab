#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
ZAN_LANG_DIR="${ZAN_LANG_DIR:-/Users/qq/Desktop/zan-lang}"
ZANC="${ZANC:-${ZAN_LANG_DIR}/build/zanc}"
OUT_BIN="${OUT_BIN:-${SCRIPT_DIR}/build/ZanCollabServer}"

export DYLD_LIBRARY_PATH="/Users/qq/.homebrew/opt/llvm/lib:${DYLD_LIBRARY_PATH:-}"

mkdir -p "$(dirname "${OUT_BIN}")" "${SCRIPT_DIR}/data" "${SCRIPT_DIR}/logs"

SEARCH_ARGS=(--no-packages --search-root "${ZAN_LANG_DIR}/stdlib")
for d in "${PACKAGES_ROOT}"/*/src; do
    base="$(basename "$(dirname "${d}")")"
    case "${base}" in
        zan-gui|zan-gui-*) continue ;;
    esac
    SEARCH_ARGS+=(--search-root "${d}")
done

echo "[ZanCollabServer] compiling -> ${OUT_BIN}"
rm -f "${OUT_BIN}" "$(dirname "${OUT_BIN}")"/*.dylib
"${ZANC}" "${SEARCH_ARGS[@]}" "${SCRIPT_DIR}/src/Main.zan" -o "${OUT_BIN}"
if [[ "$(uname -s)" == "Darwin" ]]; then
    codesign -f -s - "${OUT_BIN}" >/dev/null 2>&1 || true
fi
echo "[ZanCollabServer] build complete: ${OUT_BIN}"
