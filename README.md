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

Editty opens files in the terminal set by the `$EDITTY_TERMINAL` environment variable. If that isn't set, it uses Apple's Terminal.

Inside the terminal, it opens the file with the editor set by `$EDITTY_EDITOR`. If that isn't set, it uses `$EDITOR`, and if neither is set, `vi`.

| Variable | What it does |
|---|---|
| `$EDITOR` | The standard shell variable that tells command-line programs such as git which text editor to open. |
| `$EDITTY_EDITOR` | Specifies the editor Editty should use. |
| `$EDITTY_TERMINAL` | Specifies the terminal application Editty should use: `terminal` (Apple's Terminal), `ghostty` ([Ghostty](https://ghostty.org)), `iterm2` ([iTerm2](https://iterm2.com)), `kitty` ([kitty](https://sw.kovidgoyal.net/kitty/)) or `rex` ([Rex](https://www.superlogical.com/rex)). For any other terminal, see [Add another terminal](#add-another-terminal). |

For example:

```sh
export EDITOR=nvim               # Editty uses this by default
export EDITTY_TERMINAL=ghostty
```

- Put the exports in a file your login shell reads: `~/.zprofile` for zsh (the macOS default) or `~/.bash_profile` for bash. Editty doesn't see variables set only in `~/.zshrc`.
- The editor can include arguments, such as `export EDITTY_EDITOR="nvim -R"`.
- Changes apply to the next file you open.
- If you've just installed the terminal, open it once yourself first. macOS asks you to confirm opening a downloaded app.
- To check your settings, run `./editty --show` from the cloned folder:

  ```console
  $ ./editty --show
  Editor: nvim
  Terminal: ghostty
  ```

### If you use iTerm2

- iTerm2 asks "OK to run" for each file. To stop this, select "Suppress this message permanently" and click OK. iTerm2 then stops asking about any script you open with it, not only Editty's.
- Files open in a new tab of the current window. To get windows instead, go to iTerm2 Settings > Advanced and set "How should new instances be opened when triggered by scripts or external applications?" to `0`.
- Your default profile must start a normal shell, not a custom command.

### If you use Rex

The first time you open a file, macOS asks whether Editty can control Rex. Click Allow. If you declined, turn on Rex under Editty in System Settings > Privacy & Security > Automation. macOS may ask again after you rerun `./setup`.

## Change the file types

Editty only becomes the default for the types listed in `setup`. To change them:

1. In `setup`, comment or uncomment lines in the `utis` list. Each line is a macOS type identifier, with its file extensions beside it.
2. Run `./setup` again.
3. If you turned off a type, choose another app for it in Finder: Get Info > Open with > Change All.

## Add another terminal

To use a terminal Editty doesn't include, write a short script that opens it, called a launcher. Editty runs the launcher with the editor command as its arguments. A launcher must:

- run the command in a visible, focused terminal window
- start the command in the current directory, which is the file's folder
- exit with a non-zero status if it fails

To set one up:

1. Save the launcher anywhere you like. This example, for [Alacritty](https://alacritty.org), is saved as `~/editty-alacritty`:

   ```sh
   #!/bin/sh
   # Run the command given as arguments in a new Alacritty window.
   open -na Alacritty --args --working-directory "$PWD" \
     -e "${SHELL:-/bin/zsh}" -lc 'exec "$@"' sh "$@"
   ```

   For another terminal, change the app name and replace `--working-directory` and `-e` with its own options for the starting folder and the command to run. Keep the rest of the last line: it runs the editor from your login shell, so that your `PATH` applies. It works in zsh and bash; for fish, start from [`terminals/ghostty`](terminals/ghostty) instead.

2. Make it executable:

   ```sh
   chmod +x ~/editty-alacritty
   ```

3. Set `EDITTY_TERMINAL` to its absolute path, in the same file as [your other exports](#choose-the-editor-and-terminal):

   ```sh
   export EDITTY_TERMINAL="$HOME/editty-alacritty"
   ```

4. From the cloned folder, check that Editty finds it:

   ```console
   $ ./editty --show
   Editor: nvim
   Terminal: /Users/you/editty-alacritty
   ```

5. Open a file to check that the launcher works. Double-click one in Finder, or run `./editty README.md`.

You can also add the launcher to `terminals/`, run `./setup` again, and set `EDITTY_TERMINAL` to its file name.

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
