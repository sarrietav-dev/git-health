#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="git-health"
REPO="sarrietav-dev/git-health"
RAW_URL="https://raw.githubusercontent.com/${REPO}/main/git-health"

echo "Installing ${SCRIPT_NAME}..."

curl -fsSL "$RAW_URL" -o "/tmp/${SCRIPT_NAME}"
chmod +x "/tmp/${SCRIPT_NAME}"

if [ -w "$INSTALL_DIR" ]; then
  mv "/tmp/${SCRIPT_NAME}" "${INSTALL_DIR}/${SCRIPT_NAME}"
else
  sudo mv "/tmp/${SCRIPT_NAME}" "${INSTALL_DIR}/${SCRIPT_NAME}"
fi

echo "Done. Run 'git health' from any repo."
