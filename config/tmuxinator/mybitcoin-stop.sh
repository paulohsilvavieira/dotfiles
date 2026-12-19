#!/usr/bin/env bash
# Para tudo do projeto mybitcoin: app, wallet-hub e exploradores (com fullnodes).
cd ~/Developer/ptech-sistemas/projects/mybitcoin-project || exit 1
(cd mybitcoin && docker compose stop) || true
(cd wallet-hub && BITCOIN_NETWORK_NAME=bitcoin-local-explorer_default docker compose stop) || true
(cd ethereum-local-explorer && make stop) || true
(cd bitcoin-local-explorer && make stop) || true
