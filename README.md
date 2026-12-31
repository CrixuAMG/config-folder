# config-folder

<a href="https://dotfyle.com/CrixuAMG/config-folder-nvim"><img src="https://dotfyle.com/CrixuAMG/config-folder-nvim/badges/plugins?style=flat" /></a>
<a href="https://dotfyle.com/CrixuAMG/config-folder-nvim"><img src="https://dotfyle.com/CrixuAMG/config-folder-nvim/badges/leaderkey?style=flat" /></a>
<a href="https://dotfyle.com/CrixuAMG/config-folder-nvim"><img src="https://dotfyle.com/CrixuAMG/config-folder-nvim/badges/plugin-manager?style=flat" /></a>


## Install Instructions

 > Install requires Neovim 0.9+. Always review the code before installing a configuration.

### Quick install (curl)

Clone the repository into `~/.config` and run the installer in one go:

```sh
curl -fsSL https://raw.githubusercontent.com/CrixuAMG/config-folder/main/install.sh | bash
```

Arguments are passed on to the installer, e.g. a dry run that only clones and reports what would change:

```sh
curl -fsSL https://raw.githubusercontent.com/CrixuAMG/config-folder/main/install.sh | bash -s -- --check
```

- If `~/.config` is already a clone, it is updated with `git pull --ff-only`.
- If `~/.config` exists but is not a git repository, the repo is checked out into it; git stops rather than overwrite files that clash.
- Set `DOTFILES_DIR`, `DOTFILES_REPO` or `DOTFILES_BRANCH` to use another location, fork or branch, e.g. `curl -fsSL https://raw.githubusercontent.com/CrixuAMG/config-folder/main/install.sh | DOTFILES_DIR=~/dotfiles bash`.
- Prompts (such as replacing an existing `~/.zshrc`) are read from your terminal, so they work through the pipe.

### Manual install

Clone the repository and run the installer:

```sh
git clone git@github.com:CrixuAMG/config-folder ~/.config
~/.config/install.sh
```

After pulling the latest version of this repository, run `~/.config/install.sh` to update your configurations.

Run `~/.config/install.sh --check` first to see what it would change without changing anything, and `~/.config/bin/dotfiles-doctor` to check that the tools, scripts, cairn prompts and links this config relies on are in place.

Open Neovim with this config:

```sh
NVIM_APPNAME=CrixuAMG/config-folder/nvim nvim
```

## Managed dotfiles

These files are kept in this repository and installed as symlinks by `install.sh`:

| File in `$HOME` | Source in this repo | Notes |
| --- | --- | --- |
| `~/.zshrc` | `zsh/.zshrc` | Shell startup, ends with `exec nu -l` |
| `~/.gitconfig` | `.gitconfig` | Global git config (paths use `~` so they stay portable) |
| — | `git/ignore` | Global gitignore; git >= 2.32 reads `~/.config/git/ignore` by default, so no symlink is needed |

Edit them here, never in `$HOME`: the symlinks pick up your changes immediately. If a real file already exists in `$HOME`, `install.sh` prints a diff and asks before replacing it, and keeps a timestamped backup (`~/.zshrc.bak-<date>`).

Inside this repository, paths are relative to the repo or use `$HOME`/`~` instead of absolute paths, so the configuration keeps working on other machines.

## Checks and AI helpers

- `githooks/pre-commit` runs `nvim/tests/run.sh` when anything under `nvim/` is staged, and syntax-checks staged shell scripts. `install.sh` enables it with `git config core.hooksPath githooks`.
- `bin/cairn-commit` writes commit messages and `bin/cairn-pr` drafts PR descriptions with cairn, using the prompts in `cairn/prompts/`. In lazygit: `<c-g>` commits with a generated message (files) or rewords a commit (commits), `<c-x>` explains a commit (commits) or drafts a PR description to the clipboard (branches).

## Plugins

### color

