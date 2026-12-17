
export CLICOLOR=1
export EDITOR=nvim
export KEYTIMEOUT=1
export LANG=en_US.UTF-8

# pco-box
if [[ -d $HOME/pco-box ]]; then
  source $HOME/pco-box/env.sh
fi

# pco
if [[ -d $HOME/Code/pco ]]; then
  eval "$($HOME/Code/pco/bin/pco init -)"
fi

export PATH="/opt/homebrew/opt/ruby/bin:$PATH"

# homebrew
if [[ -e "/opt/homebrew/bin/brew" ]]; then
  export PATH="/opt/homebrew/bin:$PATH"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# direnv
if command -v direnv &> /dev/null; then
  eval "$(direnv hook zsh)"
fi

if [[ -s ~/.profile.local ]]; then
  source ~/.profile.local
fi
