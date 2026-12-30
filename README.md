# OBS Studio Snap Per-App Audio (Linux + PipeWire)

Panduan dan skrip untuk merekam suara dari satu aplikasi tertentu saja di OBS Studio Snap (Linux/PipeWire) sambil tetap mendengarkan musik lain di speaker/headphone tanpa ikut masuk ke rekaman.

## Isi Repositori
- `install.sh` — Mengunduh plugin `obs-pipewire-audio-capture` v1.2.2 (untuk OBS 28–32) ke direktori OBS Snap, memasang konfigurasi sink permanen `RekamSaja`, dan memastikan `pavucontrol` tersedia.
- `uninstall.sh` — Menghapus plugin dan konfigurasi sink `RekamSaja`.
- `config/10-rekamsaja-sink.conf` — Konfigurasi drop-in PipeWire untuk membuat output virtual permanen `RekamSaja`.

## Instalasi
1. Tutup OBS Studio terlebih dahulu.
2. Beri izin eksekusi lalu jalankan skrip:
   chmod +x install.sh uninstall.sh
   ./install.sh
3. Verifikasi perangkat virtual sudah aktif:
   pactl list sinks short | grep RekamSaja

## Pengaturan di OBS Studio
1. Buka **Settings → Audio**, ubah **Desktop Audio** menjadi **Disabled**.
2. Pada panel **Sources**, klik **+** → **Application Audio Capture (PipeWire)**.
3. Biarkan **Capture Mode** pada `Single application` dan **Match Priority** pada `Match by executable name, fallback to app name`.
4. Pastikan **Capture all apps except selected** tidak dicentang.
5. Putar audio di aplikasi target terlebih dahulu (misalnya Firefox) agar muncul di PipeWire, lalu pilih aplikasi tersebut pada dropdown **Application** dan klik **OK**.

## Pisahkan Suara Tab Browser
- Plugin menyaring berdasarkan proses/aplikasi, sehingga semua tab di browser yang sama ikut masuk.
- Gunakan browser kedua (misalnya Firefox untuk aplikasi yang direkam dan Chrome untuk musik pribadi), atau bisukan tab lain lewat **Mute site**.

## Atur Volume Dengar Sendiri Tanpa Mengubah Rekaman
1. Buka `pavucontrol` lalu masuk ke tab **Playback**.
2. Arahkan output aplikasi yang direkam ke **RekamSaja**, sementara aplikasi musik tetap ke speaker/headphone utama.
3. Suara aplikasi target tetap masuk penuh ke rekaman OBS lewat **Application Audio Capture (PipeWire)** tanpa mengganggu volume musik di telinga.
4. Jika masih ingin mendengar suara aplikasi target secara pelan, buka **Advanced Audio Properties** di OBS dan aktifkan **Audio Monitoring**.

## Menghapus Konfigurasi
Jalankan `./uninstall.sh` untuk menghapus plugin dan sink virtual `RekamSaja`.

