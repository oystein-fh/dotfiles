#!/usr/bin/env bash

set -eu

# Collect top-level dotfiles (excluding .git) from $source_dir
collect_dotfiles() {
  local source_dir=$1
  local -a files=()
  local f

  shopt -s dotglob nullglob
  for f in "$source_dir"/.*; do
    [[ -f $f ]] || continue        # Only regular files
    [[ ${f##*/} == ".git" ]] && continue
    files+=("${f##*/}")            # Strip directory path
  done
  shopt -u dotglob

  printf '%s\n' "${files[@]}"
}

source_dir="$(pwd)"
mapfile -t dotfiles < <(collect_dotfiles "$source_dir")

backup="$HOME/old_dotfiles.tar"

echo "Source directory: $source_dir"
echo "Backup file: $backup"

# Initialize the archive if it doesn't exist
if [ ! -e "$backup" ]; then
  echo "Creating new archive: $backup"
  tar -cf "$backup" --files-from /dev/null
else
  echo "Backup file $backup already exists. Appending to it if needed."
fi

for file in "${dotfiles[@]}"; do
  source_file="$source_dir/$file"
  target_file="$HOME/$file"

  echo "Processing file: $file"
  if [ -e "$target_file" ] && [ ! -L "$target_file" ]; then
      echo "Regular file $file existed, backing up"
      tar -rf "$backup" "$target_file"
  fi

  echo "Creating symlink from $source_file to $target_file."
  ln -sf "$source_file" "$target_file"
  echo "Symlink created."
done

echo "All files processed."

# Handle special config files (non-dotfiles)
echo ""
echo "Processing special config files..."

# Shared settings.json for both Cursor and VS Code
settings_source="$source_dir/settings.json"

if [ -f "$settings_source" ]; then
  # Cursor settings
  cursor_settings_target="$HOME/.config/Cursor/User/settings.json"
  cursor_settings_dir="$HOME/.config/Cursor/User"
  
  echo "Processing Cursor settings..."
  if [ -e "$cursor_settings_target" ] && [ ! -L "$cursor_settings_target" ]; then
    echo "Regular file Cursor settings.json existed, backing up"
    tar -rf "$backup" "$cursor_settings_target"
  fi
  
  # Create directory if it doesn't exist
  mkdir -p "$cursor_settings_dir"
  
  echo "Creating symlink from $settings_source to $cursor_settings_target"
  ln -sf "$settings_source" "$cursor_settings_target"
  echo "Cursor settings symlink created."
  
  # VS Code settings
  vscode_settings_target="$HOME/.config/Code/User/settings.json"
  vscode_settings_dir="$HOME/.config/Code/User"
  
  echo "Processing VS Code settings..."
  if [ -e "$vscode_settings_target" ] && [ ! -L "$vscode_settings_target" ]; then
    echo "Regular file VS Code settings.json existed, backing up"
    tar -rf "$backup" "$vscode_settings_target"
  fi
  
  # Create directory if it doesn't exist
  mkdir -p "$vscode_settings_dir"
  
  echo "Creating symlink from $settings_source to $vscode_settings_target"
  ln -sf "$settings_source" "$vscode_settings_target"
  echo "VS Code settings symlink created."
else
  echo "settings.json not found, skipping..."
fi

# Install vim-plug if not already installed
plug_vim_path="$HOME/.vim/autoload/plug.vim"
if [ ! -f "$plug_vim_path" ]; then
  echo "Installing vim-plug..."
  curl -fLo "$plug_vim_path" --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  echo "vim-plug installed successfully."
else
  echo "vim-plug is already installed."
fi

# Install vim plugins
echo "Installing vim plugins..."
vim +PlugInstall +qall
echo "Vim plugins installed."

echo "Done."

