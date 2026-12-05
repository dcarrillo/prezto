#
# Opens an AI prompt when '?' is pressed at an empty shell prompt.
#

pmodload 'editor'

function _read_question {
  local question=''
  local -a agent_command

  vared -e -p 'AI> ' question || return
  [[ -n $question ]] || return 0

  if ! zstyle -a ':prezto:module:question' command agent_command; then
    agent_command=(opencode run --archived --agent plan --log-level none --model 'deepseek/deepseek-flash' --)
  fi

  if [[ -z ${agent_command[1]} ]]; then
    print -u2 'question: configure a non-empty command in :prezto:module:question'
    return 1
  fi

  "${agent_command[@]}" "$question"
}

function _question_command {
  if [[ $CONTEXT == start && -z $BUFFER ]]; then
    typeset -g _question_pending=1
    zle .accept-line
  else
    zle .self-insert
  fi
}

function _question_precmd {
  [[ ${_question_pending:-0} == 1 ]] || return 0
  unset _question_pending
  _read_question
  return 0
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _question_precmd

zle -N _question_command
bindkey '?' _question_command
