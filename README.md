# dotfiles
Nova máquina (Linux/WSL/macOS):
1. `git clone git@github.com:paulohsilvavieira/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh`
2. `~/dotfiles/scripts/restore-secrets.sh /caminho/secrets-AAAAMMDD.tar.gpg` (chaves GPG/SSH/.jks)
3. `gh auth login`

Atualizar o backup de segredos: `scripts/backup-secrets.sh` (nunca commitar o `.tar.gpg` aqui).

Fonte: **MesloLGS Nerd Font** (instalada pelo install.sh). No VS Code use exatamente `MesloLGS Nerd Font` em `terminal.integrated.fontFamily` e reinicie o app.
