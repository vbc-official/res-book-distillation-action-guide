#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="470"
SKILL_SLUG="res-book-distillation-action-guide"
REPO_URL="https://github.com/vbc-official/res-book-distillation-action-guide.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Book Title & Author" "Exact book title, author, and publication year/domain."
  printf '  - %s: %s\n' "Source Material" "Book notes, highlights, chapter outline, or specific sections provided by the user."
  printf '  - %s: %s\n' "Reader Goal" "Why the user is reading it (e.g., leadership habits, system design, investing, personal productivity)."
  printf '  - %s: %s\n' "Desired Output Depth" "1-page executive brief vs. comprehensive playbook with checklists."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 2-3 sentence core thesis and author context note."
  printf '%s\n' "2. [ ] 4-8 extracted mental models with mechanisms and boundary conditions."
  printf '%s\n' "3. [ ] Evidence quality audit separating data from anecdotes."
  printf '%s\n' "4. [ ] Concrete 'If-Then' operating rules and immediate action experiment."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
