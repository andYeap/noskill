#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
PLUGIN_DST="${HOME}/.gemini/config/plugins/noskill"

TARGET_DIR="${HOME}/.gemini/config/skills"
MODE="symlink"
SKILLS_ONLY=0

usage() {
  cat <<'EOF'
Penggunaan: ./install.sh [opsi]

Memasang seluruh 45 skill dari paket noskill beserta aturan global
Bahasa Indonesia (mode hybrid) ke konfigurasi lokal kamu.

Opsi:
  --target <dir>   Folder tujuan skill (default: ~/.gemini/config/skills)
  --copy           Salin folder skill alih-alih membuat symlink
  --skills-only    Pasang skill saja tanpa memasang plugin aturan AGENTS.md
  -h, --help       Tampilkan bantuan ini
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      if [[ $# -lt 2 ]]; then
        echo "Error: --target membutuhkan path direktori." >&2
        exit 1
      fi
      TARGET_DIR="$2"
      shift 2
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    --skills-only)
      SKILLS_ONLY=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: opsi tidak dikenal: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! -d "${SKILLS_SRC}" ]]; then
  echo "Error: folder skills tidak ditemukan di ${SKILLS_SRC}" >&2
  exit 1
fi

mkdir -p "${TARGET_DIR}"

installed=0
skipped=0

for skill_path in "${SKILLS_SRC}"/*; do
  [[ -d "${skill_path}" && -f "${skill_path}/SKILL.md" ]] || continue
  skill_name="$(basename "${skill_path}")"
  dest="${TARGET_DIR}/${skill_name}"

  if [[ "${MODE}" == "symlink" ]]; then
    if [[ -e "${dest}" && ! -L "${dest}" ]]; then
      echo "Lewati ${skill_name}: sudah ada folder non-symlink di ${dest}"
      skipped=$((skipped + 1))
      continue
    fi
    ln -sfn "${skill_path}" "${dest}"
  else
    rm -rf "${dest}"
    cp -R "${skill_path}" "${dest}"
  fi
  installed=$((installed + 1))
done

rule_status="dilewati (--skills-only)"
if [[ "${SKILLS_ONLY}" -eq 0 ]]; then
  mkdir -p "${PLUGIN_DST}/rules"
  cp "${SCRIPT_DIR}/plugin.json" "${PLUGIN_DST}/plugin.json"
  cp "${SCRIPT_DIR}/rules/AGENTS.md" "${PLUGIN_DST}/rules/AGENTS.md"
  rule_status="terpasang di ${PLUGIN_DST}"
fi

echo "Selesai memasang noskill:"
echo "- Skill terpasang (${MODE}): ${installed} (tujuan: ${TARGET_DIR})"
if [[ "${skipped}" -gt 0 ]]; then
  echo "- Skill dilewati (non-symlink sudah ada): ${skipped}"
fi
echo "- Aturan global (rules/AGENTS.md): ${rule_status}"
