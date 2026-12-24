#!/bin/bash
# Dry run for install.sh: report what the installer would change, change nothing.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/common.sh"
source "$SCRIPT_DIR/homebrew.sh"
source "$SCRIPT_DIR/fonts.sh"

CHECK_PENDING=0

would() {
    print_warning "would $1"
    CHECK_PENDING=$((CHECK_PENDING + 1))
}

check_homebrew() {
    print_section "Homebrew"
    if ! command_exists brew; then
        would "install Homebrew, then every formula and cask below"
        return
    fi
    print_success "Homebrew installed"

    local installed
    installed="$(brew list --formula -1 2>/dev/null)"
    local package name
    for package in "${BREW_PACKAGES[@]}"; do
        name="$(basename "$package")"
        if grep -qxF "$name" <<< "$installed"; then
            print_success "$name"
        else
            would "install formula $package"
        fi
    done

    if [[ "$OS" == "macos" ]]; then
        installed="$(brew list --cask -1 2>/dev/null)"
        local cask
        for cask in "${BREW_CASKS[@]}"; do
            name="$(basename "$cask")"
            if grep -qxF "$name" <<< "$installed"; then
                print_success "$name (cask)"
            else
                would "install cask $cask"
            fi
        done
    fi
}

check_packages() {
    print_section "Other packages"
    if [[ "$OS" == "macos" ]]; then
        if font_installed; then print_success "$FONT_NAME Nerd Font"; else would "install the $FONT_NAME Nerd Font"; fi
        if command_exists kitty; then print_success "kitty"; else would "install kitty"; fi
    fi
    if command_exists zoxide; then print_success "zoxide"; else would "install zoxide"; fi
    if command_exists yarn && yarn global list 2>/dev/null | grep -q '"neovim@'; then
        print_success "yarn global neovim"
    else
        would "install the neovim package with yarn global add"
    fi
}

check_link() {
    local source_file="$1" link_path="$2"
    if [ "$(readlink "$link_path" 2>/dev/null)" == "$source_file" ]; then
        print_success "$link_path -> $source_file"
    elif [ -e "$link_path" ] && [ ! -L "$link_path" ]; then
        would "ask to replace $link_path (a regular file) with a link to $source_file"
    else
        would "link $link_path -> $source_file"
    fi
}

check_config() {
    print_section "Configuration files"
    check_link "$CONFIG_DIR/zsh/.zshrc" "$HOME/.zshrc"
    check_link "$CONFIG_DIR/.gitconfig" "$HOME/.gitconfig"

    if [ "$(git -C "$CONFIG_DIR" config core.hooksPath)" == "githooks" ]; then
        print_success "pre-commit hook enabled"
    else
        would "enable the pre-commit hook (core.hooksPath githooks)"
    fi

    if cmp -s "$CONFIG_DIR/starship.toml" "$HOME/starship.toml"; then
        print_success "~/starship.toml up to date"
    else
        would "copy starship.toml to ~/starship.toml"
    fi

    if [[ "$OS" == "macos" ]]; then
        local lazygit_copy="$HOME/Library/Application Support/lazygit/config.yml"
        if cmp -s "$CONFIG_DIR/lazygit/config.yml" "$lazygit_copy"; then
            print_success "lazygit config copy up to date"
        else
            would "copy lazygit/config.yml to ~/Library/Application Support/lazygit/"
        fi
    fi
}

run_checks() {
    print_section "Installer dry run (nothing is changed)"
    check_homebrew
    check_packages
    check_config
    echo ""
    if [ "$CHECK_PENDING" -eq 0 ]; then
        print_success "Nothing to do: install.sh would change nothing"
    else
        print_warning "$CHECK_PENDING change(s) pending; run ./install.sh to apply"
    fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    run_checks
fi
