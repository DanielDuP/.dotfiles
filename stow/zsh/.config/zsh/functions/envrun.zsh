# Friendly names are configured in ~/.config/zsh/op-environments.local.
# Example: OP_ENVIRONMENTS+=(myapp 'your-environment-id')

# Usage: envrun <name> [--] <command> [args...]
envrun() {
  emulate -L zsh

  if (( $# < 2 )); then
    print -u2 -r -- 'Usage: envrun <name> [--] <command> [args...]'
    return 2
  fi

  local config_file="${XDG_CONFIG_HOME:-$HOME/.config}/zsh/op-environments.local"
  local -A OP_ENVIRONMENTS=()
  if [[ -f "$config_file" ]]; then
    source "$config_file" || return
  fi

  local env_name="$1"
  local env_id="${OP_ENVIRONMENTS[$env_name]}"
  if [[ -z "$env_id" ]]; then
    print -u2 -r -- "envrun: unknown environment '$env_name'. Add it to OP_ENVIRONMENTS in $config_file."
    if (( ${#OP_ENVIRONMENTS} )); then
      print -u2 -r -- 'Available environments:'
      print -u2 -rl -- "${(@ok)OP_ENVIRONMENTS}"
    else
      print -u2 -r -- 'No environments configured.'
    fi
    return 2
  fi

  shift
  [[ "$1" == -- ]] && shift
  if (( $# == 0 )); then
    print -u2 -r -- 'envrun: a command is required.'
    return 2
  fi

  command op run --environment "$env_id" -- "$@"
}
