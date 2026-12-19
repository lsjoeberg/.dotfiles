#!/usr/bin/env zsh
set -euo pipefail

# Automatically disable colors if output is piped or redirected to a file
if [[ -t 1 ]]; then
  readonly COLOR_RESET='\033[0m'
  readonly COLOR_DEBUG='\033[0;36m' # Cyan
  readonly COLOR_INFO='\033[0;32m'  # Green
  readonly COLOR_WARN='\033[0;33m'  # Yellow
  readonly COLOR_ERROR='\033[0;31m' # Red
  readonly COLOR_FATAL='\033[1;31m' # Bold Red
else
  readonly COLOR_RESET=''
  readonly COLOR_DEBUG=''
  readonly COLOR_INFO=''
  readonly COLOR_WARN=''
  readonly COLOR_ERROR=''
  readonly COLOR_FATAL=''
fi

# Core logging helper
_log() {
  local level="$1"
  local color="$2"
  shift 2
  local timestamp
  timestamp=$(date +"%Y-%m-%d %H:%M:%S")

  # Send WARN, ERROR, and FATAL to stderr; everything else to stdout
  if [[ "$level" =~ ^(WARN|ERROR|FATAL)$ ]]; then
    printf "%b[%s] [%-5s]%b %s\n" "$color" "$timestamp" "$level" "$COLOR_RESET" "$*" >&2
  else
    printf "%b[%s] [%-5s]%b %s\n" "$color" "$timestamp" "$level" "$COLOR_RESET" "$*"
  fi
}

# Public logging functions
log_debug() { [[ "${DEBUG:-0}" == "1" ]] && _log "DEBUG" "$COLOR_DEBUG" "$@"; }
log_info() { _log "INFO" "$COLOR_INFO" "$@"; }
log_warn() { _log "WARN" "$COLOR_WARN" "$@"; }
log_error() { _log "ERROR" "$COLOR_ERROR" "$@"; }
log_fatal() {
  _log "FATAL" "$COLOR_FATAL" "$@"; exit 1
}

# --- STOW PACKAGES -----------------------------------------------------------

PACKAGES=(
  "git"
  "nvim"
  "term"
  "zsh"
)

# Ensure CWD is root of .dotfiles repo.
pushd "$(dirname "$0")"

# Stow each package.
log_info "Stowing packags..."
for pkg in "${PACKAGES[@]}"; do
  stow -v "$pkg"
done

# Mise pkg should not like the entire mise/.confg dir; only each file.
stow -v --no-folding mise

log_info "Dotfiles installed."
popd

# --- INSTALL ANTIDOTE --------------------------------------------------------
if [ -z $ZDOTDIR ]; then
  source "$HOME/.zshenv"
fi
if [ ! -d "$ZDOTDIR/.antidote" ]; then
  log_info "Installing antidote..."
  git clone --depth=1 https://github.com/mattmc3/antidote.git "${ZDOTDIR}/.antidote"
  log_info "antidote installed at ${ZDOTDIR}/.antidote"
fi

# --- CHECK MISE --------------------------------------------------------------
if ! command -v mise >/dev/null 2>&1; then
  log_warn "mise not found on path; download at https://mise.jdx.dev/"
fi
log_info "Restart the shell and run 'mise install' to install tools."
