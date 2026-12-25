# Load the environment before checking commands or initializing plugins.
# In particular, Homebrew and Cargo must be on PATH for the first shell.
[[ ! -r "$HOME/.exports" ]] || source "$HOME/.exports"

#
# Logo
#

if hash fastfetch 2> /dev/null; then
	fastfetch
elif hash neofetch 2> /dev/null; then
	neofetch
elif hash archey 2> /dev/null; then
	archey -c
fi

#
# p10k configuration
#

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#
# oh-my-zsh configuration
#

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
ZSH_THEME="powerlevel10k/powerlevel10k"

# Uncomment the following line to disable bi-weekly auto-update checks.
DISABLE_AUTO_UPDATE="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
HIST_STAMPS="yyyy-mm-dd"

# Would you like to use another custom folder than $ZSH/custom?
ZSH_CUSTOM=$HOME/.oh-my-zsh-custom

# Which plugins would you like to load?
plugins=(grc kubectl pip pipenv rust terraform zsh-autosuggestions zsh-history-substring-search zsh-syntax-highlighting aws zsh-fzf-history-search tmux)

# Directory jumping with `z`: zoxide where it is installed, otherwise the
# bundled z plugin, which needs nothing installed. Loading both would keep
# two separate histories, and the zoxide plugin warns when zoxide is missing.
if (( $+commands[zoxide] )); then
	plugins+=(zoxide)
else
	plugins+=(z)
fi

plugins+=(conda-zsh-completion)

# auto-completion is provided by Arch Linux packages:
#	git docker pipenv
# auto-completion is provided by zsh-completions:
#	httpie

source $ZSH/oh-my-zsh.sh

#
# User configuration
#

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Load aliases after Oh My Zsh so user aliases take precedence.
[[ ! -r "$HOME/.aliases" ]] || source "$HOME/.aliases"

# SCM breeze. Claude Code sets CLAUDECODE in its shell, where the git wrapper
# makes plain git commands fail.
[ -z "$CLAUDECODE" ] && [ -s "$HOME/.scm_breeze/scm_breeze.sh" ] && source "$HOME/.scm_breeze/scm_breeze.sh"

# zsh-history-substring-search
# binds UP and DOWN arrow keys
bindkey "$terminfo[kcuu1]" history-substring-search-up
bindkey "$terminfo[kcud1]" history-substring-search-down

# mise
# https://github.com/jdx/mise
if command -v mise &> /dev/null; then
  eval "$(mise activate zsh)"
fi
