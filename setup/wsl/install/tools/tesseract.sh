#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="tesseract"
METHOD="apt"

check_tool() { have tesseract; }
version_tool() { tesseract --version 2>&1 | head -n1; }
install_tool() { apt_install tesseract-ocr tesseract-ocr-eng; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
