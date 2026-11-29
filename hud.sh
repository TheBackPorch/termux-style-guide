# 22nd-century HUD prompt: [status] path (git-branch)
__hud_prompt() {
  local rc=$?
  local status_badge
  if [ "$rc" -eq 0 ]; then
    status_badge="\[\e[1;32m\]✓\[\e[0m\]"
  else
    status_badge="\[\e[1;31m\]✗ ${rc}\[\e[0m\]"
  fi

  local branch=""
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    branch=" \[\e[1;35m\]($(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null))\[\e[0m\]"
  fi

  PS1="\n${status_badge} \[\e[1;36m\]\w\[\e[0m\]${branch}\n\[\e[1;34m\]▸\[\e[0m\] "
}
PROMPT_COMMAND=__hud_prompt

# Quick read-only snapshot of current folder, git state, active theme, and APK status
pulse() {
  echo "=== TERMUX PULSE ==="
  echo "Dir:    $(pwd)"
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Repo:   $(basename "$(git rev-parse --show-toplevel)") ($(git branch --show-current 2>/dev/null || echo detached))"
    echo "Dirty:  $(git status --porcelain | wc -l | tr -d ' ') change(s)"
  else
    echo "Repo:   none in current directory"
  fi
  [ -f "$HOME/.termux/font.ttf" ] && echo "Font:   custom font.ttf active" || echo "Font:   default"
  [ -f "$HOME/.termux/colors.properties" ] && echo "Colors: custom colors.properties active" || echo "Colors: default"
  [ -f "/sdcard/Download/r36s-bridge.apk" ] && echo "APK:    /sdcard/Download/r36s-bridge.apk present" || echo "APK:    not in /sdcard/Download"
}
