#!/usr/bin/env bash
set -euo pipefail

src="$(dirname "$(realpath "$0")")/public/"
dest=/home/public/repos/seterlab/
units=/home/public/.config/systemd/user/

sudo rsync -a --delete --chown=public:public "$src" "$dest"
sudo -u public sh -c 'ln -sf "$1"systemd/* "$2"' sh "$dest" "$units"
sudo systemctl --user -M public@ daemon-reload
sudo systemctl --user -M public@ enable --now certbot-renew.timer
