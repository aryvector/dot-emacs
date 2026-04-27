# doom-emacs config

my doom emacs setup. aryvector brutalist theme, org-roam for notes, magit, LSP for code.

## what's in here

```
doom.d/
├── config.el      — everything: theme, keybindings, packages config
├── init.el        — doom modules (which features are enabled)
├── packages.el    — extra packages beyond doom's defaults
```

## install from scratch

### 1. dependencies

```bash
brew tap d12frosted/emacs-plus
brew install emacs-plus
ln -s /opt/homebrew/opt/emacs-plus@30/Emacs.app /Applications/Emacs.app

brew install git ripgrep fd
brew install --cask font-jetbrains-mono
```

### 2. doom emacs

```bash
git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
~/.config/emacs/bin/doom install
echo 'export PATH="$HOME/.config/emacs/bin:$PATH"' >> ~/.zshrc
echo 'alias em="open -a Emacs"' >> ~/.zshrc
source ~/.zshrc
```

### 3. drop in these configs

```bash
cp config.el ~/.config/doom/config.el
cp init.el ~/.config/doom/init.el
cp packages.el ~/.config/doom/packages.el
doom sync
```

### 4. language servers

```bash
# C / C++
brew install llvm

# C#
brew install omnisharp/omnisharp-roslyn/omnisharp-mono

# Python
npm install -g pyright

# JavaScript / TypeScript
npm install -g typescript-language-server typescript

# HTML / CSS / JSON
npm install -g vscode-langservers-extracted

# GLSL (needs cmake)
brew install cmake
git clone https://github.com/svenstaro/glsl-language-server.git
cd glsl-language-server && mkdir build && cd build
cmake .. && make && cp glslls /usr/local/bin/
```

### 5. personal config

edit `config.el` and change:

```elisp
(setq user-full-name "Your Name"
      user-mail-address "you@example.com")
(setq org-directory "~/notes/")
(setq org-roam-directory "~/notes/")
(setq projectile-project-search-path '("~/projects/" "~/notes/"))
```

## usage

```
em .                  open current folder in emacs
em ~/my-project       open a specific folder
SPC o p               toggle file sidebar
SPC SPC               find file in project
SPC g g               magit (git)
SPC n r f             find/create note
SPC n r i             insert link to note
SPC n r g             open graph view
```

full cheat sheet: `cheatsheet.html` (open in browser).

## the palette

```
#0e0e0e  background
#151515  panels, code blocks
#e8e6df  primary text
#8a8a8a  muted / secondary
#c6ff00  accent (chartreuse)
#2a2a2a  borders
#e24b4a  errors
```

## notes

- notes are plain `.org` files — no lock-in
- org-roam-ui graph opens in browser, not inside emacs
- scrolling uses ultra-scroll for macOS trackpad
- no personal data in these configs — safe to push