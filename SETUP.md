# New Mac setup

## 1. Before leaving the old Mac

- Push any in-flight branches.
- Copy these from `~/.claude` (Claude Code config isn't managed here):
  - `CLAUDE.md`, `RTK.md`, `settings.json`
  - `skills/` (skip `skills/synced/`), `hooks/`, `output-styles/`
  - Optional: `projects/*/memory/` folders. They're keyed by path, so they only
    match if repos live at the same paths on the new Mac.
- Copy `~/.profile.local` (untracked per-machine env vars).
- Raycast: Settings → Advanced → Export.
- Don't run a full `chezmoi apply` on the old Mac; it would run `brew bundle`
  against apps installed outside Homebrew. Use `chezmoi apply --exclude scripts`.

## 2. Prerequisites on the new Mac

- Sign in to the App Store app. `mas` can't sign in, so App Store apps fail
  without it.
- Work: install SentinelOne and NordLayer through Iru Self Service.

## 3. Bootstrap

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/shawnmaust/dotfiles/main/bootstrap.sh)"
```

Installs the Command Line Tools, Homebrew and chezmoi, clones this repo to
`~/dotfiles`, then applies it. It asks once for:

- Machine type: `work` or `personal`
- Git email

Then chezmoi writes the config files, runs `brew bundle` for `Brewfile` plus
`Brewfile.<machine>`, sets Finder to column view and installs Claude Code.
Re-running `chezmoi apply` is safe.

## 4. Sign in

1. 1Password (turn on its SSH agent, add the key to GitHub).
2. `gh auth login`
3. Chrome, Slack, and the rest.

Optionally switch this repo to SSH:
`git -C ~/dotfiles remote set-url origin git@github.com:shawnmaust/dotfiles.git`

## 5. Install by hand

- Setapp apps: Bartender, CleanMyMac, Paste, TablePlus, Dash, Clariti,
  Session, In Your Face.
- Work: `cloud-agent` (clone its repo, `make install`).

## 6. Copy in

- The `~/.claude` files from step 1.
- `~/.profile.local`
- Raycast: import the export from step 1.

## 7. Work only

1. With GitHub SSH working, run `chezmoi apply` again. It clones `~/pco-box`.
2. `pco` (v2) comes pre-installed at `/usr/local/bin/pco`. Open a new
   terminal, then:
   ```sh
   pco aws-config
   pco aws-login
   box install
   ```
   `box install` asks for your password and edits `/etc/hosts`.

## 8. Check

```sh
chezmoi doctor
chezmoi diff   # should print nothing
```

Open a new terminal and confirm it starts without errors.

## Follow-ups

- Check whether the mobile tooling in `Brewfile.work` (Android, Java,
  CocoaPods, Xcode) is still needed.
- pco-box tab completion: `source ~/pco-box/bin/complete.zsh`
- Consider managing `~/.claude` with chezmoi.

## Day to day

- Edit a managed file: `chezmoi edit ~/.zshrc`, or edit in `~/dotfiles/home`
  and run `chezmoi apply`.
- Pull in a change made directly to a file: `chezmoi re-add ~/.zshrc`
- Add an app: edit a Brewfile, then `chezmoi apply`.
