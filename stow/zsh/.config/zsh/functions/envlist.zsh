# List locally configured environment names, without fetching secrets.
envlist() {
  emulate -L zsh
  if (( $# )); then
    print -u2 -r -- 'Usage: envlist'
    return 2
  fi

  local config_file="${XDG_CONFIG_HOME:-$HOME/.config}/zsh/op-environments.local"
  local -A OP_ENVIRONMENTS=()
  if [[ -f "$config_file" ]]; then
    source "$config_file" || return
  fi
  if (( ${#OP_ENVIRONMENTS} == 0 )); then
    print -u2 -r -- "envlist: no environments configured in $config_file."
    return 0
  fi

  print -rl -- "${(@ok)OP_ENVIRONMENTS}"
}
