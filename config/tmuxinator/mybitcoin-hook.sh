#!/usr/bin/env bash
# Registra um hook global do tmux: ao fechar a sessão (kill-session, tmuxinator stop,
# último pane encerrado), roda mybitcoin-stop.sh. Índice fixo => idempotente.
tmux set-hook -g 'session-closed[42]' \
  "run-shell -b \"[ '#{hook_session_name}' = 'Ptech - MyBitcoin' ] && ~/.config/tmuxinator/mybitcoin-stop.sh\""
