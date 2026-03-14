#!/bin/bash
# Claude Code Pro Config — Installer
# Usage: bash install.sh [profile]
# Profiles: full-stack-dev | data-scientist | devops-engineer | indie-hacker | team-lead

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
BACKUP_DIR="${CLAUDE_DIR}/backups/$(date +%Y%m%d_%H%M%S)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_header() {
    echo ""
    echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║   Claude Code Pro Config — Installer     ║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
    echo ""
}

print_step() {
    echo -e "${GREEN}▶ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠  $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
    exit 1
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# ────────────────────────────────────────
# Select profile
# ────────────────────────────────────────
select_profile() {
    local profile="${1:-}"

    if [[ -n "$profile" ]]; then
        echo "$profile"
        return
    fi

    echo ""
    echo "Available profile:"
    echo "  1) full-stack-dev    — React/Next.js + Node/Python backend"
    echo ""
    echo "  Get more profiles (Data Scientist, DevOps, Indie Hacker, Team Lead)"
    echo "  with the Pro version: YOUR_GUMROAD_LINK"
    echo ""
    read -rp "Enter number (1): " choice

    case "$choice" in
        1|"") echo "full-stack-dev" ;;
        *) print_error "Invalid choice: $choice. Only full-stack-dev is available in the free version." ;;
    esac
}

# ────────────────────────────────────────
# Backup existing config
# ────────────────────────────────────────
backup_existing() {
    local has_existing=false

    for f in CLAUDE.md rules hooks skills; do
        if [[ -e "${CLAUDE_DIR}/${f}" ]]; then
            has_existing=true
            break
        fi
    done

    if [[ "$has_existing" == "true" ]]; then
        print_step "Backing up existing configuration..."
        mkdir -p "$BACKUP_DIR"

        for f in CLAUDE.md rules hooks skills; do
            if [[ -e "${CLAUDE_DIR}/${f}" ]]; then
                cp -r "${CLAUDE_DIR}/${f}" "${BACKUP_DIR}/" 2>/dev/null || true
            fi
        done

        print_success "Backup saved to: $BACKUP_DIR"
    fi
}

# ────────────────────────────────────────
# Install CLAUDE.md
# ────────────────────────────────────────
install_claude_md() {
    local profile="$1"
    local src="${SCRIPT_DIR}/templates/claude-md/${profile}.md"
    local dst="${CLAUDE_DIR}/CLAUDE.md"

    if [[ ! -f "$src" ]]; then
        print_error "Profile template not found: $src"
    fi

    print_step "Installing CLAUDE.md (${profile} profile)..."
    mkdir -p "$CLAUDE_DIR"
    cp "$src" "$dst"
    print_success "CLAUDE.md installed"
}

# ────────────────────────────────────────
# Install rules
# ────────────────────────────────────────
install_rules() {
    print_step "Installing rules..."
    mkdir -p "${CLAUDE_DIR}/rules"

    local count=0
    for f in "${SCRIPT_DIR}/templates/rules/"*.md; do
        [[ -f "$f" ]] || continue
        filename=$(basename "$f")
        # Don't overwrite existing custom rules
        if [[ ! -f "${CLAUDE_DIR}/rules/${filename}" ]]; then
            cp "$f" "${CLAUDE_DIR}/rules/${filename}"
            count=$(( count + 1 ))
        else
            print_warning "Skipped (already exists): rules/${filename}"
        fi
    done

    print_success "Installed ${count} rule files"
}

# ────────────────────────────────────────
# Post-install instructions
# ────────────────────────────────────────
post_install() {
    local profile="$1"
    echo ""
    echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║         Installation Complete!           ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Personalize your CLAUDE.md:"
    echo "     nano ~/.claude/CLAUDE.md"
    echo ""
    echo "  2. Start Claude Code in your project:"
    echo "     claude"
    echo ""
    echo "  3. Read the docs:"
    echo "     ${SCRIPT_DIR}/guides/quick-start.md"
    echo ""
    echo "  4. Upgrade to Pro for 7 skill templates, automation hooks, and more:"
    echo "     YOUR_GUMROAD_LINK"
    echo ""
    if [[ -d "$BACKUP_DIR" ]]; then
        echo "  5. Your previous config is backed up at:"
        echo "     ${BACKUP_DIR}"
        echo ""
    fi
}

# ────────────────────────────────────────
# Main
# ────────────────────────────────────────
main() {
    print_header

    PROFILE=$(select_profile "${1:-}")
    echo ""
    echo "Profile selected: ${PROFILE}"
    echo ""

    backup_existing
    install_claude_md "$PROFILE"
    install_rules
    post_install "$PROFILE"
}

main "$@"
