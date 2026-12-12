# Editty

Editty is a small macOS app that opens text files in your terminal editor. Double-click a file in Finder, or drop it on the app, and it opens in the editor and terminal you choose.

## Requirements

- macOS
- python3, included in Apple's Command Line Tools
- [duti](https://github.com/moretension/duti) (optional), to make Editty the default app for your text files. Without it, `setup` prints the steps to do that in Finder.

## Install

```sh
git clone https://github.com/stewdotorg/editty.git
cd editty
./setup
```

This builds `~/Applications/Editty.app`. With duti, it also makes Editty the default app for these file types, and macOS may ask you to confirm some of them:

- Markdown and plain text
- JSON, YAML, TOML and XML
- CSS, JavaScript, Python and shell scripts

To choose different types, see [Change the file types](#change-the-file-types).

## Choose the editor and terminal

Editty will open in the terminal application specified by the `$EDITTY_TERMINAL` environment variable if set, otherwise it will use the MacOS `terminal`.

Inside the terminal, it will open the file with the editor specified by `$EDITTY_EDITOR` if set, else `$EDITOR` if set, else it will default to `vi`.

| Variable | What it does | Default |
|---|---|---|
| `EDITOR` | The standard shell variable `$EDITOR` that tells command-line programs such as git which text editor to open. | Not set |
| `EDITTY_EDITOR` | Specifies the editor Editty should use. | `$EDITOR` if it's set, otherwise `vi` |
| `EDITTY_TERMINAL` | Specifies the terminal application Editty should use: `terminal` (Apple's Terminal), `ghostty` ([Ghostty](https://ghostty.org)) or `rex` ([Rex](https://www.superlogical.com/rex)). | `terminal` |

For example:

```sh
export EDITOR=nvim               # Editty uses this by default
export EDITTY_TERMINAL=ghostty
```

- Put the exports in a file your login shell reads: `~/.zprofile` for zsh (the macOS default) or `~/.bash_profile` for bash. Editty doesn't see variables set only in `~/.zshrc`.
- The editor can include arguments, such as `export EDITTY_EDITOR="nvim -R"`.
- Changes apply to the next file you open.
- To see what Editty will use, run `./open-files --show`.

### If you use Rex

Rex needs Remote Control, which is off by default. Turn it on in Rex Settings > General > Client Info; without it, files won't open. It also lets other command-line programs that can reach your Rex server control the app.

## Change the file types

1. In `setup`, comment or uncomment lines in the `utis` list. Each line is a macOS type identifier, with its file extensions beside it.
2. Run `./setup` again.
3. If you turned off a type, choose another app for it in Finder: Get Info > Open with > Change All.

## Add another terminal

Editty opens each terminal through a launcher: an executable that receives the editor command as its arguments. See [`terminals/ghostty`](terminals/ghostty) for an example. A launcher must:

- run the command in a visible, focused terminal window
- start the command in the current directory, which is the file's folder
- exit with a non-zero status if it fails

To use your launcher, do one of the following:

- Set `EDITTY_TERMINAL` to its absolute path.
- Add it to `terminals/`, run `./setup` again, and set `EDITTY_TERMINAL` to its file name.

## Troubleshooting

### Files don't show the Editty icon

1. In Finder, choose View > Show View Options and turn off "Show icon preview", which replaces icons with a preview of the file.
2. If files still show a generic icon, clear the macOS icon cache. This needs an administrator password and restarts the Dock and Finder:

   ```sh
   sudo rm -rf /Library/Caches/com.apple.iconservices.store
   killall Dock Finder
   ```

## License

Copyright 2026 Brian Stewart. The code is licensed under the [GNU General Public License](LICENSE), version 3 or later.

The icon is released under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/), separately from the code:

- `editty.svg` is ["Terminal Icon 1:1 ratio"](https://openclipart.org/detail/110197/terminal-icon-11-ratio) by n2j3.
- It is based on ["tango utilities terminal"](https://openclipart.org/detail/35359/tango-utilities-terminal) by warszawianka.
