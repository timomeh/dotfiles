fish_add_path ~/.local/bin
if test (uname -s) = Darwin
  fish_add_path /opt/homebrew/bin
  fish_add_path /opt/homebrew/sbin
  fish_add_path /Applications/Sublime\ Text.app/Contents/SharedSupport/bin
  fish_add_path ~/Library/pnpm
else if test (uname -s) = Linux
  fish_add_path /home/linuxbrew/.linuxbrew/bin
end

if type -q mise
  mise activate fish | source
end

if functions -q fzf_configure_bindings
  fzf_configure_bindings --history=\e\cr
end

# init a bunch of misc stuff
if type -q fzf; and fzf --help | string match -q '*--fish*'
  fzf --fish | source
end
if type -q thefuck
  thefuck --alias | source
end
if type -q zoxide
  zoxide init --cmd cd fish | source
end
if type -q starship
  starship init fish | source
end
if type -q fnox
  fnox activate fish | source
end

# init mcfly
set -x MCFLY_FUZZY 2
set -x MCFLY_INTERFACE_VIEW TOP
set -x FZF_CTRL_R_OPTS "--reverse --print0"
if type -q mcfly
  mcfly init fish | source
end
# Keep multiline history entries intact when the widget reads fzf's output.
set -l mcfly_fzf
if type -q mise
  set -l mcfly_fzf_dir (mise where github:bnprks/mcfly-fzf 2>/dev/null)
  if test -n "$mcfly_fzf_dir"; and test -x "$mcfly_fzf_dir/.mise-bins/mcfly-fzf"
    set -gx PATH "$mcfly_fzf_dir/.mise-bins" $PATH
    set mcfly_fzf "$mcfly_fzf_dir/.mise-bins/mcfly-fzf"
  end
end
if test -z "$mcfly_fzf"; and test (uname -s) = Darwin; and type -q mcfly-fzf
  set mcfly_fzf (command -s mcfly-fzf)
end
if test -n "$mcfly_fzf"
  "$mcfly_fzf" init fish |
    string replace 'read -l result' 'read -lz result' |
    string replace 'and eval $MCFLY_FZF_PATH select -- "$result"' 'and "$MCFLY_FZF_PATH" select -- "$result"' |
    source
end

# abbreviations
abbr -a bb brew bundle
abbr -a pn pnpm
abbr -a lg lazygit
abbr -a z zed
abbr -a oc opencode

# generate abbreviations for all git aliases: g[alias] -> git [alias]
if type -q git; and git config --get alias.wat >/dev/null
  for alias in (git wat | string match -r '^[^=]+' | string trim)
    abbr -a "g$alias" "git $alias"
  end
end

# aliases
if type -q eza
  alias ls="_ls"
  alias ll="_ls --header --long"
  alias la="_ls --header --long --all --all"
end
if test (uname -s) = Darwin
  alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"
end
alias zj="zellij"
alias code="zed"

# env vars
if test (uname -s) = Darwin
  set -x VISUAL "zed --wait"
  set -x EDITOR "zed --wait"
  set -x HOMEBREW_NO_ANALYTICS 1
  set -x HOMEBREW_BUNDLE_DUMP_NO_VSCODE 1
  set -x HOMEBREW_BUNDLE_FILE ~/.config/homebrew/Brewfile
  set -x ANDROID_HOME /Users/timo/Library/Android/sdk
end

if not set -q XDG_CONFIG_HOME
  set -x XDG_CONFIG_HOME ~/.config
end

# local profile, not tracked in git
set -l local_profile_path ~/.config/fish/config_local.fish
if test -f $local_profile_path
  source $local_profile_path
end
