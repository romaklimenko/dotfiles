# dotfiles

Dotfiles for macOS and Ubuntu by Roman Klimenko ([@romaklimenko](https://github.com/romaklimenko)).

## Features

<!-- sync:features:start -->
- **Zsh with oh-my-zsh:** One shell setup for macOS and Ubuntu:
  - `DEV_HOME` (`~/Work`, one folder per workspace) and `DOTFILES_HOME` instead of overriding `HOME`
  - The standard oh-my-zsh aliases for git, ls and archives, plus Databricks shortcuts
  - How long the last command took, on the right of the prompt
  - Homebrew, cargo and `~/.local/bin` first on `PATH`, in login shells too
  - The `tailscale` command from the Tailscale Mac app, and `docker` and `kubectl` from Docker Desktop, when the apps are installed
  - Tokens kept in the macOS Keychain and exported at shell start, never written to a file

- **tmux Configuration:** Made for running several coding agents side by side:
  - Ctrl+B prefix, one session per workspace opened with `ws`, one window per agent
  - On a Danish keyboard, `æ` works as a one-key prefix: `æ`, `n` goes to the next window, and `æ` twice types the letter
  - The letter keys work in the Russian layout too: Ctrl+B, `с` opens a new window like Ctrl+B, `c`, and `ж` is the one-key prefix there
  - tmux windows and panes named after the agent's session, or after the folder at a shell prompt
  - Ctrl+B, `w` lists every workspace and agent, and Ctrl+B, Tab finds one when you type part of its name
  - Alt+Shift+Left and Alt+Shift+Right go to the previous and next window, with no prefix
  - tmux takes only five keys from the programs in the panes: Ctrl+B, `æ`, `ж` and those two. The other Alt keys keep working in the shell, Neovim and the agents
  - A highlighted PREFIX in the status bar while tmux waits for the next key
  - Copied text goes to the system clipboard

- **Ghostty Configuration:** A small config for the Ghostty terminal app:
  - Left Option works as Alt, for Alt keys in the shell and the agents, and for Ctrl+B, then Alt+arrows in tmux
  - Alt+Left and Alt+Right still jump by word in the shell
  - Right Option still types Danish symbols such as `{`, `[` and `@`
  - Selected text is copied to the system clipboard when you release the mouse button
  - Links are clickable with Cmd+click, also inside tmux

- **Hunk Configuration:** Terminal diff viewer linked to `~/.config/hunk/config.toml` with the `vitesse-black` theme

- **Yazi Configuration:** A file manager in the terminal, with previews:
  - `yy` opens it, and when you quit, the shell moves to the folder you were in
  - Enter goes into a folder, or opens a file in Neovim
  - Image, PDF and video previews in Ghostty, also inside tmux
  - Dotfiles are shown, as in VS Code's Explorer

- **Neovim Configuration:** Native Vim editing, Telescope file and buffer search, Git previews and commits, Markdown drawn in place, and a floating Yazi file manager. Normal mode commands work in the Russian keyboard layout too. Press `Space f c` for the [Neovim cheat sheet](https://github.com/romaklimenko/nvim#neovim-cheat-sheet).
  - Integrated as git submodule
  - Shared across macOS and Linux

- **Claude Code and Codex Configuration:** One maintained instruction source for both agents
  - Shared `AGENTS.md`, with a one-line Claude include
  - Settings sync preserves unrelated local settings, hooks and Codex notifications

- **Automated Installation:** One-line setup for new machines via [dotfiles.klimenko.dk](https://dotfiles.klimenko.dk)
  - A Brewfile with the command-line tools for the Mac
  - Landing page with light and dark themes, matching the design of [klimenko.dk](https://klimenko.dk)
<!-- sync:features:end -->

## Quick Start

<!-- sync:quick-start:start -->
### macOS and Ubuntu

```bash
curl -fsSL dotfiles.klimenko.dk/install.sh | bash
```

The installer clones the repository to `~/Work/dotfiles`. On a new Mac, install the tools afterwards with `brew bundle --file ~/Work/dotfiles/Brewfile`.

**Security Note:** Always review scripts before running them. View the source at [github.com/romaklimenko/dotfiles](https://github.com/romaklimenko/dotfiles).
<!-- sync:quick-start:end -->

## Manual Installation

1. Clone the repository with the Neovim submodule:
```bash
git clone --recurse-submodules https://github.com/romaklimenko/dotfiles.git ~/Work/dotfiles
cd ~/Work/dotfiles
```

2. Install the tools. On macOS, with [Homebrew](https://brew.sh):
```bash
brew bundle --file Brewfile
```
If you install something with `brew install` later, add it to the Brewfile too. `brew bundle cleanup --file Brewfile` lists what's installed but missing from the Brewfile. Without `--force` it only prints the list.

On Ubuntu:
```bash
sudo apt update && sudo apt install zsh tmux neovim ripgrep fd-find git nodejs
chsh -s "$(command -v zsh)"
```
Ubuntu's own repositories don't have Yazi. To install it, add Yazi's APT repository, as described in [Yazi's installation guide](https://yazi-rs.github.io/docs/installation).

3. Install oh-my-zsh, if it isn't there yet:
```bash
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

4. Link the configuration files. `ln -s` refuses to replace a file, so move existing ones out of the way first:
```bash
ln -s ~/Work/dotfiles/shell/.zshrc ~/.zshrc
ln -s ~/Work/dotfiles/shell/.zprofile ~/.zprofile
ln -s ~/Work/dotfiles/shell/.bashrc ~/.bashrc
ln -s ~/Work/dotfiles/shell/.profile ~/.profile
ln -s ~/Work/dotfiles/tmux/tmux.conf ~/.tmux.conf
mkdir -p ~/.config && ln -s ~/Work/dotfiles/nvim ~/.config/nvim
ln -s ~/Work/dotfiles/yazi ~/.config/yazi
```

5. Install shared agent configuration and the global git ignore (Node.js 20+):
```bash
node ~/Work/dotfiles/scripts/sync-agent-config.mjs --repo ~/Work/dotfiles --home "$HOME"
mkdir -p ~/.config/git
touch ~/.config/git/ignore
while IFS= read -r pattern || [ -n "$pattern" ]; do
    grep -Fxq -- "$pattern" ~/.config/git/ignore || printf '\n%s\n' "$pattern" >> ~/.config/git/ignore
done < ~/Work/dotfiles/git/ignore
```

6. Open a new terminal, or run `exec zsh`.

`bash install/install.sh --local` does steps 3 to 5 in one go, and backs up the files it replaces.

To keep your workspaces somewhere other than `~/Work`, set `DEV_HOME` in `~/.zshenv` before you run the installer. The repository then goes to `$DEV_HOME/dotfiles`.

## Repository Structure

```
dotfiles/
├── .github/          # GitHub Actions workflows
│   └── workflows/
│       └── pages.yml # GitHub Pages deployment
├── .gitattributes    # Hides Docker Desktop's edits to the shell files from git
├── AGENTS.md         # Repository development instructions
├── CLAUDE.md         # One-line @AGENTS.md include
├── Brewfile          # Command-line tools for the Mac (brew bundle)
├── agents/
│   └── AGENTS.md     # Global instructions installed for Claude and Codex
├── claude/           # Claude settings
│   ├── CLAUDE.md     # One-line @AGENTS.md include
│   └── settings.json # Global settings
├── ghostty/
│   └── config        # Ghostty config, linked to ~/.config/ghostty/config
├── git/
│   └── ignore        # Global git ignore, installed to ~/.config/git/ignore
├── hunk/
│   └── config.toml   # Hunk config, linked to ~/.config/hunk/config.toml
├── install/          # Installation script and GitHub Pages
│   ├── install.sh    # macOS and Ubuntu installer
│   └── index.html    # Landing page
├── nvim/             # Neovim config (git submodule), linked to ~/.config/nvim
├── scripts/          # Shared agent sync and README-to-website generation
├── shell/            # zsh and bash, linked into the home folder
│   ├── env.sh        # DEV_HOME, DOTFILES_HOME, PATH and EDITOR for every shell
│   ├── aliases.sh    # Aliases and functions shared by zsh and bash
│   ├── .zshrc        # oh-my-zsh, options, ws completion
│   ├── .zprofile     # Login shells: PATH after macOS path_helper
│   ├── .bashrc
│   ├── .bash_aliases # bash versions of the oh-my-zsh aliases
│   └── .profile
├── tests/            # Agent config sync tests (npm test)
├── tmux/
│   ├── tmux.conf     # tmux config, linked to ~/.tmux.conf
│   ├── cyrillic-keys.sh # Copies the letter keys for the Russian layout
│   └── ws.sh         # Opens a workspace session, for ws and :ws
├── yazi/             # Yazi config, linked to ~/.config/yazi
│   ├── yazi.toml     # Shows dotfiles
│   ├── keymap.toml   # Enter goes into folders
│   └── plugins/      # enter-or-open, the plugin behind Enter
└── .gitignore        # Security patterns
```

## Docs Sync

`README.md` is the source of truth for shared install documentation.
`install/index.html` is partially generated from marker blocks in this README.

### Sync Commands

```bash
npm run sync:docs       # Generate install/index.html from README.md
npm run sync:docs:check # Verify generated content is up to date
```

### Marker Blocks

The generator currently syncs these marker ranges in `README.md`:

- `<!-- sync:quick-start:start --> ... <!-- sync:quick-start:end -->`
- `<!-- sync:features:start --> ... <!-- sync:features:end -->`
- `<!-- sync:shell-reference:start --> ... <!-- sync:shell-reference:end -->`

### Git Hook Setup (Recommended)

Set repository hooks path once to auto-sync before each commit:

```bash
git config core.hooksPath .githooks
```

## Updating

### Update Dotfiles

```bash
dotpull   # Pull from GitHub and apply: links, oh-my-zsh, agent config, git ignore
dotsync   # Apply the local repo without pulling (for testing changes)
```

The shell and tmux files are links into the repository, so a change applies in the next shell, or after Ctrl+B, `r` in tmux. The Claude and Codex files are copies: run `dotsync` after you change `agents/`, `claude/` or `git/ignore`.

### Ghostty

Install Ghostty with `brew bundle --file Brewfile`. The installer links `ghostty/config` to `~/.config/ghostty/config`, which Ghostty reads on macOS. Press Cmd+Shift+, in Ghostty to reload the config after you edit it.

The file sets these options:

- `theme = Catthode` is the color theme. Run `ghostty +list-themes` to browse others, and change the name in `ghostty/config`.
- `macos-option-as-alt = left` makes the left Option key work as Alt, so tmux and shells get Alt keys. The right Option key still types Danish symbols: Right Option+8 gives `{`. Left Option+8 now sends Alt+8, so use the right Option key for symbols.
- `copy-on-select = clipboard` copies a selection to the system clipboard when you release the mouse button.
- `clipboard-write = allow` lets tmux and Neovim set the clipboard with OSC 52 without a prompt.
- `macos-icon = custom` with `macos-custom-icon` shows the Terminal.app icon in the Dock and the app switcher. The path points at `Terminal.icns` inside Terminal.app, so the repository holds no copy of Apple's icon. Finder still shows the Ghostty icon, because Ghostty can't change the icon in its signed app bundle.

Alt+Left and Alt+Right keep Ghostty's defaults. They send Esc b and Esc f, which jump by word in zsh and bash. tmux reads the same keys as Alt+B and Alt+F. After the tmux prefix, Ctrl+B, Alt+Left and Alt+Right resize the pane instead, and so do Alt+Up and Alt+Down. With Shift, the two keys switch tmux windows: Alt+Shift+Left goes to the previous window and Alt+Shift+Right to the next.

Cmd+click opens a link such as `https://example.com`. With tmux mouse mode on, tmux can take the click. Hold Shift while you click to let Ghostty handle it. A file path such as `writers.py:169` is not a URL, so Ghostty does not open it in your editor.

### Hunk

Install Hunk with `brew bundle --file Brewfile`. The installer links `hunk/config.toml` to `~/.config/hunk/config.toml`. The file sets the `vitesse-black` theme and Hunk's layout options.

### Update Neovim Configuration

Run `nn` or `nvim .` to open Telescope in the current folder. The project
tree stays closed until you press `Space e` in Normal mode.

Press `Space f f` to find a file or `Space f g` to search the project. Enter
opens a file in the current window. Use `Space b` to switch back, `Space f b`
to pick an open buffer or `Ctrl+T` in the picker to open a separate tab.

Use `u` to undo, `Ctrl+R` to redo and `.` to repeat an edit. Ordinary yanks
and deletes stay in Vim registers. Copy a line to the system clipboard with
`Space y y` and paste it with `Space p`.

Press Space in Normal mode to see the menu. Use `Space g s` to stage and
commit changes or `Space z z` to [open Yazi](#use-yazi-in-neovim).
Press `Space f c` to read the [Neovim cheat sheet](https://github.com/romaklimenko/nvim#neovim-cheat-sheet)
inside Neovim.

Open a `.md` file and Neovim draws the Markdown in place: headings get icons
and tables get borders. The line under the cursor shows the raw text. Run
`:RenderMarkdown toggle` to turn the drawing off or on. See
[Read and edit Markdown](https://github.com/romaklimenko/nvim#read-and-edit-markdown)
for the other commands.

`~/.config/nvim` links to this submodule, so source changes are already
local. Restart Neovim after changes and install missing plugins with
`nvim --headless "+Lazy! install" +qa`. Plugin versions are pinned in the
submodule's `lazy-lock.json`. File icons need a
[Nerd Font](https://www.nerdfonts.com) in the terminal.

```bash
# Update submodule to latest commit
git submodule update --remote nvim

# Commit the submodule update (optional)
git add nvim
git commit -m "Update nvim configuration"
```

## Customization

Feel free to fork this repository and customize it for your needs:

1. Fork the repository
2. Clone your fork
3. Modify configurations
4. Update installation scripts to point to your fork
5. Set up your own GitHub Pages

### Local Overrides

Machine-specific settings that shouldn't be committed go in files outside the repository:

- `~/.zshrc.local` for zsh. `.zshrc` loads it last, so it can override anything
- `~/.bashrc.local` and `~/.profile.local` for bash
- `~/.zshenv` for `DEV_HOME`, if your workspaces aren't in `~/Work`

### Tokens in the macOS Keychain

Tokens that tools read from environment variables, such as Husker's MCP access tokens, stay out of every file. Store each one in the login Keychain, then export it from `~/.zshrc.local`:

```bash
husker token --name labs-mac --list Labs | keychain-set HUSKER_ONLINE_TOKEN_LABS
```

```zsh
# ~/.zshrc.local
export HUSKER_ONLINE_URL="https://<app>.azurewebsites.net"
keychain-env HUSKER_ONLINE_TOKEN HUSKER_ONLINE_TOKEN_LABS
```

`keychain-set` passes the value to `security` on stdin, so it never shows up in the process list. Each lookup at shell start takes about 15 ms. To remove a token, run `security delete-generic-password -s NAME`, or search for its name in Keychain Access.

## Security

**WARNING:** Never commit sensitive information (API keys, passwords, tokens) to this repository.

- Review `.gitignore` to ensure sensitive files are excluded
- Use environment variables for secrets
- Consider using a separate, private repository for sensitive configurations
- Regularly audit commits for accidentally committed secrets
- See AGENTS.md for detailed security guidelines

## Supported Environments

- **macOS:** Apple silicon or Intel, with zsh (the default shell)
- **Linux:** Ubuntu 22.04 or newer, with zsh or bash
- **Shell:** Zsh 5.8+, Bash 4.0+

## Prerequisites

- Git
- Zsh (default on macOS, `sudo apt install zsh` on Ubuntu). bash works too, without oh-my-zsh
- Homebrew on macOS, for the Brewfile
- Node.js 20 or newer (for the agent config sync)
- Neovim 0.11.3 or newer and ripgrep (optional, for the nvim config)
- tmux (optional, for the tmux config)
- Yazi (optional, for `yy` and `Space z z` in Neovim)

## Troubleshooting

### macOS: commands come from /usr/bin instead of Homebrew

Every new terminal window and tmux pane on macOS starts a login shell. Its `/etc/zprofile` runs `path_helper`, which moves `/usr/bin` in front of everything else. `~/.zprofile` loads `shell/env.sh` again afterwards, which puts Homebrew, cargo and `~/.local/bin` back in front. If `which git` shows `/usr/bin/git`, check that `~/.zprofile` links to `shell/.zprofile`, then open a new terminal.

### Docker Desktop adds lines to .zprofile and .profile

When Docker Desktop starts, it can write a block that begins with `# The following lines were added by Docker Desktop` at the top of `~/.zprofile` and `~/.profile`. Both are links into this repository, so the block lands in `shell/.zprofile` and `shell/.profile`. You can leave it there or delete it. `shell/env.sh` already puts `~/.docker/bin` on `PATH`, so `docker` works either way.

`git status` and `git diff` don't show the block, and it can't end up in a commit. A git filter named `docker-desktop` removes it from what git reads. If `git status` does list the two files because of the block, the filter is missing from your clone. Run `dotsync` to add it.

To stop Docker Desktop from writing the block at all, open its Settings, go to Advanced, and install the CLI tools to System. Docker then links them into `/usr/local/bin` and asks for your password.

### Permission Denied

Run the installer with bash instead of executing it:
```bash
bash install/install.sh --local
```

## Shell Reference

The zsh configuration includes:

<!-- sync:shell-reference:start -->
- **Personal roots:** `DEV_HOME` is `~/Work` and `DOTFILES_HOME` is `~/Work/dotfiles`. `HOME` is left alone, because git, ssh and most other tools read it
- **Editor:** `EDITOR` and `VISUAL` are `nvim`. `vim` and `vi` open Neovim
- **Prompt:** robbyrussell, plus how long the last command took on the right, such as `350ms`, `4.2s` or `3m 12s`. An empty Enter shows nothing
- **oh-my-zsh:** robbyrussell theme with the `git`, `common-aliases`, `extract`, `gh`, `uv`, `rust`, `npm`, `python` and `codex` plugins, plus `macos` and `brew` on macOS or `ubuntu` on Ubuntu. bash gets the same alias names from `shell/.bash_aliases`. `rm`, `cp` and `mv` don't ask before they act, because coding agents run commands with these aliases and can't answer
- **Git Shortcuts (oh-my-zsh):**
  - `gst` - git status
  - `ga`, `gaa` - git add, git add --all
  - `gc` - git commit --verbose. `gcmsg "message"` commits with a message
  - `gp` - git push
  - `gl` - git pull
  - `gf` - git fetch
  - `gd`, `gds` - git diff, git diff --staged
  - `gco`, `gsw`, `gb`, `gba`, `gm` - git checkout, switch, branch, branch --all, merge
  - `grv` - git remote --verbose
  - `glog` - git log as a graph, one line per commit. `glol` adds dates and authors
- **Double-key Shortcuts:**
  - `nn` - Open Neovim in the current folder (`nvim .`)
  - `ee` - Exit the shell
  - `yy` - Open the Yazi file manager. `q` quits and moves the shell to Yazi's folder, `Q` quits and stays
- **Neovim Tutor:**
  - `vimtutor-ai` - Open Claude Code as a Neovim tutor that knows your keymaps. It uses Sonnet at low effort. `vimtutor-ai "how do I create a file?"` starts with that question
- **Navigation Shortcuts:**
  - `cdh`, `hh` - Go to `$DEV_HOME`
  - `dots` - Go to `$DOTFILES_HOME`
  - `..`, `...`, `....` - Go up 1, 2, or 3 directories
  - `mkcd`, `take` - Create a directory and go into it
  - `ll`, `la`, `lt` - List files: long, with hidden files, newest first
- **Databricks Shortcuts:**
  - `dbcfg` - Open `~/.databrickscfg` in the editor
  - `d` - databricks. It replaces oh-my-zsh's `d`, which lists the directory stack
  - `db` - databricks bundle
  - `dbd` - databricks bundle deploy
  - `dbv` - databricks bundle validate
  - `dbr` - databricks bundle run
  - `dbs` - databricks bundle sync
  - `dw` - databricks workspace
  - `dj` - databricks jobs
  - `dc` - databricks clusters
  - `dfs` - databricks fs
- **tmux:**
  - `ws` - Open a workspace as a tmux session. `ws backstage` opens `~/Work/backstage`, and Tab completes workspace names
- **Dotfiles Management:**
  - `dotsync` - Apply dotfiles from local repo to system (for testing without committing)
  - `dotpull` - Pull latest from remote repo and apply
- **Secrets (macOS):**
  - `keychain-set NAME` - Store one line from stdin in the login Keychain
  - `keychain-env NAME...` - Export stored values as environment variables, from `~/.zshrc.local`
- **Utility Functions:**
  - `extract`, `x` - Unpack an archive of any common type
  - `myip`, `myip6` - Show external IPv4 or IPv6 address
  - `ofd` - Open the current folder in Finder (macOS)
  - `omz reload` - Reload zsh after a configuration change
<!-- sync:shell-reference:end -->

## tmux

The tmux config is for running several coding agents side by side, on macOS and Ubuntu. Install tmux with `brew install tmux` on macOS. It is in the Brewfile.

The config needs tmux 3.8 or later. Check yours with `tmux -V`. On an older tmux, attaching shows errors about unknown commands or options. On an Apple silicon Mac, look for an old Intel Homebrew tmux in `/usr/local/bin`: `which -a tmux` lists every copy, and the one in `/opt/homebrew/bin` must come first. Ubuntu 24.04 ships tmux 3.4, which is too old, so install tmux there another way, such as Homebrew on Linux.

### Open one session per workspace

Give each workspace in `~/Work` its own tmux session, and give each agent its own window in that session. Open a workspace with `ws`:

```bash
ws backstage   # opens ~/Work/backstage as the session "backstage"
ws             # opens the current folder
```

`ws backstage` opens `./backstage` if there is one, and `$DEV_HOME/backstage` otherwise. Tab after `ws` completes the workspace names. Outside tmux, `ws` starts the session and attaches to it. Inside tmux, it switches your view to that session. If the session already exists, `ws` goes back to it.

When an agent is running in the pane, there's no shell prompt to type `ws` at. Use the tmux command prompt instead. Press Ctrl+B, then `:`, and type `ws backstage`. It works the same as the shell command, and `ws` on its own opens the pane's folder. The pane you left keeps running in its own session. If the folder doesn't exist, tmux shows the error in the pane. Press `q` to close it.

In a session, press Ctrl+B and then `c` to open a new window in the workspace folder, and start an agent there.

### Switch between agents with Ctrl+B, w

Press Ctrl+B, then `w`. A list opens with every session and its windows, one window per agent, named after the agent's session.

Each session is one workspace, and `(attached)` marks the one a terminal shows now. Under it are its windows, numbered `1:`, `2:` and so on, and `*` marks the window you are in. The list unfolds the window you are in, so its pane gets a line of its own that repeats the window's name: it is the same agent, once as the window and once as its pane. Each line starts with a key in brackets, such as `(3)`. Press that key to go there at once.

Below the list, a box shows a preview of the selected line. For a window, the preview is the part of the agent's screen around the cursor, so you see the agent's latest output without going to it. For a session, the preview shows its windows side by side. Move with Up and Down to look at each agent in turn.

Use these keys in the list:

| Keys | Action |
| --- | --- |
| Up, Down | Move through the list |
| Enter | Go to the selected window or pane |
| The key in brackets, such as `3` | Go to that line at once |
| Left, Right | Fold or unfold a session or window |
| `v` | Hide the preview. Press `v` again for a larger preview, and a third time for the usual size |
| `x` | Close the selected window, after you confirm |
| Esc or `q` | Close the list |

Ctrl+B, `s` shows only the sessions, one per workspace, with the same preview.

### Find an agent by name with Ctrl+B, Tab

Press Ctrl+B, then Tab. A box opens at the bottom of the window with one line for every window in every session. Each line starts with the window's name, then its session and window number, such as `backstage:2`.

Type part of the agent's name, such as `login`. The box keeps only the lines that match, with the best match on top. Press Enter to go to the top line, or pick another line with Up and Down first. Esc closes the box.

Ctrl+B, then Shift+Tab does the same for sessions, one line per workspace.

### Keys

The prefix is Ctrl+B, the tmux default. Press it, release it, and then press the key in the table. Ctrl+B, `?` lists every key.

While tmux waits for the key after the prefix, a highlighted `PREFIX` appears left of the clock in the status bar. It goes away after you press the next key.

tmux catches Ctrl+B before the program in the pane sees it. In Neovim, Ctrl+B scrolls up a page. In zsh and bash, it moves the cursor one character left. In Claude Code, it sends a running command to the background. Press Ctrl+B twice to send it to the program.

On a Danish keyboard, `æ` does the same as Ctrl+B with one key: `æ`, then `c` opens a new window. Read "Press æ in place of Ctrl+B" below before you type Danish in a pane.

The letter keys in the table work in the Russian layout too. Press the same key: Ctrl+B, then the `c` key opens a new window, although that key types `с` there. Read "Use the keys in the Russian layout" below for the keys that differ.

Two keys need no prefix. Alt+Shift+Left goes to the previous window and Alt+Shift+Right to the next. Stepping through the agents is the most frequent move, so it gets one chord.

tmux takes five keys from the program in the pane: Ctrl+B, `æ`, `ж` and those two. Every other key goes to the program, so the other Alt keys work there as usual: Alt+B and Alt+F jump by word in the shell.

| Keys | Action |
| --- | --- |
| Ctrl+B, `w` | List sessions and windows, and switch |
| Ctrl+B, `s` | List sessions, and switch |
| Ctrl+B, Tab | Find a window in any session: type part of its name and press Enter |
| Ctrl+B, Shift+Tab | Find a session the same way |
| Ctrl+B, `(` or `)` | Go to the previous or next session |
| Ctrl+B, `L` (Shift+L) | Go back to the session you were in before |
| Ctrl+B, `1` to `9` | Go to that window |
| Ctrl+B, `n` or `p` | Go to the next or previous window |
| Alt+Shift+Left or Alt+Shift+Right | Go to the previous or next window, with no prefix. Plain Alt+Left and Alt+Right still jump by word in the shell |
| Ctrl+B, `a` | Go back to the window you were in before. Press it again to return, so it flips between two agents |
| Ctrl+B, `c` | Open a new window in the current pane's folder |
| Ctrl+B, `,` | Rename the window. The name stays until you rename it again |
| Ctrl+B, `&` | Close the window, after you confirm |
| Ctrl+B, `"` | Split the pane into top and bottom, in the same folder |
| Ctrl+B, `%` | Split the pane into left and right, in the same folder |
| Ctrl+B, `h` `j` `k` `l` | Move to the pane on the left, below, above or on the right |
| Ctrl+B, `;` | Go back to the pane you were in before |
| Ctrl+B, Alt+arrows | Resize the pane by 5 cells. Keep pressing Alt+arrows within half a second to resize more |
| Ctrl+B, Ctrl+arrows | Resize the pane by 1 cell. On macOS, Mission Control uses Ctrl+arrows: turn those shortcuts off in System Settings, or drag the border between two panes with the mouse |
| Ctrl+B, `z` | Zoom the pane to the full window, or back |
| Ctrl+B, `*` | Open a floating pane over the window, in the current pane's folder. Close it with `exit` or Ctrl+B, `x` |
| Ctrl+B, `!` | Move the pane to a window of its own |
| Ctrl+B, `x` | Close the pane, after you confirm |
| Ctrl+B, `[` | Scroll back through the pane's output and copy text, as described in "Copy text" below. `q` leaves. The mouse wheel scrolls too |
| Ctrl+B, `]` | Paste the text you copied last in tmux |
| Ctrl+B, `$` | Rename the session |
| Ctrl+B, `d` | Detach. The session keeps running, and `ws` brings it back |
| Ctrl+B, `r` | Reload the config |
| Ctrl+B, `:` | Type a tmux command, such as `ws backstage` or `kill-session` |
| Ctrl+B, Ctrl+B | Send Ctrl+B to the program in the pane |
| `æ`, `æ` | Type the letter `æ` in the program in the pane |
| `ж`, `ж` | Type the letter `ж` in the program in the pane, in the Russian layout |

Ctrl+B, `r` reads `~/.tmux.conf` again. That adds and changes keys, but it does not remove a key that you deleted from the file. The key keeps working until every session is closed and tmux starts again. To remove it at once, press Ctrl+B, then `:`, and type `unbind-key` with the key, such as `unbind-key -n M-w` for Alt+W without the prefix.

These commands work in any shell:

| Command | Action |
| --- | --- |
| `tmux ls` | List the running sessions |
| `ws backstage` | Open or go back to a workspace's session |
| `tmux kill-session -t backstage` | Close one session and everything running in it |
| `tmux kill-server` | Close every session |

### Press æ in place of Ctrl+B

On a Danish keyboard, `æ` is a second prefix. Press `æ`, release it, and then press the key from the table in "Keys". `æ`, then `n` goes to the next window, the same as Ctrl+B, then `n`. Ctrl+B keeps working.

tmux catches `æ` before the program in the pane sees it. To type the letter, press `æ` twice. Shift+`æ` types `Æ` as usual, and text that you paste keeps its `æ`.

The trap is Danish text. If you type "næste" with one `æ`, tmux takes the `æ` and reads the `s` as a command. `æ`, then `s` is the key for the session list, so the list opens in the middle of your word. Press `q` to close the list, and type the word again with `æ` twice.

If you press `æ` by mistake, `PREFIX` shows in the status bar. Press Esc to cancel it.

A keyboard layout without the letter, such as US English, never sends `æ`. Nothing changes there: use Ctrl+B.

If you write Danish in the terminal every day, turn the second prefix off. In `tmux/tmux.conf`, change `set -g prefix2 æ` to `set -g prefix2 None`, and press Ctrl+B, then `r`. To use another key, put it in place of `æ` in two lines of that file: `set -g prefix2 æ` and `bind æ send-prefix -2`.

### Use the keys in the Russian layout

You can leave the Russian layout on when you press a tmux key. Press the same key as in the Danish layout. Ctrl+B, then the `c` key opens a new window in both layouts, although the key types `с` in the Russian one.

Every letter key after the prefix works this way: `с` for `c`, `т` for `n`, `з` for `p`, `ц` for `w`. The letter keys in copy mode work too: `р`, `о`, `л` and `д` move the cursor like `h`, `j`, `k` and `l`, and `й` leaves like `q`. Digits are the same in both layouts.

The prefix works in both layouts:

- Ctrl+B is the same chord.
- The `æ` key types `ж` in the Russian layout, and `ж` is a prefix there. `ж`, then `т` goes to the next window, like `æ`, then `n`. Press `ж` twice to type the letter.

The trap is Russian text, as it is Danish text with `æ`. If you type "уже" with one `ж`, tmux takes the `ж` and reads the `е` as `t`, the key for the clock. A clock fills the pane. Press any key to close it, and type the word again with `ж` twice. Text that you paste keeps its `ж`.

If you write Russian in the terminal every day, turn the `ж` prefix off. In `tmux/tmux.conf`, delete the two lines `bind -n ж switch-client -T prefix` and `bind ж send-keys -l ж`. Then run `tmux unbind-key -n ж` in a shell, because a reload does not remove a key. Ctrl+B still works in the Russian layout.

Symbol keys still follow the layout. tmux gets a character from the terminal and never learns which key you pressed. A Cyrillic letter can only come from the Russian layout, so tmux knows which key it was. A symbol such as `%` comes from both layouts, from different keys, and tmux can't tell them apart.

| Key | Works in the Russian layout | Why |
| --- | --- | --- |
| Letters and digits | Yes | |
| `,` `.` `;` `:` `'` `*` | Yes | The Russian layout types a letter with these keys: `б` `ю` `Б` `Ю` `ё` `Ё` |
| `"` `!` | Yes | Both layouts type them with Shift+2 and Shift+1 |
| `%` `&` `(` `)` `[` `]` `$` `?` | No | The Russian layout types another symbol with the same key. Shift+5 gives `:` there, so Ctrl+B, Shift+5 opens the command prompt and does not split the pane |

Three more things need the Danish layout:

- The `(y/n)` question after Ctrl+B, `x` and Ctrl+B, `&`. tmux reads only `y` as yes. The same key types `н` in the Russian layout, and tmux takes that as no.
- The lists from Ctrl+B, `w` and Ctrl+B, `s`. The arrow keys, Enter and Esc work in both layouts. The letter keys in the list, such as `q` and `x`, don't.
- Text that you type after Ctrl+B, `:`, such as `ws backstage`.

The copies come from a script. `tmux/tmux.conf` runs `tmux/cyrillic-keys.sh` on its last line. The script copies each key after the prefix, and each key in copy mode, to the Cyrillic letter on the same key. A key that you add to `tmux.conf` gets its copy at the next reload with Ctrl+B, `r`.

The script holds the list of pairs. They follow the macOS layouts named Danish and Russian. `tmux.conf` finds the script in `$DOTFILES_HOME/tmux`, or in `~/Work/dotfiles/tmux` when `DOTFILES_HOME` is not set.

### Copy text

Copied text goes to the system clipboard, so you can paste it anywhere with Cmd+V. tmux hands the text to the terminal (OSC 52), which also works in a tmux on another machine over ssh. On macOS it also passes the text to `pbcopy`, for terminals that ignore OSC 52, such as Terminal.app.

To copy with the mouse, drag over the text in a shell pane. The text is copied when you release the button.

Some programs take the mouse for themselves, and Claude Code can be one of them. If a drag selects nothing, use one of these instead:

- Let the terminal select the text itself: hold Option while you drag in iTerm2 or Terminal.app, or Shift in Ghostty and most Linux terminals. Copy with Cmd+C. This selects what is on the screen, so with split panes the selection can run into the next pane.
- Press Ctrl+B, then `[`, and then drag. In copy mode tmux handles the mouse, whatever program runs in the pane.

To copy older output, scroll up with the mouse wheel first. Scrolling puts the pane in copy mode, and you can drag there. If the program in the pane takes the mouse wheel too, press Ctrl+B, then `[`, and scroll up with PgUp.

To copy with the keyboard:

1. Press Ctrl+B, then `[`. The pane's view stops following new output, and a cursor appears that you can move.
2. Move to the start of the text with the arrow keys, PgUp and PgDn.
3. Press Space to start the selection, and move to the end of the text.
4. Press Enter. tmux copies the text and leaves copy mode.

In copy mode, Esc clears a selection you started, and `q` leaves without copying. Copy mode uses vi keys, so `/` searches forward and `?` searches back.

### How panes get their names

Claude Code sets the terminal title to its session name, with a status symbol in front, such as `✳ Translate recent articles to Danish`. The config shows that title without the symbol. The same name appears in the status bar, in the terminal's tab title after the session name, and in Ctrl+B, `w`.

Other panes are named this way:

- A pane at a shell prompt shows its folder name, such as `backstage`.
- A program that sets no title shows its command name, such as `nvim`.
- Codex puts the folder name in the title, so a Codex pane shows the folder, not the task.

### Restore sessions after a restart

Sessions don't survive a reboot or `tmux kill-server`. Run `ws` for each workspace to open them again. To restore sessions automatically, use [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect). This repository doesn't install it.

### Config files

| File in this repository | Installed to | Used by |
| --- | --- | --- |
| `tmux/tmux.conf` | `~/.tmux.conf` (link) | tmux |
| `tmux/cyrillic-keys.sh` | Not installed. `tmux.conf` runs it from `$DOTFILES_HOME/tmux` | tmux, for the keys in the Russian layout |

The installer links `tmux.conf`, so a change in the repository applies at the next reload.

## Yazi

[Yazi](https://yazi-rs.github.io) is a file manager that runs in the terminal. Use it the way you use Finder or VS Code's Explorer: look around a project, preview files, and copy, move, rename or delete them. The Brewfile installs Yazi and the tools it uses for previews.

Yazi shows three columns. The left one is the parent folder, the middle one is the folder you're in, and the right one previews the file or folder under the cursor. Text files show with syntax colors. Images, PDFs, videos and archives get previews too.

### Open and quit Yazi

Type `yy` in the shell. Yazi opens in the current folder. `yy ~/Downloads` opens another folder.

Press `q` to quit. The shell then moves to the folder Yazi was in, so you can use Yazi to find a folder and keep working there. Press `Q` to quit and leave the shell where it was.

Yazi's own docs call this shell function `y`. Here it's `yy`, to match `nn` and `ee`. Plain `yazi` works too, but it never moves the shell.

### Move around

| Keys | Action |
| --- | --- |
| `j` and `k`, or Down and Up | Move down and up |
| `l` or Right | Go into the folder |
| `h` or Left | Go up to the parent folder |
| Enter | Go into the folder, or open the file |
| `gg` and `G` | Go to the top and the bottom of the list |
| `J` and `K` | Scroll the preview down and up |
| `z` | Find a file or folder below this one by typing part of its name, and jump to it |
| `g` `h` | Go to your home folder. `g` `d` goes to Downloads |
| `.` | Hide or show dotfiles |
| F1 | List every key. On a laptop keyboard, you may need Fn+F1 |

Enter opens a text file in Neovim. Quit Neovim to come back to Yazi in the same place. Images and PDFs open in the macOS app for that file type, such as Preview. Press `O` to choose how to open the file. The list depends on the file type: `$EDITOR` opens it in Neovim, Open uses the macOS default app, and Reveal shows it in Finder.

### Copy, move, rename and delete

Most actions work on the selected files. With nothing selected, they work on the file under the cursor.

| Keys | Action |
| --- | --- |
| Space | Select or unselect the file, and move down |
| `v` | Select a range: press `v`, then move with `j` and `k` |
| Ctrl+A | Select every file in the folder |
| Esc | Clear the selection |
| `y` | Copy the files |
| `x` | Cut the files |
| `p` | Paste them into the folder you're in. `P` overwrites files with the same name |
| `d` | Move the files to the Trash. `D` deletes them for good |
| `a` | Create a file. End the name with `/` to create a folder, such as `docs/` |
| `r` | Rename the file |
| `c` `c` | Copy the file's full path to the clipboard. `c` `f` copies only its name |

For example, to move two files into a `docs` folder: select both with Space, press `x`, go into `docs` with `l`, and press `p`.

Copies and moves run in the background. Press `w` to see their progress.

### Find files

| Keys | Action |
| --- | --- |
| `s` | Search file names in this folder and every folder below it. Enter opens a result. Esc ends the search |
| `S` | Search the text inside files in the same way, with ripgrep |
| `f` | Filter: show only the files in this folder whose names contain what you type |
| `/` | Jump to the next file whose name matches. `n` and `N` go to the next and previous match |
| `,` then a letter | Sort the folder. `,` `m` sorts by the time you changed the file, `,` `s` by size and `,` `n` by name. A capital letter, such as `,` `M`, reverses the order |

On a Danish keyboard, `/` is Shift+7 and `,` needs no Shift.

### Work in tabs

Each Yazi tab shows its own folder, like the tabs in Finder. Press `t` `t` to open a tab in the current folder. Number keys `1` to `9` switch between tabs. Ctrl+C closes a tab, and it quits Yazi when it's the last one.

To copy files between two folders, open the source in one tab and the destination in another. Select and copy in the first tab with `y`, switch with `2`, and paste with `p`.

### Use Yazi in Neovim

Press `Space z z` in Neovim to open Yazi at the current file. Use `Space z p` for the project root or `Space z r` to resume. Enter opens a file in the current window. If you select several files with Space, press Enter and use `:next` and `:previous` to move between them.

Use `Ctrl+V` for a vertical split, `Ctrl+X` for a horizontal split or `Ctrl+T` for a new tab. Press F1 for more keys or see [Browse files with Yazi](https://github.com/romaklimenko/nvim#browse-files-with-yazi).

### Image previews inside tmux

Ghostty can draw images, and tmux passes them through from Yazi. The settings are in `tmux/tmux.conf`: `allow-passthrough`, a larger `input-buffer-size`, and `update-environment` for `TERM` and `TERM_PROGRAM`.

After you pull a change to these settings, reload the tmux config with Ctrl+B, `r`. Then detach with Ctrl+B, `d`, and run `ws` to attach again, so tmux reads `TERM_PROGRAM` from Ghostty. If images still don't show, close every session with `tmux kill-server` and open them again with `ws`. `tmux kill-server` also stops the agents that run in those sessions.

Images don't show in Yazi inside Neovim, because Neovim's terminal can't draw them. Text and PDF previews still work.

### Config files

| File in this repository | Installed to | Used for |
| --- | --- | --- |
| `yazi/yazi.toml` | `~/.config/yazi` (the folder is linked) | Shows dotfiles. `show_hidden = true` |
| `yazi/keymap.toml` | | Maps Enter to the `enter-or-open` plugin |
| `yazi/plugins/enter-or-open.yazi/main.lua` | | Goes into the folder under the cursor, or opens the files |

Yazi's own Enter opens a folder in `$EDITOR`, so it would start Neovim in that folder. Inside Neovim, it would close Yazi. The `enter-or-open` plugin makes Enter go into folders instead.

Yazi merges these files over its defaults, so they hold only what differs. To change more, see [Yazi's configuration docs](https://yazi-rs.github.io/docs/configuration/overview).

## Claude Code and Codex Configuration

`agents/AGENTS.md` is the shared source for writing style, code, git, security
and workspace guidance. Installation copies it to `~/.claude/AGENTS.md`
and `$CODEX_HOME/AGENTS.md` (default `~/.codex/AGENTS.md`). Claude's global
`CLAUDE.md` contains only `@AGENTS.md`. Repository instructions use the same
layout but remain separate from global preferences.

The writing rules separate chat replies, which stay terse, from documents
other people read, such as guides, wiki pages and READMEs. Those follow the
"Writing for readers" section: a named reader, an example after every rule,
the reader's own words, and a list of patterns that mark text as generated.

The installer and `dotsync` call `scripts/sync-agent-config.mjs`. To update
only agent configuration, run the manual-install command above. The sync
merges managed Claude settings, retains unrelated settings, hooks and local
commands, and backs up changed managed files. Identical repeated syncs do not
rewrite files. It does not edit Codex `config.toml`, authentication, or
`notify`. `--codex-home` can select a different Codex home explicitly.

Codex loads global AGENTS instructions in fresh sessions. A nonempty
`AGENTS.override.md` can supersede them. Project discovery normally starts at
the Git root, so the shared instructions also load applicable outer workspace
guidance when working in an independent nested clone.
[Codex instruction discovery](https://learn.chatgpt.com/docs/agent-configuration/agents-md)

### What the sync installs

- **Settings:** the defaults in `claude/settings.json` merge into `~/.claude/settings.json`. Local values win, and missing defaults are added. The permission rules stop Claude from reading `.env` files. Hooks that still run the retired lessons scripts are removed
- **Custom commands and hooks:** files in `claude/commands/` and `claude/hooks/` are copied to `~/.claude/commands/` and `~/.claude/hooks/`. The repository ships none at the moment. Local commands and hooks with other names are left alone
- **Global git ignore:** the patterns in `git/ignore` are installed into `~/.config/git/ignore`, which git reads when `core.excludesFile` is unset. An existing file is kept and only missing patterns are appended. It ignores `.claude/settings.local.json` in every repository, and `LESSONS.md`, the notes a retired Claude Code hook used to write. Tracked files are unaffected
- **Existing links:** Sync keeps commands/hooks directory links that already point to this repo. Other destinations use per-file copies; copied files need another sync after source changes. Links to unrelated directories are refused before writing
  - Check which you have with `ls -l ~/.claude/hooks`

### Configuration Paths

| Platform | Claude | Codex instructions |
|----------|--------|--------------------|
| macOS    | `~/.claude/` | `~/.codex/AGENTS.md` |
| Linux    | `~/.claude/` | `~/.codex/AGENTS.md` |

`CODEX_HOME` or the sync command's `--codex-home` option overrides the default
Codex location. Authentication and other Codex configuration remain client-owned.

### Adding Custom Commands

Create `.md` files in `claude/commands/` to add new slash commands. See the [Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code) for the command format.

## License

MIT License - see LICENSE file for details.

## Author

Roman Klimenko - [@romaklimenko](https://github.com/romaklimenko)

## Contributing

This is a personal dotfiles repository, but feel free to:
- Open issues for bugs or suggestions
- Fork and adapt for your own use
- Submit pull requests for improvements