+ [folke/twilight.nvim](https://dotfyle.com/plugins/folke/twilight.nvim)
### colorscheme

+ [catppuccin/nvim](https://dotfyle.com/plugins/catppuccin/nvim)
### colorscheme-switchers

+ [vague2k/huez.nvim](https://dotfyle.com/plugins/vague2k/huez.nvim)
### comment

+ [folke/todo-comments.nvim](https://dotfyle.com/plugins/folke/todo-comments.nvim)
### completion

+ [hrsh7th/nvim-cmp](https://dotfyle.com/plugins/hrsh7th/nvim-cmp)
### debugging

+ [rcarriga/nvim-dap-ui](https://dotfyle.com/plugins/rcarriga/nvim-dap-ui)
+ [mfussenegger/nvim-dap](https://dotfyle.com/plugins/mfussenegger/nvim-dap)
### editing-support

+ [folke/zen-mode.nvim](https://dotfyle.com/plugins/folke/zen-mode.nvim)
+ [windwp/nvim-autopairs](https://dotfyle.com/plugins/windwp/nvim-autopairs)
### file-explorer

+ [nvim-neo-tree/neo-tree.nvim](https://dotfyle.com/plugins/nvim-neo-tree/neo-tree.nvim)
### fuzzy-finder

+ [nvim-telescope/telescope.nvim](https://dotfyle.com/plugins/nvim-telescope/telescope.nvim)
### git

+ [f-person/git-blame.nvim](https://dotfyle.com/plugins/f-person/git-blame.nvim)
+ [kdheepak/lazygit.nvim](https://dotfyle.com/plugins/kdheepak/lazygit.nvim)
+ [isak102/telescope-git-file-history.nvim](https://dotfyle.com/plugins/isak102/telescope-git-file-history.nvim)
+ [lewis6991/gitsigns.nvim](https://dotfyle.com/plugins/lewis6991/gitsigns.nvim)
### keybinding

+ [folke/which-key.nvim](https://dotfyle.com/plugins/folke/which-key.nvim)
### lsp

+ [neovim/nvim-lspconfig](https://dotfyle.com/plugins/neovim/nvim-lspconfig)
+ [nvimtools/none-ls.nvim](https://dotfyle.com/plugins/nvimtools/none-ls.nvim)
+ [VonHeikemen/lsp-zero.nvim](https://dotfyle.com/plugins/VonHeikemen/lsp-zero.nvim)
### markdown-and-latex

+ [ellisonleao/glow.nvim](https://dotfyle.com/plugins/ellisonleao/glow.nvim)
### marks

+ [abeldekat/harpoonline](https://dotfyle.com/plugins/abeldekat/harpoonline)
+ [ThePrimeagen/harpoon](https://dotfyle.com/plugins/ThePrimeagen/harpoon)
### media

+ [3rd/image.nvim](https://dotfyle.com/plugins/3rd/image.nvim)
### note-taking

+ [epwalsh/obsidian.nvim](https://dotfyle.com/plugins/epwalsh/obsidian.nvim)
+ [nvim-neorg/neorg](https://dotfyle.com/plugins/nvim-neorg/neorg)
### nvim-dev

+ [nvim-lua/plenary.nvim](https://dotfyle.com/plugins/nvim-lua/plenary.nvim)
+ [MunifTanjim/nui.nvim](https://dotfyle.com/plugins/MunifTanjim/nui.nvim)
### plugin-manager

+ [folke/lazy.nvim](https://dotfyle.com/plugins/folke/lazy.nvim)
### snippet

+ [L3MON4D3/LuaSnip](https://dotfyle.com/plugins/L3MON4D3/LuaSnip)
+ [rafamadriz/friendly-snippets](https://dotfyle.com/plugins/rafamadriz/friendly-snippets)
### startup

+ [nvimdev/dashboard-nvim](https://dotfyle.com/plugins/nvimdev/dashboard-nvim)
### statusline

+ [nvim-lualine/lualine.nvim](https://dotfyle.com/plugins/nvim-lualine/lualine.nvim)
### syntax

+ [nvim-treesitter/nvim-treesitter](https://dotfyle.com/plugins/nvim-treesitter/nvim-treesitter)
### test

+ [nvim-neotest/neotest](https://dotfyle.com/plugins/nvim-neotest/neotest)
### utility

+ [folke/noice.nvim](https://dotfyle.com/plugins/folke/noice.nvim)
+ [rcarriga/nvim-notify](https://dotfyle.com/plugins/rcarriga/nvim-notify)
## Language Servers

+ html


 This readme was generated by [Dotfyle](https://dotfyle.com)
