set shell := ["bash", "-uc"]
set default-list

# Packages managed by Stow, see README.org
stow-targets := "btop emacs fuzzel ghostty git hypr"

# Build symlinks with Stow.
stow:
    stow {{ stow-targets }}

# Simulate linking.
stow-dry:
    stow -nv {{ stow-targets }}

# Reapply symlinks after adding/removing packages.
stow-restow:
    stow --restow {{ stow-targets }}

# Delete symlinks built by Stow.
stow-unstow:
    stow -D {{ stow-targets }}
