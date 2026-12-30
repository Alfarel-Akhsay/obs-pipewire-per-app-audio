#!/usr/bin/env bash
set -euo pipefail

rm -rf "${HOME}/snap/obs-studio/current/.config/obs-studio/plugins/linux-pipewire-audio"
rm -f "${HOME}/.config/pipewire/pipewire.conf.d/10-rekamsaja-sink.conf"
systemctl --user restart pipewire pipewire-pulse wireplumber

echo "Plugin dan output virtual RekamSaja sudah dihapus."

