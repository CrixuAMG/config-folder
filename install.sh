#!/bin/bash
set -e  # Exit on error

# Bootstrap: when run through `curl ... | bash` there is no repository on
# disk yet. Clone (or update) it, then run the install.sh from the clone.
# Override the defaults with DOTFILES_REPO, DOTFILES_DIR or DOTFILES_BRANCH.
bootstrap() {
    local repo="${DOTFILES_REPO:-https://github.com/CrixuAMG/config-folder.git}"
    local dir="${DOTFILES_DIR:-$HOME/.config}"
    local branch="${DOTFILES_BRANCH:-main}"

    if ! command -v git >/dev/null 2>&1; then
        if [[ "$(uname -s)" == "Darwin" ]]; then
            echo "git is not installed. Starting the Xcode Command Line Tools installer;"
            echo "run this command again once that has finished."
            xcode-select --install || true
        else
            echo "git is not installed. Install it first (e.g. sudo apt install git)."
        fi
        exit 1
    fi

    if [[ -d "$dir/.git" ]]; then
        echo "==> Updating existing repository in $dir"
        git -C "$dir" pull --ff-only
    elif [[ ! -e "$dir" ]] || [[ -z "$(ls -A "$dir" 2>/dev/null)" ]]; then
        echo "==> Cloning $repo into $dir"
        git clone --branch "$branch" "$repo" "$dir"
    else
        # $dir exists with files but is no git repo (common for ~/.config).
        # Check out into it; git refuses to overwrite files that would clash.
        echo "==> $dir already exists, checking out $repo into it"
        git -C "$dir" init -q
        git -C "$dir" remote add origin "$repo" 2>/dev/null \
            || git -C "$dir" remote set-url origin "$repo"
        git -C "$dir" fetch -q origin "$branch"
        git -C "$dir" checkout -t "origin/$branch"
    fi

    # Read prompts from the terminal, not from the curl pipe
    if { : </dev/tty; } 2>/dev/null; then
        exec bash "$dir/install.sh" "$@" </dev/tty
    else
        exec bash "$dir/install.sh" "$@"
    fi
}

if [[ -z "${BASH_SOURCE[0]:-}" ]] || [[ ! -f "$(dirname "${BASH_SOURCE[0]}")/_installer/common.sh" ]]; then
    bootstrap "$@"
fi

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALLER_DIR="$SCRIPT_DIR/_installer"

# Source common utilities
source "$INSTALLER_DIR/common.sh"

# ./install.sh --check: report what would change, change nothing
if [[ "${1:-}" == "--check" ]]; then
    source "$INSTALLER_DIR/check.sh"
    run_checks
    exit 0
fi

# Print banner
print_section "Development Environment Installer"
print_info "This script will install and configure your development environment"
print_info "Detected OS: $(detect_os)"
echo ""

# Detect OS
OS=$(detect_os)

if [[ "$OS" == "unknown" ]]; then
    print_error "Unsupported operating system"
    exit 1
fi

# Install fonts
echo ""
if [[ "$OS" == "macos" ]]; then
    source "$INSTALLER_DIR/fonts.sh"
    install_fonts
else
    print_info "Skipping font installation on Linux"
fi

# Install Homebrew
echo ""
source "$INSTALLER_DIR/homebrew.sh"
install_homebrew
install_brew_packages
install_brew_casks
cleanup_brew
restart_window_manager_services

# Install additional packages
echo ""
source "$INSTALLER_DIR/packages.sh"
install_yarn_packages
echo ""
install_zoxide
echo ""
if [[ "$OS" == "macos" ]]; then
    install_kitty
else
    print_info "Skipping Kitty installation on Linux"
fi

# Platform-specific setup
echo ""
if [[ "$OS" == "macos" ]]; then
    source "$INSTALLER_DIR/macos.sh"
    setup_macos_specific
fi

# Setup configuration files
echo ""
source "$INSTALLER_DIR/config.sh"
setup_config_files

# Final message
print_section "Installation Complete!"
echo ""
print_info "Next steps:"
print_info "1. Restart your terminal or run: exec \$SHELL"
print_info "2. If using kitty for the first time, restart it to apply the configuration"
print_info "3. Run 'nu' to start Nushell"
echo ""
