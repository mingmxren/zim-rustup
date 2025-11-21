(( ${+commands[rustup]} || ${+commands[asdf]} && ${+functions[_direnv_hook]} )) && () {

  local command=${commands[rustup]:-"$(${commands[asdf]} which rustup 2> /dev/null)"}
  [[ -z $command ]] && return 1

  local compfile=$1/functions/_rustup
  if [[ ! -e $compfile || $compfile -ot $command ]]; then
    $command completions zsh >| $compfile
    print -u2 -PR "* Detected a new version 'rustup'. Regenerated completions."
  fi
} ${0:h}
