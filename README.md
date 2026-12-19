# dotfiles
Nova máquina (Linux/WSL/macOS):
1. `git clone git@github.com:paulohsilvavieira/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh`
2. `~/dotfiles/scripts/restore-secrets.sh /caminho/secrets-AAAAMMDD.tar.gpg` (chaves GPG/SSH/.jks)
3. `gh auth login`

Atualizar o backup de segredos: `scripts/backup-secrets.sh` (nunca commitar o `.tar.gpg` aqui).
