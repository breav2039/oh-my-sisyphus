#!/usr/bin/env bash
set -euo pipefail

# oh-my-sisyphus installer
# Usage: ./install.sh [--uninstall] [--alias]

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
AGENTS_DIR="$CLAUDE_DIR/agents"
SKILLS_DIR="$CLAUDE_DIR/skills"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

AGENT_FILES=(sisyphus oracle explore librarian metis momus)
SKILL_DIRS=(commit review-work git-master)

print_logo() {
  echo -e "${CYAN}"
  echo '  ___  _  _    __  __ _   _   _____ _                 _           '
  echo ' / _ \| || |  |  \/  | | | | / ____(_)               | |          '
  echo '| | | | || |_ | \  / | |_| || (___  _ ___ _   _ _ __ | |__  _   _ ___'
  echo '| | | |__   _|| |\/| |  _  | \___ \| / __| | | |  _ \| ._ \| | | / __|'
  echo '| |_| |  | |  | |  | | | | | ____) | \__ \ |_| | |_) | | | | |_| \__ \'
  echo ' \___/   |_|  |_|  |_|_| |_||_____/|_|___/\__, | .__/|_| |_|\__,_|___/'
  echo '                                            __/ | |'
  echo '                                           |___/|_|'
  echo -e "${NC}"
}

install() {
  print_logo
  echo -e "${GREEN}Installing oh-my-sisyphus...${NC}"
  echo ""

  # Check source files exist
  if [ ! -d "$SCRIPT_DIR/agents" ] || [ ! -d "$SCRIPT_DIR/skills" ]; then
    echo -e "${RED}Error: agents/ or skills/ directory not found in $SCRIPT_DIR${NC}"
    exit 1
  fi

  # Create directories
  mkdir -p "$AGENTS_DIR" "$SKILLS_DIR"

  # Install agents
  echo -e "${CYAN}Installing agents...${NC}"
  for agent in "${AGENT_FILES[@]}"; do
    if [ -f "$SCRIPT_DIR/agents/$agent.md" ]; then
      cp "$SCRIPT_DIR/agents/$agent.md" "$AGENTS_DIR/$agent.md"
      echo -e "  ${GREEN}+${NC} $agent"
    else
      echo -e "  ${YELLOW}! $agent.md not found, skipping${NC}"
    fi
  done

  # Install skills
  echo -e "${CYAN}Installing skills...${NC}"
  for skill in "${SKILL_DIRS[@]}"; do
    if [ -d "$SCRIPT_DIR/skills/$skill" ]; then
      mkdir -p "$SKILLS_DIR/$skill"
      cp -r "$SCRIPT_DIR/skills/$skill/"* "$SKILLS_DIR/$skill/"
      echo -e "  ${GREEN}+${NC} /$skill"
    else
      echo -e "  ${YELLOW}! skills/$skill not found, skipping${NC}"
    fi
  done

  echo ""
  echo -e "${GREEN}Installation complete!${NC}"
  echo ""
  echo -e "Usage:"
  echo -e "  ${CYAN}claude --agent sisyphus${NC}    Launch Sisyphus orchestrator"
  echo -e "  ${CYAN}/commit${NC}                    Smart git commit"
  echo -e "  ${CYAN}/review-work${NC}               Post-implementation review"
  echo -e "  ${CYAN}/git-master${NC}                Advanced git operations"
  echo ""

  # Offer alias setup
  if [[ "${1:-}" == "--alias" ]] || [[ "${INSTALL_ALIAS:-}" == "1" ]]; then
    setup_alias
  else
    echo -e "Tip: Run ${CYAN}./install.sh --alias${NC} to add a shortcut alias (${CYAN}si${NC} = claude --agent sisyphus)"
  fi
}

setup_alias() {
  local shell_rc=""
  if [ -f "$HOME/.zshrc" ]; then
    shell_rc="$HOME/.zshrc"
  elif [ -f "$HOME/.bashrc" ]; then
    shell_rc="$HOME/.bashrc"
  else
    echo -e "${YELLOW}Could not detect .zshrc or .bashrc, skipping alias setup${NC}"
    return
  fi

  if grep -q 'alias si="claude --agent sisyphus"' "$shell_rc" 2>/dev/null; then
    echo -e "${YELLOW}Alias 'si' already exists in $shell_rc${NC}"
  else
    echo '' >> "$shell_rc"
    echo '# oh-my-sisyphus: launch Sisyphus agent' >> "$shell_rc"
    echo 'alias si="claude --agent sisyphus"' >> "$shell_rc"
    echo -e "${GREEN}Added alias ${CYAN}si${GREEN} to $shell_rc${NC}"
    echo -e "Run ${CYAN}source $shell_rc${NC} or open a new terminal to use it."
  fi
}

uninstall() {
  print_logo
  echo -e "${YELLOW}Uninstalling oh-my-sisyphus...${NC}"
  echo ""

  # Remove agents
  echo -e "${CYAN}Removing agents...${NC}"
  for agent in "${AGENT_FILES[@]}"; do
    if [ -f "$AGENTS_DIR/$agent.md" ]; then
      rm "$AGENTS_DIR/$agent.md"
      echo -e "  ${RED}-${NC} $agent"
    fi
  done

  # Remove skills
  echo -e "${CYAN}Removing skills...${NC}"
  for skill in "${SKILL_DIRS[@]}"; do
    if [ -d "$SKILLS_DIR/$skill" ]; then
      rm -rf "$SKILLS_DIR/$skill"
      echo -e "  ${RED}-${NC} /$skill"
    fi
  done

  # Clean up empty directories
  rmdir "$AGENTS_DIR" 2>/dev/null && echo -e "  ${RED}-${NC} ~/.claude/agents/" || true
  rmdir "$SKILLS_DIR" 2>/dev/null && echo -e "  ${RED}-${NC} ~/.claude/skills/" || true

  # Remove alias from shell rc
  for rc in "$HOME/.zshrc" "$HOME/.bashrc"; do
    if [ -f "$rc" ] && grep -q 'oh-my-sisyphus' "$rc"; then
      sed -i.bak '/oh-my-sisyphus/d' "$rc"
      sed -i.bak '/alias si="claude --agent sisyphus"/d' "$rc"
      rm -f "$rc.bak"
      echo -e "  ${RED}-${NC} Removed alias from $rc"
    fi
  done

  echo ""
  echo -e "${GREEN}Uninstall complete.${NC}"
}

# Parse arguments
case "${1:-}" in
  --uninstall | uninstall)
    uninstall
    ;;
  --alias)
    install --alias
    ;;
  --help | -h)
    echo "Usage: ./install.sh [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  (none)        Install agents and skills"
    echo "  --alias       Install + add 'si' shell alias"
    echo "  --uninstall   Remove all installed agents, skills, and aliases"
    echo "  -h, --help    Show this help"
    ;;
  *)
    install
    ;;
esac
