#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$PROJECT_DIR"
export PROJECT_DIR
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact public preview URL}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to an evidence directory outside the project}"
/usr/bin/time -p node "$PROJECT_DIR/.omgithub/capture.mjs"
