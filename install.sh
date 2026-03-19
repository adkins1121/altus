#!/usr/bin/env bash
set -euo pipefail

REPO="adkins1121/altus"
PLUGIN_DIR="connect-apps-plugin"
TARGET_DIR="${HOME}/.claude/commands"
COMMANDS_DIR="${TARGET_DIR}/connect-apps"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

info()    { echo -e "${BLUE}[info]${NC} $*"; }
success() { echo -e "${GREEN}[done]${NC} $*"; }
error()   { echo -e "${RED}[error]${NC} $*" >&2; exit 1; }

# Detect download tool
if command -v curl &>/dev/null; then
  dl() { curl -fsSL "$1"; }
elif command -v wget &>/dev/null; then
  dl() { wget -qO- "$1"; }
else
  error "curl or wget is required to install this plugin."
fi

BASE_URL="https://raw.githubusercontent.com/${REPO}/master/${PLUGIN_DIR}"

COMMANDS=(
  anthropic-setup
  anthropic-stream
  anthropic-tool-use
  anthropic-agent
  anthropic-structured-output
)

info "Installing connect-apps-plugin for Claude Code..."

mkdir -p "${COMMANDS_DIR}"

for cmd in "${COMMANDS[@]}"; do
  file="${cmd}.md"
  url="${BASE_URL}/commands/${file}"
  info "  Downloading ${file}..."
  dl "${url}" > "${COMMANDS_DIR}/${file}"
done

success "Plugin installed to ${COMMANDS_DIR}"
info ""
info "Available slash commands:"
for cmd in "${COMMANDS[@]}"; do
  info "  /${cmd}"
done
info ""
info "Start a Claude Code session in your project and use any of the commands above."
