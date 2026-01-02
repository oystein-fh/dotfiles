# dotfiles

Personal configuration files for Vim, IDEs, shell, and other development tools.

## Installation

```bash
git clone <this-repo> ~/repo/dotfiles
cd ~/repo/dotfiles
./setup.sh
```

The setup script will:
- Symlink all dotfiles (`.vimrc`, `.bashrc`, etc.) to your home directory
- Symlink `cursor-settings.json` to `~/.config/Cursor/User/settings.json`
- Back up existing files to `~/old_dotfiles.tar`
- Install vim-plug and configured Vim plugins

## Structure

- `setup.sh` — Installation script
- `.*` — Configuration files (dotfiles)
- `cursor-settings.json` — Cursor IDE settings (Vim keybindings + Cursor-specific config)
- `vscode-settings.json` — VS Code settings (derived from .ideavimrc)
- `agents.md` — Guidelines for AI agents working with this repo

## Notes

- Changes are reversible; original files are backed up before symlinking
- Safe to run `setup.sh` multiple times
- See `agents.md` for contribution guidelines
