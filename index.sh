[[ $- != *i* ]] && return

tilix_dir_dispatch() {
  [[ -n "$TILIX_DIR_EXECED" ]] && return

  base="$(basename "$PWD")"
  cmd="${TILIX_DIR_MAP[$base]}"

  if [[ -n "$cmd" ]]; then
    export TILIX_DIR_EXECED=1
    exec $cmd
  fi
}

source "$HOME/tilix/targets.conf"
