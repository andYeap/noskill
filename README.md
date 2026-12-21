# noskill

Paket all-in-one berisi **45 skill AI coding & design agent** pilihan ditambah **1 aturan global Bahasa Indonesia (hybrid mode)** agar bisa dipasang ulang dengan satu perintah.

Isi paket ini menggabungkan workflow rekayasa dari `mattpocock/skills` (39 skill terbaru), alur desain dan mockup (`design-brief`, `ui-ux-pro-max`, `figcraft-mockup`, `impeccable`), pencarian dokumentasi terbaru (`find-docs`), filter kualitas & humanizer terpadu (`anti-slop`), serta aturan `rules/AGENTS.md` supaya percakapan dan dokumen proyek tetap memakai Bahasa Indonesia natural sambil mempertahankan istilah teknis dan nama command dalam bahasa Inggris.

## Instalasi Sekali Perintah

Pilih salah satu metode sesuai setup kamu:

### 1. Lewat `npx skills` (lintas agent)

```bash
npx skills add andYeap/noskill -g -y
```

### 2. Sebagai Antigravity Native Plugin (45 skill + `rules/AGENTS.md` sekaligus)

```bash
git clone https://github.com/andYeap/noskill.git ~/.gemini/config/plugins/noskill
```

### 3. Lewat `install.sh` (symlink atau copy ke folder skill)

```bash
git clone https://github.com/andYeap/noskill.git && cd noskill && ./install.sh
```

Opsi tambahan pada `install.sh`:

- `./install.sh --target ~/.agents/skills` untuk memasang ke folder skill lain.
- `./install.sh --copy` untuk menyalin folder alih-alih membuat symlink.
- `./install.sh --skills-only` jika tidak ingin memasang aturan global `rules/AGENTS.md`.
- `./install.sh --help` untuk melihat ringkasan opsi.

> **Catatan:** Jika memakai metode 1 (`npx skills add`), aturan `rules/AGENTS.md` tidak ikut aktif otomatis sebagai plugin. Untuk mengaktifkannya di Antigravity, salin `rules/AGENTS.md` ke plugin lokal atau gunakan metode 2 atau 3.

### 4. Instalasi di Claude CLI (Claude Code)

```bash
git clone https://github.com/andYeap/noskill.git && cd noskill && ./install.sh --claude
```

- Memasang 45 skill ke `~/.claude/skills` dan menyalin (atau menambahkan tanpa menimpa) `rules/AGENTS.md` ke `~/.claude/CLAUDE.md`.
- Untuk memasang di **Antigravity sekaligus Claude CLI**: `./install.sh --all`.
- Alternatif lewat `npx skills`:
  ```bash
  npx skills add andYeap/noskill -g -a claude-code -y
  cp rules/AGENTS.md ~/.claude/CLAUDE.md
  ```
- *(Opsional)* Jika ingin memakai `figcraft-mockup` dari Claude CLI, daftarkan MCP `figcraft` (ubah path root sesuai lokasi proyek kamu):
  ```bash
  claude mcp add --scope user figcraft -- ~/.local/bin/figcraft-cli mcp \
    --when-closed headless \
    --automation-read-root ~/Projects \
    --automation-write-root ~/Projects \
    --automation-read-root ~/Documents/ArtCraft/Agents/FigCraft \
    --automation-write-root ~/Documents/ArtCraft/Agents/FigCraft \
    --timeout 300
  ```

## Alur Kerja End-to-End

Urutan yang disarankan saat membangun aplikasi atau fitur dari nol:

```text
setup-matt-pocock-skills
  -> grill-with-docs + find-docs
  -> design-brief + ui-ux-pro-max
  -> figcraft-mockup (opsional, untuk merasakan UI kit & layar dulu)
  -> to-spec -> to-tickets
  -> wizard (hanya untuk setup kredensial/env manual)
  -> implement / implement-spec + tdd + anti-slop + code-review
  -> impeccable (polish visual) + pr + retro
```

Catatan integrasi antar skill:

