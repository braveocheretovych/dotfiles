#!/bin/bash
git config --global commit.gpgsign true
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
echo 'if [ -z "$SSH_AUTH_SOCK" ]; then eval "$(ssh-agent -s)" > /dev/null 2>&1; ssh-add ~/.ssh/id_ed25519 > /dev/null 2>&1; fi' >> ~/.bashrc
