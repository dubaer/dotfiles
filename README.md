# Dotfiles

Managed with GNU Stow from `/home/ramsan/.dotfiles`.

Run Stow from this directory. `.stowrc` sets the target to `/home/ramsan`
and disables directory folding, so shared directories like `.config` stay as
real directories while the managed files inside them are symlinked.

Check what Stow would do:

```sh
make dry-run
```

Install symlinks:

```sh
make install
```

Refresh existing symlinks:

```sh
make restow
```

Remove symlinks:

```sh
make uninstall
```

Current packages:

- `shell`: `.zshrc`, `.bashrc`
- `git`: `.gitconfig`
- `home`: `.hidden` for GUI home-folder cleanup
- `icons`: user-local icons and launcher overrides, including the Kitty app icon
- `vim`: `.vimrc`
- `xresources`: `.Xresources`
- `nvim`: Neovim config under `.config/nvim`
- `kitty`: active Kitty config under `.config/kitty`

Equivalent direct Stow command:

```sh
stow --target=/home/ramsan --no-folding git home icons kitty nvim shell vim xresources
```