- `design-brief` memanggil `ui-ux-pro-max/scripts/search.py` secara otomatis (**wajib bersyarat**) saat palet hex + font pairing final belum diberikan user, atau saat target stack didukung (misalnya `jetpack-compose`, `flutter`, `react-native`, `nextjs`, `react`, `vue`, `svelte`, `html-tailwind`, `shadcn`).
- `figcraft-mockup` membutuhkan desktop FigCraft atau `figcraft-cli` (dengan MCP `figcraft` aktif). Pada Linux Wayland/Hyprland dengan GPU hybrid Intel/NVIDIA, lihat bagian wrapper Mesa OpenGL di `skills/figcraft-mockup/FIGCRAFT-CRAFT.md`.
- `find-docs` memakai CLI `npx ctx7@latest` (Context7) untuk mengambil dokumentasi library terkini.
- Untuk **pindah agent atau lanjut di sesi baru** (misalnya saat kuota limit), gunakan **`handoff`** (merangkum sesi ke file `/tmp/...` untuk dibuka di Antigravity, Claude CLI, atau agent lain) atau **`claude-handoff`** (otomatis menjalankan background agent `claude --bg` dengan ringkasan sesi tersebut).

## Daftar Lengkap 45 Skill

### Design, Docs & Quality (6 skill)

| Skill | Fungsi |
| :--- | :--- |
| `anti-slop` | Filter kualitas UI, responsif mobile, aksesibilitas (`contrast-check.py`), humanizer Inggris & Indonesia (`metrik.py`), dan kebersihan komentar kode. |
| `design-brief` | Menentukan arah gaya visual, riset referensi web hemat token, kalibrasi token bersama `ui-ux-pro-max`, dan menulis kontrak `DESIGN.md`. |
| `figcraft-mockup` | Membangun, mengaudit, dan mengekspor UI kit serta mockup layar interaktif di FigCraft (mode `Live` atau `Headless`) lalu sinkron ke `DESIGN.md`. |
| `find-docs` | Mengambil dokumentasi API dan contoh kode terbaru untuk library/framework lewat Context7 (`ctx7`). |
| `impeccable` | Merancang ulang, mengaudit, memoles, menyederhanakan, dan mengoptimalkan antarmuka frontend. |
| `ui-ux-pro-max` | Basis pengetahuan UI/UX (style, palet, font pairing, aturan aksesibilitas, dan panduan stack seperti `jetpack-compose`, `flutter`, `react`, `nextjs`). |

### Engineering & Planning (`mattpocock/skills`)

