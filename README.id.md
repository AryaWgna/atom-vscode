<div align="center">

<p align="center">
  <a href="README.md">🇬🇧 English</a> · <strong>🇮🇩 Bahasa Indonesia</strong>
</p>

<img src="site/og-image.png" alt="Atom: maskot pixel untuk Google Antigravity, app dan CLI" width="760">

# Atom - maskot prompt-bar untuk Antigravity (Edisi VS Code Extension)

<p align="center">
  <a href="https://github.com/Arnav8452/atom"><img src="https://img.shields.io/badge/Upstream-Arnav8452%2Fatom-28baf8?logo=github" alt="Upstream Arnav8452/atom" height="20"></a>
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="Lisensi: MIT" height="20">
  <img src="https://github.com/AryaWgna/atom-vscode/actions/workflows/ci.yml/badge.svg" alt="CI" height="20">
  <img src="https://img.shields.io/badge/Python-3%20stdlib--only-3776AB?logo=python&logoColor=white" alt="Python 3 stdlib" height="20">
  <img src="https://img.shields.io/badge/OS-Linux%20%7C%20macOS%20%7C%20Windows-lightgrey" alt="Platform" height="20">
</p>

<br>

<img src="assets/readme_showcase.gif" alt="Showcase skin Atom Lab: tirai menutup lalu Atom muncul kembali sebagai Atom V2, Cozy Chibi, dan outfit Orchestrator" width="760">

<br>
<br>

<p align="center">Teman pixel mungil tanpa dependensi eksternal yang nangkring di atas kotak prompt pada <strong>Antigravity VS Code Extension</strong>, <strong>aplikasi desktop Antigravity</strong>, dan <strong>Antigravity CLI (<code>agy</code>)</strong>, lalu bereaksi secara real-time mengikuti aktivitas AI agent kamu.</p>

<p align="center">Kalau Atom bikin kamu senyum, yuk kasih ⭐ ke proyek aslinya di <a href="https://github.com/Arnav8452/atom">Arnav8452/atom</a>!</p>

</div>

