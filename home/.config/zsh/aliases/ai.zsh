# Claude Code, per model. The [1m] suffix selects the 1M-token context
# variant; haiku has no 1m variant, so it's plain.
if command -v claude >/dev/null 2>&1; then
  # Every interactive session starts with Remote Control. --rc goes last: it
  # takes an optional session name, so up front it would swallow a prompt.
  # Subcommands reject it and -p has no session, so those skip it.
  # ponytail: hardcoded subcommand list, re-sync from `claude --help` when one is added.
  claude() {
    if [[ ${1-} == (agents|attach|auth|auto-mode|doctor|gateway|import|install|logs|mcp|plugin|plugins|purge|respawn|rm|setup-token|stop|kill|ultrareview|update|upgrade) ]] ||
       (( ${@[(I)(-p|--print)]} )); then
      command claude "$@"
    else
      command claude "$@" --rc
    fi
  }
  alias op='claude --model "opus[1m]"'
  alias opus='claude --model "opus[1m]"'
  alias sonnet='claude --model "sonnet[1m]"'
  alias haiku='claude --model haiku'
fi

# Agent CLIs, named <cli><model>: c* is Claude Code, x* is Codex.
#   c   opus        x   codex 5.5
#   co  opus
#   cs  sonnet      xs  codex sol 5.6
#   ch  haiku       xt  codex terra
#                   xl  codex luna
# A leading effort flag skips the picker: -l low, -m medium, -h high, -x xhigh,
# -X max. Without one, gum asks with high preselected. Remaining arguments pass
# straight through.
_ai() {
  emulate -L zsh
  local cli=$1 model=$2 effort
  shift 2
  case ${1-} in
    -l) effort=low;    shift ;;
    -m) effort=medium; shift ;;
    -h) effort=high;   shift ;;
    -x) effort=xhigh;  shift ;;
    -X) effort=max;    shift ;;
    *)  effort=$(gum choose --header="$model effort" --selected=high low medium high xhigh max) || return ;;
  esac
  [[ -n $effort ]] || return
  if [[ $cli == claude ]]; then
    claude --model $model --effort $effort "$@"
  else
    codex -m $model -c model_reasoning_effort="$effort" "$@"
  fi
}
if command -v claude >/dev/null 2>&1 && command -v gum >/dev/null 2>&1; then
  alias c='_ai claude "opus[1m]"'    # opus is the default, so plain `c` gets it
  alias co='_ai claude "opus[1m]"'
  alias cs='_ai claude "sonnet[1m]"'
  alias ch='_ai claude haiku'
fi
if command -v codex >/dev/null 2>&1 && command -v gum >/dev/null 2>&1; then
  # Full slugs — codex passes -m straight to the API, which 400s on short names.
  alias x='_ai codex gpt-5.5'
  alias xs='_ai codex gpt-5.6-sol'
  alias xt='_ai codex gpt-5.6-terra'
  alias xl='_ai codex gpt-5.6-luna'
fi


# Pi on openscale.so: its own profile (settings, models, sessions) under
# ~/.pi/openscale/agent, key from $OPENSCALE_API_KEY in ~/.zshrc.local.
if command -v pi >/dev/null 2>&1; then
  alias psi='pi --agent-dir ~/.pi/openscale/agent'
fi
