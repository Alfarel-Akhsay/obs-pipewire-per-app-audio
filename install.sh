#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_VERSION="1.2.2"
ARCHIVE_NAME="linux-pipewire-audio-${PLUGIN_VERSION}.tar.gz"
DOWNLOAD_PATH="${HOME}/Downloads/${ARCHIVE_NAME}"
OBS_PLUGIN_DIR="${HOME}/snap/obs-studio/current/.config/obs-studio/plugins"
PIPEWIRE_CONF_DIR="${HOME}/.config/pipewire/pipewire.conf.d"

DOMAIN="github.com"
REPO_PATH="dimtpap/obs-pipewire-audio-capture/releases/download/${PLUGIN_VERSION}/${ARCHIVE_NAME}"

echo "[1/4] Mengunduh plugin obs-pipewire-audio-capture v${PLUGIN_VERSION}..."
mkdir -p "${HOME}/Downloads"
curl -fL -o "${DOWNLOAD_PATH}" "https://${DOMAIN}/${REPO_PATH}"

echo "[2/4] Mengekstrak plugin ke direktori OBS Studio Snap..."
mkdir -p "${OBS_PLUGIN_DIR}"
tar -xzf "${DOWNLOAD_PATH}" -C "${OBS_PLUGIN_DIR}/"

echo "[3/4] Memasang konfigurasi output virtual permanen RekamSaja..."
mkdir -p "${PIPEWIRE_CONF_DIR}"
cp "${SCRIPT_DIR}/config/10-rekamsaja-sink.conf" "${PIPEWIRE_CONF_DIR}/10-rekamsaja-sink.conf"
systemctl --user restart pipewire pipewire-pulse wireplumber

echo "[4/4] Memastikan pavucontrol terpasang..."
if ! command -v pavucontrol >/dev/null 2>&1; then
  sudo apt update && sudo apt install -y pavucontrol
fi

echo "Selesai. Cek sink dengan: pactl list sinks short | grep RekamSaja"

