export LANG="${LANG:-ja_JP.UTF-8}"
typeset -U path

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
# Homebrew の補完（just など）を読めるようにする。brew shellenv を通らないシェル（ssh など）でも効く
[[ -d /opt/homebrew/share/zsh/site-functions ]] && fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit
compinit

autoload -Uz vcs_info add-zsh-hook
setopt prompt_subst
zstyle ':vcs_info:*' formats '%s][* %F{yellow}%b%f'
add-zsh-hook precmd vcs_info
PROMPT='[${vcs_info_msg_0_}]:%~/%f '

export EDITOR=vim
setopt auto_cd
setopt nobeep

path=("$HOME/.local/bin" /opt/homebrew/share/git-core/contrib/diff-highlight $path)

# Node version manager (fnm)
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

alias la='ls -a'
alias ll='ls -l'
alias lla='ls -al'
alias t='tree'
alias v='vim'
alias update='brew update && brew upgrade && brew cleanup -s'
alias dump='brew bundle dump --force --file="$PWD/Brewfile"'

alias ni='npm install'
alias ns='npm start'
alias nt='npm test'
alias nr='npm run'

alias gs='git status'
alias ga='git add'
alias gb='git branch'
alias gc='git commit'
alias gcm='git commit -m'
alias gco='git checkout'
alias gd='git diff'
alias gda='git diff HEAD'
alias gi='git init'
alias gl='git log'
alias glo='git log --oneline'
alias glg='git log --graph --oneline --decorate --all'
alias gld='git log --pretty=format:"%h %ad %s" --date=short --all'
alias gm='git merge --no-ff'
alias gp='git pull'
alias gst='git stash'
alias gstl='git stash list'
alias gstp='git stash pop'
alias gstd='git stash drop'
alias gg='git grep -n -i'
alias gge='git grep -n -i -e'
alias grp='git remote prune'

# Java for Android/Gradle
if [[ -d "/Applications/Android Studio.app/Contents/jbr/Contents/Home" ]]; then
  export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  path=("$JAVA_HOME/bin" $path)
fi
export ANDROID_HOME="$HOME/Library/Android/sdk"
if [[ -d "$ANDROID_HOME" ]]; then
  path+=("$ANDROID_HOME/platform-tools" "$ANDROID_HOME/emulator" "$ANDROID_HOME/cmdline-tools/latest/bin")
fi

# iOS Dev
if [[ -d "/Applications/Xcode.app/Contents/Developer" ]]; then
  export DEVELOPER_DIR="/Applications/Xcode.app/Contents/Developer"
fi
if [[ -d "$HOME/.lmstudio/bin" ]]; then
  path+=("$HOME/.lmstudio/bin")
fi

# Machine-local settings and secrets (not tracked)
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# OpenCode Go. Keys live in ~/.zshrc.local: OPENCODE_GO_CLAUDE_TOKEN, OPENCODE_GO_CODEX_KEY
claude-go() {
  ANTHROPIC_AUTH_TOKEN="$OPENCODE_GO_CLAUDE_TOKEN" \
  claude --settings '{
    "disableClaudeAiConnectors": true,
    "env": {
      "ANTHROPIC_BASE_URL": "https://opencode.ai/inference/go/anthropic",
      "ANTHROPIC_DEFAULT_OPUS_MODEL": "deepseek-v4.1-flash",
      "ANTHROPIC_DEFAULT_SONNET_MODEL": "deepseek-v4.1-flash",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL": "deepseek-v4.1-flash",
      "CLAUDE_CODE_MAX_CONTEXT_TOKENS": "1000000",
      "CLAUDE_CODE_AUTO_MODE_SERVER": "0"
    }
  }' --model deepseek-v4.1-flash "$@"
}

codex-go() {
  OPENCODE_API_KEY="$OPENCODE_GO_CODEX_KEY" \
  codex \
    -c 'model_providers.opencode-go={
      name = "OpenCode Go",
      base_url = "https://opencode.ai/inference/go/openai/v1",
      env_key = "OPENCODE_API_KEY",
      wire_api = "responses"
    }' \
    -c 'model_provider="opencode-go"' \
    -c 'model_reasoning_effort="high"' \
    -m deepseek-v4.1-flash \
    "$@"
}


# Added by Antigravity CLI installer
export PATH="/Users/khirayama/.local/bin:$PATH"
