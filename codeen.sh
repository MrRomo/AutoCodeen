codeen() {
  local script_path
  if [ -n "${ZSH_VERSION:-}" ]; then
    script_path="${(%):-%x}"
  else
    script_path="${BASH_SOURCE[0]}"
  fi
  local repo_dir
  repo_dir="$(cd "$(dirname "$script_path")" && pwd)"
  local claude_settings="$HOME/.claude/settings.json"
  local codeen_settings="$repo_dir/codeen.settings(claude).json"
  local default_settings="$repo_dir/claude.settings.json"

  local GREEN=$'\033[1;32m' YELLOW=$'\033[1;33m' RED=$'\033[1;31m' CYAN=$'\033[1;36m' RESET=$'\033[0m'

  if [[ ! -f "$codeen_settings" ]]; then
    printf "%s❌ Missing codeen settings file: %s%s\n" "$RED" "$codeen_settings" "$RESET"
    return 1
  fi
  if [[ ! -f "$default_settings" ]]; then
    printf "%s❌ Missing default settings file: %s%s\n" "$RED" "$default_settings" "$RESET"
    return 1
  fi

  (
    cd ~/.codeen || return 1
    [[ -x ./codeen-macos-aarch64 ]] || { printf "%s❌ Error: codeen binary not found%s\n" "$RED" "$RESET"; return 1; }

    # Restore the personal Claude settings no matter how codeen exits
    # (normal exit, error, or Ctrl+C).
    restore_settings() {
      cp "$default_settings" "$claude_settings"
      printf "%s🔙 Restored default Claude settings → %s%s\n" "$YELLOW" "$claude_settings" "$RESET"
    }
    trap restore_settings EXIT

    cp "$codeen_settings" "$claude_settings"
    printf "%s🚀 Codeen Claude settings applied → %s%s\n" "$GREEN" "$claude_settings" "$RESET"
    printf "%s▶️  Starting codeen...%s\n" "$CYAN" "$RESET"

    ./codeen-macos-aarch64 "${@:-start}"
  )
}