> [!NOTE]
> **Fork & Kredit:** Repositori ini ([AryaWgna/atom-vscode](https://github.com/AryaWgna/atom-vscode)) adalah fork open-source dari **[Arnav8452/atom](https://github.com/Arnav8452/atom)** ([arnav8452.github.io/atom](https://arnav8452.github.io/atom/)) karya **[Arnav8452](https://github.com/Arnav8452)** bersama komunitas **[r/google_antigravity](https://www.reddit.com/r/google_antigravity/)** (termasuk [Omkar Joshi](https://github.com/OmkarJ212), [the-kringel](https://github.com/the-kringel), [Rohan Gadakh](https://github.com/rohangadakh), dan seluruh pencetus skin aslinya). Seluruh kredit atas karya seni, animasi, skin, hooks, dan arsitektur inti Atom sepenuhnya milik pembuat aslinya.
>
> **Yang ditambahkan di fork ini untuk pengguna VS Code Extension:**
> - **Dukungan Antigravity VS Code Extension (`google.google-antigravity`):** Memperluas deteksi & penempelan target CDP di `atom_launch.py` ke target `iframe` dan `webview` khusus localhost (`127.0.0.1` / `localhost`), sehingga Atom bisa menempel langsung di atas kotak chat panel Antigravity di dalam VS Code.
> - **Deteksi otomatis `Code.exe` di Windows:** Jika aplikasi desktop standalone `Antigravity.exe` tidak terpasang, launcher & installer otomatis beralih ke Microsoft VS Code (`Code.exe`) dan membuat shortcut **`Visual Studio Code (Atom)`** dengan ikon resmi VS Code (tetap 100% kompatibel dengan Antigravity Desktop dan `agy` CLI).
> - **Opsi instalasi Start Menu saja:** Jalankan `install.ps1` dengan `-NoDesktopShortcut` (atau `ATOM_NO_DESKTOP_SHORTCUT=1`) agar tidak menambah shortcut di Desktop.

**Baru: pilihan skin!** Klik kanan pada Atom untuk membuka **Atom Lab** dan jelajahi berbagai skin :D (Atom V2, Cozy Chibi, base qt., Nobility Outfits, Atomic Neon Cat, The Mad Scientist). Ingin membuat skin sendiri? Lihat [MAKING_SKINS.md](MAKING_SKINS.md).

**Baru: Atom untuk Antigravity CLI.** Atom juga tersedia di baris status `agy`, dalam mode bar 1 baris atau tampilan pixel Atom V2 besar yang bisa diganti dengan `atom-toggle`. Lihat [Atom untuk Antigravity CLI](#atom-untuk-antigravity-cli) dan panduan lengkap di [CLI.md](CLI.md).

- **19 state animasi:** Sprite sheet WebP lossless `150×120` hasil kode dengan crossfade 60fps `140 ms` dan minimum dwell `1.2 s` agar transisi antar-tool tetap halus dan tidak berkedip.
- **Mood bertahan selama satu giliran (`angry` & `sad`):** Kalimat frustrasi atau makian membuat Atom berubah warna merah/biru dengan alis miring `\ /` atau `/ \` di setiap animasi kerja sampai balasan selesai.
- **Tidur saat limit kuota & bangun otomatis:** Atom tertidur (`Zzz`) ketika model aktif mencapai limit 5 jam atau mingguan, lalu langsung bangun begitu kamu pindah model.
- **Kru Swarm:** Saat agent mendelegasikan tugas ke subagent atau swarm, Atom mengenakan outfit Orchestrator dan memanggil mini-Atom sesuai model tiap worker (dibuat oleh [Omkar Joshi](https://github.com/OmkarJ212)).
- **Ukuran responsif:** Menyesuaikan otomatis 9% dari lebar kotak prompt (`72–132 px`) dan mengikuti perubahan lebar sidebar secara otomatis.

<p align="center">
  <img src="assets/readme_swarm.gif" alt="Swarm membawa kru: Orchestrator Atom memanggil tiga mini-Atom dengan outfit hydrogen, neon, dan carbon" width="640">
</p>

<p align="center">
  <img src="site/art/quota-protest.gif" alt="Atom dengan alis marah memegang papan protes QUOTA RESET!" width="360"><br>
  <sub>Keseringan kena limit kuota.</sub>
</p>

### Kontrol Cepat

| Aksi | Fungsi |
| ---- | ------ |
| **Klik kiri** | Membuat Atom **joget (`dance`)** (saat sedang tenang dan tidak tidur) |
| **Klik kanan** | Membuka **Atom Lab** (ganti skin), slider ukuran **Main & Subagent** hingga `300%`, serta **Auto Skin** acak otomatis (default `60s`, bisa diatur `5s–5m`) |
| **`Alt + Klik`** | Memindahkan Atom antara sisi **kiri** dan **kanan** kotak prompt |
| **`Shift + Klik`** | Mengganti skin secara cepat (jika ada lebih dari satu skin di `assets/`) |

## Daftar Isi

- [Instalasi & Cara Pakai (VS Code Extension)](#instalasi--cara-pakai-vs-code-extension)
- [Instalasi (Aplikasi Desktop Antigravity)](#instalasi-aplikasi-desktop-antigravity)
- [Atom untuk Antigravity CLI](#atom-untuk-antigravity-cli)
- [Daftar State (19 animasi)](#daftar-state-19-animasi)
- [Cara Kerja](#cara-kerja)
- [Keamanan & Privasi](#keamanan--privasi)
- [Komunitas & Kredit](#komunitas--kredit)
- [Pengujian (Tests)](#pengujian-tests)

## Instalasi & Cara Pakai (VS Code Extension)

<p align="center">
  <img src="docs/vscode-chat.png" alt="Atom V2 nangkring di atas kotak prompt chatbot Antigravity di dalam Visual Studio Code" width="760"><br>
  <sub>Tampilan Atom V2 nangkring tepat di atas kotak ketik chatbot Antigravity di dalam Visual Studio Code.</sub>
</p>

**Kebutuhan runtime:** Python 3 saja (tanpa `pip install`; `git` opsional jika mengunduh lewat ZIP) + VS Code dengan ekstensi **Google Antigravity** (`google.google-antigravity`).

### Cara kerja di VS Code (Wajib dibaca)

Karena VS Code mengisolasi webview ekstensi di dalam `iframe` terpisah dan tidak menyediakan API resmi untuk menggambar overlay di atas kotak chat ekstensi lain, Atom menggunakan launcher ringan (`atom_launch.py`) tanpa menyentuh file asli VS Code:

1. **Berlaku global untuk semua proyek:** Hooks dipasang secara global di `~/.gemini/config/plugins/atom`, sehingga Atom aktif di semua folder/workspace yang kamu buka.
2. **Buka VS Code pertama kali lewat shortcut Atom:** Tutup **semua** jendela VS Code yang sedang terbuka (`File → Exit`), lalu jalankan **`Visual Studio Code (Atom)`** dari Start Menu *(tips: klik kanan → **Pin to taskbar**)*.
3. **Alur kerja normal setelah terbuka:** Selama sesi VS Code tersebut sudah berjalan, membuka proyek lewat *"Open with Code"*, `Ctrl+Shift+N`, atau `code <folder>` di terminal akan otomatis ikut ke sesi yang sama — Atom tetap muncul.
4. **Tidak memodifikasi VS Code asli:** File `Code.exe` maupun ekstensi Antigravity **tidak diubah sama sekali**. Jika kamu membuka shortcut VS Code biasa, VS Code berjalan normal tanpa Atom.

### Windows (PowerShell) — Instalasi 1 baris

**Start Menu saja (tanpa shortcut di Desktop):**

```powershell
$env:ATOM_NO_DESKTOP_SHORTCUT=1; irm https://raw.githubusercontent.com/AryaWgna/atom-vscode/main/install.ps1 | iex
```

**Start Menu + shortcut Desktop:**

```powershell
irm https://raw.githubusercontent.com/AryaWgna/atom-vscode/main/install.ps1 | iex
```

### Windows (PowerShell) — Dari Git clone

```powershell
git clone https://github.com/AryaWgna/atom-vscode.git
cd atom-vscode
.\install.ps1 -NoDesktopShortcut   # Start Menu saja (hapus flag jika ingin shortcut Desktop juga)
```

*(Jangan hapus folder hasil clone selama Atom dipakai, karena shortcut Start Menu menjalankan `pythonw.exe` pada `atom_launch.py` di dalam folder tersebut.)*

### macOS & Linux (VS Code Extension)

Arahkan `ANTIGRAVITY_BIN` ke binary Electron milik VS Code (bukan wrapper shell `code`) saat menjalankan `atom_launch.py`:

```bash
git clone https://github.com/AryaWgna/atom-vscode.git && cd atom-vscode
# macOS:
ANTIGRAVITY_BIN="/Applications/Visual Studio Code.app/Contents/MacOS/Electron" python3 atom_launch.py
# Linux (sesuaikan path jika dipasang via tarball/snap/flatpak):
ANTIGRAVITY_BIN="/usr/share/code/code" python3 atom_launch.py
```

`atom_launch.py` akan otomatis menautkan plugin hooks ke `~/.gemini/config/plugins/atom` saat dijalankan pertama kali.

---

## Instalasi (Aplikasi Desktop Antigravity)

Fork ini tetap 100% kompatibel dengan aplikasi desktop standalone **Antigravity** (`Antigravity.exe` otomatis diprioritaskan jika terpasang). Jika kamu hanya memakai aplikasi desktop standalone, kamu juga bisa memasang langsung dari repo aslinya di **[Arnav8452/atom](https://github.com/Arnav8452/atom)**.

> [!TIP]
> Pastikan Antigravity / VS Code sudah **ditutup penuh** sebelum membuka shortcut Atom — di **Windows/Linux** cek system tray dan tutup semua jendela, sedangkan di **macOS** tekan `Cmd+Q` (atau Quit dari Dock).

- **Windows:** Plugin `%USERPROFILE%\.gemini\config\plugins\atom` · Shortcut `Antigravity (Atom)` atau `Visual Studio Code (Atom)`
  - Perintah: `irm https://raw.githubusercontent.com/AryaWgna/atom-vscode/main/install.ps1 | iex`
- **Linux / macOS (Antigravity Desktop):**
  - Perintah: `curl -fsSL https://raw.githubusercontent.com/Arnav8452/atom/main/install.sh | bash`

**Variabel environment opsional:** `ATOM_REPO`, `ATOM_DIR`, `ATOM_HOME` (default `~/.antigravity-atom`), `ATOM_NO_DESKTOP_SHORTCUT`, `ANTIGRAVITY_BIN`, `ANTIGRAVITY_PLUGINS_DIR`.

### Update & Uninstall

- **Update:** jalankan ulang perintah instalasi, atau jalankan `git pull` di folder clone.
- **Tarik update skin/fitur baru dari repo asli:** `git pull upstream main` (dengan `upstream` mengarah ke `https://github.com/Arnav8452/atom.git`).
- **Uninstall (Windows):** `.\install.ps1 -Uninstall` (menghapus plugin global serta shortcut `Antigravity (Atom)` maupun `Visual Studio Code (Atom)`).
- **Uninstall (Linux/macOS):** `./install.sh --uninstall`

## Atom untuk Antigravity CLI

Atom juga bisa tampil di terminal **Antigravity CLI (`agy`)**, tepat di baris status bawah prompt dengan 2 tampilan (**Bar** 1 baris dan **Big** pixel Atom V2) yang bisa diganti lewat mode shell `!` lalu `atom-toggle`.

```bash
# 1. Pasang plugin & setup status line
agy plugin install https://github.com/Arnav8452/atom
python3 ~/.gemini/config/plugins/atom/atom_cli_setup.py

# 2. Jika Atom desktop/VS Code sudah terpasang, cukup jalankan baris kedua:
python3 ~/.gemini/config/plugins/atom/atom_cli_setup.py
```

Panduan lengkap CLI (opsi `--skin`, `--style`, `--color`, dan `--uninstall`) tersedia di **[CLI.md](CLI.md)**.

## Daftar State (19 animasi)

| State | Tipe | Kapan aktif | Visual |
| ----- | ---- | ----------- | ------ |
| `idle` | Base | `SessionStart`, `Stop` (fidget sekali setelah 7 detik diam) | melayang + beanie pelangi + elektron berwarna |
| `thinking` | Base | `PreInvocation` (model sedang berpikir) | biru langit + kaki terlipat + orbit tenang |
| `typing` | Base | `PreToolUse` untuk `write_file` / `edit_file` / patch / delete | laptop terbuka + animasi loading di atas kepala |
| `working` | Base | `PostToolUse`, `PostInvocation`, tool aktif lainnya | roda gigi pixel berputar + mata fokus |
| `exploring` | Base | `PreToolUse` untuk `read_file` / `grep` / `search_web` / browser | dokumen pixel + garis scan cyan |
| `running` | Base | `PreToolUse` untuk `run_command` / `bash` / `terminal` | terminal gelap dengan teks hijau berjalan |
| `delegating` | Base | `PreToolUse` untuk `invoke_subagent` / `swarm` / `run_workflow` | 3 mini-Atom mengorbit + kru Orchestrator |
| `asking` | Base | `PreToolUse` untuk `ask_question` | balon dialog dengan tanda `?` |
| `listening` | Client | User sedang mengetik di kotak prompt | tatapan fokus ke bawah mengarah ke prompt bar |
| `watching` | Base | `Stop` dengan `fullyIdle: false` atau menunggu swarm | mata memantau + radar ping |
| `closed` | Base | Tidak aktif 5 menit atau model mencapai limit kuota 5 jam / mingguan | redup + mata tertutup + `Zzz` |
| `dance` | Reaksi | Klik tubuh Atom | joget gembira + not musik |
| `done` | Reaksi | `Stop` (`NO_TOOL_CALL`) setelah giliran kerja selesai | lompatan selebrasi + mata `^ ^` + konfeti |
| `happy` | Reaksi | Pujian ("thanks", "perfect!", "nice work") | cahaya cyan cerah + hati naik |
| `sad` | Mood giliran | Hinaan ("idiot", "useless", "stupid", ...) | warna biru redup + mata miring `/ \` sampai balasan selesai |
| `angry` | Mood giliran | Umpatan/frustrasi ("wtf", "shut up", HURUF KAPITAL, ...) | warna merah + alis miring `\ /` sampai balasan selesai |
| `error` | Reaksi | `PostToolUse` error atau `Stop` (`ERROR`) | kaget + mata `X X` + tanda `!` |
| `canceled` | Reaksi | `Stop` (`USER_CANCELED`) | mata kaget `O O` |
| `tired` | Reaksi | `Stop` (`MAX_INVOCATIONS` / batas token) | lelah + tetes keringat |

### Mengetes state & galeri pratinjau lokal

```bash
# Buka galeri interaktif semua 19 state × Normal/Angry/Sad di browser
python3 tools/trigger_state.py --gallery

# Tes state secara live
python3 tools/trigger_state.py typing --mood angry
python3 tools/trigger_state.py --tour-all
```

## Cara Kerja

```mermaid
flowchart LR
    Agent["Antigravity Agent"] -- "hooks.json" --> Hook["atom_hook.py"]
    Hook -- "menulis" --> State["~/.antigravity-atom/*.json"]
    Launcher["atom_launch.py"] -- "menjalankan" --> App["Antigravity App / VS Code"]
    Launcher -- "DevTools CDP (page/iframe/webview)" --> Inject["atom_inject.js (Window Utama / Iframe VS Code)"]
    State -- "state + mood + limit" --> Inject
    State -- "state + mood + limit" --> Status["atom_status.py (status line agy)"]
```

- **Hooks (`plugin.json` + `hooks.json`):** Menjalankan `atom_hook.py` pada 6 event lifecycle (`SessionStart`, `PreInvocation`, `PreToolUse`, `PostToolUse`, `PostInvocation`, `Stop`), menulis file state JSON per percakapan, lalu membangunkan launcher lewat `notify.sock` (POSIX) atau loopback UDP `notify.port` (Windows).
- **Render di dalam aplikasi (`atom_launch.py` + `atom_inject.js`):** Menjalankan Antigravity atau VS Code (`Code.exe`) dengan `--remote-debugging-pipe` (tanpa membuka port TCP), menemukan target localhost (`page`, `iframe`, `webview`) di `127.0.0.1` / `localhost`, lalu menyuntikkan script `<40 KB` yang hanya aktif pada halaman dengan `[data-testid="agent-input-box"]`.

## Keamanan & Privasi

- **Tanpa panggilan jaringan / telemetri:** Atom 100% berjalan lokal tanpa mengirim data ke luar komputer kamu.
- **Injeksi khusus localhost:** `atom_launch.py` hanya menempel ke target `http(s)://127.0.0.1:<port>/` atau `http(s)://localhost:<port>/` melalui DevTools pipe tanpa membuka port TCP (`ATOM_WIN_DEVTOOLS=port` bersifat opsional dan khusus loopback).
- **Prompt tidak disimpan ke disk:** File state di `~/.antigravity-atom` tidak pernah menyimpan isi prompt mentah, email, maupun kredensial.
- **Hook terisolasi:** `atom_hook.py` berjalan dengan `python -S -I`, tidak pernah menulis output ke `stdout` saat `PreToolUse` agar izin tool Antigravity tidak terganggu, serta memiliki watchdog fail-open.

## Komunitas & Kredit

**Proyek asli:** Dibuat oleh **[Arnav8452](https://github.com/Arnav8452)** di **[Arnav8452/atom](https://github.com/Arnav8452/atom)** ([arnav8452.github.io/atom](https://arnav8452.github.io/atom/)).

**Fork VS Code Extension (`atom-vscode`):** Dikelola oleh **[AryaWgna](https://github.com/AryaWgna)** untuk menambahkan dukungan Antigravity VS Code Extension (`google.google-antigravity`), deteksi otomatis `Code.exe` di Windows, serta opsi shortcut Start Menu saja.

Atom digerakkan oleh komunitas [r/google_antigravity](https://www.reddit.com/r/google_antigravity/):

| Skin | Pencetus / Pembuat |
| ---- | ------------------ |
| Atom V2 (default) | [u/AaverageRed](https://www.reddit.com/user/AaverageRed/) |
| base qt. | [u/Mental-Armadillo3320](https://www.reddit.com/user/Mental-Armadillo3320/) |
| Cozy Chibi | [u/whimsicalgods](https://www.reddit.com/user/whimsicalgods/) |
| Nobility Outfits | [u/XXYZZYXZYX](https://www.reddit.com/user/XXYZZYXZYX/) ([Omkar Joshi](https://github.com/OmkarJ212)) |
| Atomic Neon Cat | [the-kringel](https://github.com/the-kringel) |
| The Mad Scientist | [Omkar Joshi](https://github.com/OmkarJ212) |

**Kontributor proyek asli:** [Rohan Gadakh](https://github.com/rohangadakh) · [Omkar Joshi](https://github.com/OmkarJ212) · [the-kringel](https://github.com/the-kringel) · [Darul Qutni](https://github.com/DarulQutni-Q) · [Lime](https://github.com/toxiclim3) · [u/Altruistic-Friend372](https://www.reddit.com/user/Altruistic-Friend372/) · [u/aalopaneer](https://www.reddit.com/r/google_antigravity/s/SxwERtnMvt)

## Pengujian (Tests)

```bash
python3 -m unittest discover -s tests -v
node --test tests/test_atom_inject.mjs
```

## Lisensi

Dirilis di bawah **Lisensi MIT** — lihat [LICENSE](LICENSE).
