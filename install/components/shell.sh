# shellcheck shell=bash
# install/components/shell.sh: every new terminal finds the course programs (sourced by bin/sgtl-install).
#
# Adds one marked block to the end of ~/.bashrc. It puts the course environment's bin folder first on PATH, so gh,
# a recent git, jupyter and python work in every new terminal, without typing the long export line each day. Some
# servers have a very old git of their own (version 1.8 from 2013); the course's git is recent. Runs once: a second
# run finds the block and changes nothing. To undo: delete the lines between the two marker lines in ~/.bashrc.
# Uses the helpers of bin/sgtl-install (say, step, warn, die) and its variables (APPLY, SGTL_HOME).
#
# Copyright (c) 2026 Minseong Seo (SGTL, Seoul National University). MIT License.

SHELL_MARK_BEGIN="# >>> SGTL tutorial (bin/sgtl-install shell) >>>"
SHELL_MARK_END="# <<< SGTL tutorial <<<"

component_shell_summary() {
  printf '%s' 'one block in ~/.bashrc, so every new terminal finds the course programs (gh, git, jupyter)'
}

# shell_block ENV_BIN: the lines written to ~/.bashrc. $PATH stays literal; ENV_BIN is written as given.
shell_block() {
  local bin="$1"
  printf '%s\n' "$SHELL_MARK_BEGIN"
  printf '%s\n' "# The course programs (gh, git, jupyter, python) first on PATH. Delete these lines to undo."
  printf 'if [ -d %q ]; then\n' "$bin"
  printf '  case ":$PATH:" in *:%q:*) ;; *) export PATH=%q:"$PATH" ;; esac\n' "$bin" "$bin"
  printf '%s\n' "fi"
  printf '%s\n' "$SHELL_MARK_END"
}

component_shell_run() {
  local rc="${HOME:?HOME is not set}/.bashrc" bin
  step "Terminal start-up file ~/.bashrc"
  bin="${SGTL_ENV:-$SGTL_HOME/envs/sgtl}/bin"
  if [[ ! -x "$bin/python" ]]; then
    if [[ $APPLY -eq 1 ]]; then
      die "The course environment is not installed yet. Run first:  bin/sgtl-install env --apply"
    fi
    warn "The course environment is not installed yet ($bin). Install it first:  bin/sgtl-install env --apply"
  fi
  if [[ -f "$rc" ]] && grep -qF "$SHELL_MARK_BEGIN" "$rc"; then
    say "~/.bashrc already has the SGTL block. Nothing to do."
    return 0
  fi
  say "These lines go to the end of $rc:"
  shell_block "$bin" | sed 's/^/    /'
  if [[ -f "$HOME/.bash_profile" ]] && ! grep -qE '\.bashrc' "$HOME/.bash_profile"; then
    warn "Your ~/.bash_profile does not read ~/.bashrc, so a terminal opened with ssh may not see these lines."
    warn "Show this to your mentor. (~/.bash_profile 이 ~/.bashrc 를 읽지 않습니다. 멘토에게 보여 주세요.)"
  fi
  if [[ $APPLY -eq 1 ]]; then
    { printf '\n'; shell_block "$bin"; } >>"$rc"
    say "Done. Run  source ~/.bashrc  now, or open a new terminal. Then  which gh  prints $bin/gh."
    say "(완료. 지금 source ~/.bashrc 를 실행하거나 새 터미널을 여세요. 그러면 which gh 가 $bin/gh 를 보여 줍니다.)"
  else
    say "[dry-run] ~/.bashrc is not changed."
  fi
}
