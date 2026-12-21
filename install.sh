#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
PLUGIN_DST="${HOME}/.gemini/config/plugins/noskill"
CLAUDE_DIR="${HOME}/.claude"
CLAUDE_RULE_DST="${CLAUDE_DIR}/CLAUDE.md"
RULE_MARKER="# Indonesian Language Output (Hybrid Skills Mode)"

TARGET_DIR=""
MODE="symlink"
SKILLS_ONLY=0
FOR_CLAUDE=0
FOR_ALL=0

usage() {
  cat <<'EOF'
Penggunaan: ./install.sh [opsi]

Memasang seluruh 45 skill dari paket noskill beserta aturan global
Bahasa Indonesia (mode hybrid) ke konfigurasi lokal kamu.

Opsi:
  --target <dir>   Folder tujuan skill (default: ~/.gemini/config/skills, atau
                   ~/.claude/skills jika --claude dipakai)
  --claude         Pasang untuk Claude CLI (~/.claude/skills + ~/.claude/CLAUDE.md)
  --all            Pasang untuk Antigravity dan Claude CLI sekaligus
  --copy           Salin folder skill alih-alih membuat symlink
  --skills-only    Pasang skill saja tanpa memasang aturan global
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
    --claude)
      FOR_CLAUDE=1
      shift
      ;;
    --all)
      FOR_ALL=1
      shift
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

if [[ "${FOR_ALL}" -eq 1 && -n "${TARGET_DIR}" ]]; then
  echo "Error: --target tidak bisa digabung dengan --all." >&2
  exit 1
fi

if [[ ! -d "${SKILLS_SRC}" ]]; then
  echo "Error: folder skills tidak ditemukan di ${SKILLS_SRC}" >&2
  exit 1
fi

install_skills_to() {
  local dest_dir="$1"
  local installed=0
  local skipped=0

  mkdir -p "${dest_dir}"

  for skill_path in "${SKILLS_SRC}"/*; do
    [[ -d "${skill_path}" && -f "${skill_path}/SKILL.md" ]] || continue
    local skill_name
    skill_name="$(basename "${skill_path}")"
    local dest="${dest_dir}/${skill_name}"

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

  echo "- Skill terpasang (${MODE}): ${installed} (tujuan: ${dest_dir})"
  if [[ "${skipped}" -gt 0 ]]; then
    echo "- Skill dilewati (non-symlink sudah ada): ${skipped}"
  fi
}

install_antigravity_rule() {
  if [[ "${SKILLS_ONLY}" -eq 1 ]]; then
    echo "- Aturan global Antigravity: dilewati (--skills-only)"
    return
  fi
  mkdir -p "${PLUGIN_DST}/rules"
  cp "${SCRIPT_DIR}/plugin.json" "${PLUGIN_DST}/plugin.json"
  cp "${SCRIPT_DIR}/rules/AGENTS.md" "${PLUGIN_DST}/rules/AGENTS.md"
  echo "- Aturan global Antigravity: terpasang di ${PLUGIN_DST}"
}

install_claude_rule() {
  if [[ "${SKILLS_ONLY}" -eq 1 ]]; then
    echo "- Aturan global Claude CLI: dilewati (--skills-only)"
    return
  fi
  mkdir -p "${CLAUDE_DIR}"
  if [[ ! -f "${CLAUDE_RULE_DST}" ]]; then
    cp "${SCRIPT_DIR}/rules/AGENTS.md" "${CLAUDE_RULE_DST}"
    echo "- Aturan global Claude CLI: terpasang di ${CLAUDE_RULE_DST}"
  elif grep -qF "${RULE_MARKER}" "${CLAUDE_RULE_DST}"; then
    echo "- Aturan global Claude CLI: sudah ada di ${CLAUDE_RULE_DST}"
  else
    {
      printf '\n---\n\n'
      cat "${SCRIPT_DIR}/rules/AGENTS.md"
    } >> "${CLAUDE_RULE_DST}"
    echo "- Aturan global Claude CLI: ditambahkan ke ${CLAUDE_RULE_DST}"
  fi
}

warn_claude_humanizer() {
  if [[ -e "${CLAUDE_DIR}/skills/humanizer" || -L "${CLAUDE_DIR}/skills/humanizer" ]]; then
    echo "- Catatan: ditemukan ${CLAUDE_DIR}/skills/humanizer. Fungsinya sudah dilebur ke anti-slop, jadi aman dihapus agar tidak tumpang tindih."
  fi
}

echo "Selesai memasang noskill:"

if [[ "${FOR_ALL}" -eq 1 ]]; then
  echo "[Antigravity]"
  install_skills_to "${HOME}/.gemini/config/skills"
  install_antigravity_rule
  echo "[Claude CLI]"
  install_skills_to "${CLAUDE_DIR}/skills"
  install_claude_rule
  warn_claude_humanizer
elif [[ "${FOR_CLAUDE}" -eq 1 ]]; then
  claude_target="${TARGET_DIR:-${CLAUDE_DIR}/skills}"
  install_skills_to "${claude_target}"
  install_claude_rule
  warn_claude_humanizer
else
  ag_target="${TARGET_DIR:-${HOME}/.gemini/config/skills}"
  install_skills_to "${ag_target}"
  install_antigravity_rule
fi
