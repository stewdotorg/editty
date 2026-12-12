# Editty

Editty is a small macOS app that opens text files in your terminal editor. Double-click a file in Finder, or drop it on the app, and the file opens in your editor (nvim, for example) in the terminal you choose.

## Requirements

- macOS.
- python3. The installer uses it, and Apple's Command Line Tools include it.
- [duti](https://github.com/moretension/duti), optional. With it, the installer sets Editty as the default app for the file types it claims. Without it, the installer prints the steps to do that by hand in Finder.

## Install

```sh
git clone https://github.com/stewdotorg/editty.git
cd editty
./setup
```

`setup` builds `~/Applications/Editty.app`. With duti, macOS may ask you to confirm making Editty the default for some file types.

To change which file types Editty claims, edit the `utis` list in `setup` and run it again. Removing or commenting out a line does not give back a default that was already set. For that type, choose another app in Finder (Get Info, Open with, Change All).

## Choose the editor and terminal

Three environment variables control what opens:

- `EDITOR` is the editor to run. It falls back to `vi`.
- `EDITTY_EDITOR` is the editor to run instead of `EDITOR`. Set it only if you want Editty to use a different editor from git and other tools. Like `EDITOR`, it can include arguments.
- `EDITTY_TERMINAL` is the terminal to run it in: `terminal` (Apple's Terminal, the default), `ghostty` or `rex`.

Editty reads them from your login shell, so export them from a file the login shell reads: `~/.zprofile` for zsh, the macOS default, or `~/.bash_profile` for bash. A variable set only in `~/.zshrc` is not seen. For example:

```sh
export EDITOR=nvim
export EDITTY_TERMINAL=ghostty
```

A change applies to the next file you open. You don't need to run `setup` again. To see what Editty would use, run `./open-files --show` from the clone.

### Rex

Rex needs Remote Control turned on. The setting is in Rex Settings > General > Client Info, and it is off by default. Editty needs it because it tells the Rex app to switch focus to the new session.

Turning it on lets command-line programs that can reach your Rex server control the app. With it off, opening a file fails with a message from Rex that names the setting.

## Add another terminal

A terminal is a launcher: an executable in `terminals/`, named for the value of `EDITTY_TERMINAL`. `open-files` runs it with the editor command as its arguments, so `nvim /path/to/file` arrives as `$1`, `$2` and so on. The launcher must:

- run that command in a visible, focused terminal window;
- start the command in the current directory, which is the file's folder, because `open-files` changes into it first;
- exit with a non-zero status if it fails. `open-files` stops at the first failure.

This sketch is modelled on `terminals/ghostty`. `MyTerm` and its flags are placeholders for your terminal's own:

```sh
#!/bin/sh
# Run the command given as arguments in a new MyTerm window.

command=
for arg; do
	command="$command '$(printf %s "$arg" | sed "s/'/'\\\\''/g")'"
done

open -na MyTerm --args --working-directory="$PWD" -e "${SHELL:-/bin/zsh}" -lc "exec$command"
```

To use a launcher without copying it into `terminals/`, set `EDITTY_TERMINAL` to its absolute path. If you add one to `terminals/`, run `./setup` again, because `setup` copies the launchers into the app.

## Troubleshooting

If files keep a generic icon after you install, macOS may be showing a cached icon. Clearing the cache needs an administrator password and restarts the Dock and Finder:

```sh
sudo rm -rf /Library/Caches/com.apple.iconservices.store
rm -rf "$(getconf DARWIN_USER_CACHE_DIR)com.apple.iconservices"
killall Dock Finder
```

Also check Finder's "Show icon preview" view option. When it is on, Finder shows a preview of a file's contents in place of its icon.

## License

The code is licensed under the GNU General Public License, version 3 or (at your option) any later version. See [LICENSE](LICENSE). Copyright 2026 Brian Stewart.

The icon has its own credits, separate from the code's license. `editty.svg` is "Terminal Icon 1:1 ratio" by n2j3, on [Openclipart](https://openclipart.org/detail/110197/terminal-icon-11-ratio), 2011-01-27. It is based on "tango utilities terminal" by warszawianka, also on [Openclipart](https://openclipart.org/detail/35359/tango-utilities-terminal). The SVG's metadata says [public domain](http://creativecommons.org/licenses/publicdomain/), and [Openclipart releases uploads under CC0](https://openclipart.org/share) ([CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/)). Credit is a courtesy, not a requirement. `editty.icns` is rendered from `editty.svg`.
