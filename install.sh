#!/usr/bin/env bash
# ============================================================
#  Obsidian Claw — Universal Installer
#  Supports: macOS, Linux, Windows (via Git Bash / WSL)
#  Usage: curl -fsSL https://raw.githubusercontent.com/EdsonAlacantara/Obsidian-Claw/main/install.sh | bash
# ============================================================

set -e

REPO="EdsonAlacantara/Obsidian-Claw"
INSTALL_DIR="$HOME/.obsidian-claw"
BIN_DIR="$HOME/.local/bin"
VERSION="latest"

# ── Colors ──────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

print_header() {
  echo -e "${CYAN}${BOLD}"
  echo "  ╔═══════════════════════════════════════╗"
  echo "  ║        🦅  Obsidian Claw              ║"
  echo "  ║   Ontology Builder for Obsidian       ║"
  echo "  ╚═══════════════════════════════════════╝"
  echo -e "${NC}"
}

info()    { echo -e "${CYAN}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}[✓]${NC}    $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error()   { echo -e "${RED}[ERROR]${NC} $*"; exit 1; }

# ── Detect OS ───────────────────────────────────────────────
detect_os() {
  case "$(uname -s)" in
    Darwin*)  OS="macos" ;;
    Linux*)   OS="linux" ;;
    MINGW*|MSYS*|CYGWIN*) OS="windows" ;;
    *)        error "Unsupported OS: $(uname -s)" ;;
  esac
  info "Detected OS: $OS"
}

# ── Check dependencies ──────────────────────────────────────
check_deps() {
  info "Checking dependencies..."

  # Python 3.10+
  if command -v python3 &>/dev/null; then
    PY_VER=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
    PY_MAJOR=$(echo "$PY_VER" | cut -d. -f1)
    PY_MINOR=$(echo "$PY_VER" | cut -d. -f2)
    if [ "$PY_MAJOR" -ge 3 ] && [ "$PY_MINOR" -ge 10 ]; then
      success "Python $PY_VER found"
    else
      error "Python 3.10+ required. Found $PY_VER. Install from https://python.org"
    fi
  else
    error "Python 3 not found. Install from https://python.org"
  fi

  # pip
  if ! command -v pip3 &>/dev/null && ! python3 -m pip --version &>/dev/null 2>&1; then
    error "pip not found. Run: python3 -m ensurepip --upgrade"
  fi
  success "pip found"

  # git (optional but recommended)
  if command -v git &>/dev/null; then
    success "git found"
  else
    warn "git not found. Some features may be limited."
  fi
}

# ── Install ─────────────────────────────────────────────────
install_obsidian_claw() {
  info "Installing Obsidian Claw to $INSTALL_DIR..."

  # Create directories
  mkdir -p "$INSTALL_DIR"
  mkdir -p "$BIN_DIR"

  # Clone or download
  if command -v git &>/dev/null; then
    if [ -d "$INSTALL_DIR/.git" ]; then
      info "Updating existing installation..."
      git -C "$INSTALL_DIR" pull --quiet
    else
      git clone --depth=1 "https://github.com/$REPO.git" "$INSTALL_DIR" --quiet
    fi
  else
    info "Downloading release archive..."
    ARCHIVE_URL="https://github.com/$REPO/archive/refs/heads/main.tar.gz"
    curl -fsSL "$ARCHIVE_URL" | tar -xz -C "$INSTALL_DIR" --strip-components=1
  fi

  # Install Python package
  info "Installing Python dependencies..."
  python3 -m pip install --quiet --upgrade pip
  python3 -m pip install --quiet -r "$INSTALL_DIR/requirements.txt" 2>/dev/null || true
  python3 -m pip install --quiet -e "$INSTALL_DIR" 2>/dev/null || true

  # Create CLI wrapper
  create_cli_wrapper
}

create_cli_wrapper() {
  WRAPPER="$BIN_DIR/obsidian-claw"

  cat > "$WRAPPER" << 'WRAPPER_EOF'
#!/usr/bin/env bash
INSTALL_DIR="$HOME/.obsidian-claw"
python3 "$INSTALL_DIR/src/cli.py" "$@"
WRAPPER_EOF

  chmod +x "$WRAPPER"
  success "CLI wrapper created at $WRAPPER"
}

# ── PATH setup ──────────────────────────────────────────────
setup_path() {
  if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    info "Adding $BIN_DIR to PATH..."

    SHELL_RC=""
    if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = "/bin/zsh" ]; then
      SHELL_RC="$HOME/.zshrc"
    elif [ -n "$BASH_VERSION" ] || [ "$SHELL" = "/bin/bash" ]; then
      SHELL_RC="$HOME/.bashrc"
    fi

    if [ -n "$SHELL_RC" ]; then
      echo "" >> "$SHELL_RC"
      echo "# Obsidian Claw" >> "$SHELL_RC"
      echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$SHELL_RC"
      warn "Restart your terminal or run: source $SHELL_RC"
    else
      warn "Add $BIN_DIR to your PATH manually"
    fi
  else
    success "PATH already includes $BIN_DIR"
  fi
}

# ── Install Claude Skill ─────────────────────────────────────
install_skill() {
  SKILLS_DIR="$HOME/.claude/skills"
  SKILL_DEST="$SKILLS_DIR/obsidian-claw"

  if [ -d "$SKILLS_DIR" ]; then
    info "Installing Claude skill to $SKILL_DEST..."
    mkdir -p "$SKILL_DEST"
    cp -r "$INSTALL_DIR/skill/"* "$SKILL_DEST/"
    cp -r "$INSTALL_DIR/references" "$SKILL_DEST/"
    cp -r "$INSTALL_DIR/assets" "$SKILL_DEST/"
    success "Claude skill installed at $SKILL_DEST"
  else
    info "Claude skills directory not found. Skill files are at: $INSTALL_DIR/skill/"
    info "To install manually, copy that folder to your Claude skills directory."
  fi
}

# ── Verify ──────────────────────────────────────────────────
verify_install() {
  info "Verifying installation..."

  if [ -f "$INSTALL_DIR/skill/SKILL.md" ]; then
    success "SKILL.md found"
  else
    warn "SKILL.md not found at $INSTALL_DIR/skill/SKILL.md"
  fi

  if [ -f "$BIN_DIR/obsidian-claw" ]; then
    success "CLI binary found"
  fi
}

# ── Main ────────────────────────────────────────────────────
main() {
  print_header
  detect_os
  check_deps
  install_obsidian_claw
  setup_path
  install_skill
  verify_install

  echo ""
  echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${GREEN}${BOLD}  ✅  Obsidian Claw installed successfully!${NC}"
  echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""
  echo -e "  ${BOLD}Quick start:${NC}"
  echo -e "  ${CYAN}obsidian-claw init --vault ~/path/to/your/vault${NC}"
  echo -e "  ${CYAN}obsidian-claw import note.txt --vault ~/vault${NC}"
  echo ""
  echo -e "  ${BOLD}Claude skill:${NC} The skill is ready in your Claude setup."
  echo -e "  Just ask Claude: ${CYAN}\"Help me add this note to my Obsidian vault\"${NC}"
  echo ""
  echo -e "  ${BOLD}Docs:${NC} https://github.com/$REPO"
  echo ""
}

main "$@"
