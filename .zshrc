# If you come from bash you might have to change your $PATH.
export VIRTUALENVWRAPPER_PYTHON=/usr/bin/python3.6
[ -e $HOME/.local/bin/virtualenvwrapper.sh ] && source $HOME/.local/bin/virtualenvwrapper.sh

# Path to your oh-my-zsh installation.
export ZSH="/home/rcir178/.oh-my-zsh"

## Rust:
[ -d $HOME/.cargo/bin ] && PATH=$HOME/.cargo/bin:$PATH

## Ruby:
[ -d $HOME/.local/share/gem/ruby/3.0.0/bin ] && PATH=$HOME/.local/share/gem/ruby/3.0.0/bin:$PATH

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS=true

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
	git
	zsh-autosuggestions
	vi-mode
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"


# NPM packages in homedir
export NPM_PACKAGES="$HOME/.npm-packages"
[ ! -d $NPM_PACKAGES ] && mkdir -p $NPM_PACKAGES

# Tell our environment about user-installed node tools
PATH="$NPM_PACKAGES/bin:$PATH"
# Unset manpath so we can inherit from /etc/manpath via the `manpath` command
unset MANPATH  # delete if you already modified MANPATH elsewhere in your configuration
export MANPATH="$NPM_PACKAGES/share/man:$(manpath)"

# Tell Node about these packages
export NODE_PATH="$NPM_PACKAGES/lib/node_modules:$NODE_PATH"

# added by travis gem
[ -f /home/rcir178/.travis/travis.sh ] && source /home/rcir178/.travis/travis.sh

[ -f ~/.aliases ] && source ~/.aliases
. "$HOME/.config/laravel-cli/env.sh"

# FZF
if which fzf &>/dev/null ; then
  source <(fzf --zsh)
elif [ -d ~/.fzf ] ; then
  if [[ ! "$PATH" == */home/rcir178/.fzf/bin* ]]; then
    PATH="$HOME/.fzf/bin:${PATH}"
  fi
  source <($HOME/.fzf/bin/fzf --zsh)
fi

eval "$(zoxide init zsh)"

work() {
  local dir name
  dir=$(zoxide query -l | fzf --height 40% --reverse --select-1 --query "$*") || return
  name=$(basename "$(dirname "$dir")")-$(basename "$dir")
  name=${name//[.: ]/_}
  if [ -n "$TMUX" ]; then
    tmux has-session -t "=$name" 2>/dev/null || tmux new-session -d -s "$name" -c "$dir"
    tmux switch-client -t "=$name"
  else
    tmux new-session -A -s "$name" -c "$dir"
  fi
}

# VI mode
export KEYTIMEOUT=1
bindkey -v

# wikiman binding:
[ -f /usr/share/wikiman ] && source /usr/share/wikiman/widgets/widget.zsh


#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="/home/rcir178/.sdkman"
[[ -s "/home/rcir178/.sdkman/bin/sdkman-init.sh" ]] && source "/home/rcir178/.sdkman/bin/sdkman-init.sh"