| Skill | Fungsi |
| :--- | :--- |
| `ask-matt` | Router untuk memilih skill atau alur yang paling cocok dengan situasi kamu. |
| `code-review` | Review perubahan sejak commit/branch/tag tertentu dari sisi standar kode dan kesesuaian spec. |
| `codebase-design` | Kosakata dan prinsip desain `deep module` untuk memperbaiki antarmuka modul. |
| `diagnosing-bugs` | Loop diagnosis terstruktur untuk bug sulit dan regresi performa. |
| `domain-modeling` | Menyusun dan mempertajam model domain, `GLOSSARY.md`, serta ADR. |
| `git-guardrails-claude-code` | Memasang hook Claude Code untuk memblokir perintah git berbahaya (`push`, `reset --hard`, `clean`, dll.). |
| `grill-me` | Wawancara mendalam untuk mempertajam rencana atau desain. |
| `grill-with-docs` | Wawancara mendalam sekaligus menulis ADR dan glosarium saat diskusi berjalan. |
| `grilling` | Menguji asumsi rencana, keputusan, atau ide secara ketat. |
| `implement` | Mengimplementasikan pekerjaan berdasarkan spec atau daftar tiket. |
| `implement-spec` | Menjalankan implementasi kode dari hasil `/to-spec` dan `/to-tickets`. |
| `improve-codebase-architecture` | Memindai codebase untuk mencari peluang deepening, membuat laporan HTML, lalu membedahnya. |
| `migrate-to-shoehorn` | Memigrasikan file test dari type assertion `as` ke `@total-typescript/shoehorn`. |
| `pr` | Membantu menyusun deskripsi PR yang rapi dan jelas. |
| `prototype` | Membangun prototipe buang-pakai untuk menguji logika state atau rasa UI. |
| `research` | Menyelidiki topik dari sumber primer tepercaya dan menyimpan ringkasannya dalam Markdown. |
| `retro` | Melakukan retrospektif pada sesi coding. |
| `setup-matt-pocock-skills` | Konfigurasi awal repo untuk issue tracker, label triage, dan struktur dokumen domain. |
| `setup-ts-deep-modules` | Mengatur `dependency-cruiser` pada repo TypeScript agar setiap package menjadi deep module. |
| `software-factory` | Kosakata bersama untuk merancang software factory (task dan service pendukungnya). |
| `tdd` | Test-driven development (`red-green-refactor`) dan integration test. |
| `to-questionnaire` | Mengubah keputusan yang belum terjawab menjadi kuesioner terstruktur untuk pihak lain. |
| `to-spec` | Merangkum hasil percakapan menjadi spec dan menerbitkannya ke issue tracker. |
| `to-tickets` | Memecah rencana/spec menjadi tiket tracer-bullet lengkap dengan dependensi blocking. |
| `triage` | Mengelola issue dan PR eksternal melalui status triage (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`). |
| `wayfinder` | Merencanakan proyek besar lintas sesi sebagai peta tiket keputusan di issue tracker. |
| `wizard` | Membuat skrip bash interaktif untuk langkah manual yang hanya bisa dilakukan manusia. |

### Workflow, Writing & Productivity (`mattpocock/skills`)

| Skill | Fungsi |
| :--- | :--- |
| `claude-handoff` | Menyerahkan percakapan aktif ke background agent baru agar langsung melanjutkan pekerjaan. |
| `ea` | Asisten eksekutif yang mengingat konteks lintas tugas. |
| `handoff` | Merangkum percakapan saat ini menjadi dokumen handoff untuk agent lain. |
| `loop-me` | Wawancara untuk merancang spec workflow yang ingin dibangun di workspace. |
| `perfect-docs` | Kerangka dan audit dokumentasi library (quick start, learn, guides, reference). |
| `scaffold-exercises` | Membuat kerangka direktori latihan (problem, solution, explainer) yang lolos lint. |
| `teach` | Mengajarkan skill atau konsep baru secara bertahap di workspace kamu. |
| `wait-what` | Meminta penjelasan ulang pesan sebelumnya dengan bahasa yang jauh lebih sederhana. |
| `writing-beats` | Menyusun bahan mentah tulisan menjadi alur beat yang runtut. |
| `writing-for-agents` | Panduan menulis dokumen untuk agent (skill, `AGENTS.md`, `CLAUDE.md`). |
| `writing-fragments` | Menggali fragmen ide mentah sebelum masuk tahap struktur. |
| `writing-shape` | Membentuk bahan mentah menjadi artikel paragraf demi paragraf. |

## Aturan Global: `rules/AGENTS.md`

Mengatur agar agent:

- Selalu berkomunikasi dan menulis dokumen prosa dalam Bahasa Indonesia yang natural (sapaan "kamu", gaya santai dan jelas).
- Mempertahankan istilah teknis (`branch`, `PR`, `commit`, `diff`, `spec`, `TDD`, `refactor`, `seam`, `deep module`, `ADR`, `GLOSSARY.md`, `subagent`, `hook`, `CI`, `CLI`, `repo`), nama skill, label triage kanonikal, path file, command CLI, flag, dan identifier kode dalam bahasa Inggris.
- Menjelaskan ulang dalam bahasa sederhana saat `/wait-what` dipanggil.

## Kredit Upstream & Catatan Keamanan

Paket ini merangkum dan mengurasi karya dari proyek berikut (silakan cek lisensi di masing-masing repo upstream):

- [`mattpocock/skills`](https://github.com/mattpocock/skills) (39 skill workflow rekayasa & produktivitas)
- [`pbakaus/impeccable`](https://github.com/pbakaus/impeccable) (`impeccable`)
- [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (`ui-ux-pro-max`)
- [`upstash/context7`](https://github.com/upstash/context7) (`find-docs`)
- Skill `anti-slop` merupakan konsolidasi dari keluarga skill `antislop` (`antislop`, `antislop-code`, `antislop-copywriting`, `antislop-human`, `antislop-layoutmobile`, `antislop-ui`), `humanizer`, dan [`adhiprib/humanizer-indonesia`](https://github.com/adhiprib/humanizer-indonesia).
  - *Catatan transparansi:* saat instalasi awal dari upstream, `humanizer-indonesia` pernah ditandai **Snyk Med Risk (1 issue)** pada registry `skills.sh` (Gen: Safe, Socket: 0 alerts). Silakan tinjau detailnya di halaman upstream jika diperlukan sebelum menggunakan skrip bantuannya.
- Skill `design-brief` dan `figcraft-mockup` adalah skill kustom dalam paket ini.
