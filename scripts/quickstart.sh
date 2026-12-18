#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="385"
SKILL_SLUG="agr-organic-agriculture-tcvn11041"
REPO_URL="https://github.com/vbc-official/agr-organic-agriculture-tcvn11041.git"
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
  printf '  - %s: %s\n' "Lịch sử sử dụng đất 3 năm gần nhất" "Thông tin canh tác trước đây (loại cây, phân bón hóa học, thuốc trừ cỏ/trừ sâu đã từng sử dụng)."
  printf '  - %s: %s\n' "Bản đồ ranh giới & các hộ xung quanh" "Sơ đồ thửa đất, hướng gió, hướng dòng chảy nước tưới và hoạt động sản xuất của các hộ giáp ranh."
  printf '  - %s: %s\n' "Nguồn giống & vật tư đầu vào" "Dự kiến nguồn giống hữu cơ/không biến đổi gen (Non-GMO), nguồn phân chuồng ủ hoai và chế phẩm sinh học."
  printf '  - %s: %s\n' "Kế hoạch luân canh & đa dạng sinh học" "Cơ cấu cây trồng luân canh, cây phân xanh (họ đậu) và biện pháp quản lý cỏ dại không dùng hóa chất."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Kế hoạch sản xuất hữu cơ (OSP) và Lộ trình chuyển đổi đất 24-36 tháng"
  printf '%s\n' "2. [ ] Sơ đồ thiết lập vùng đệm (Buffer Zone) và phương án ngăn ngừa nhiễm chéo nguồn nước"
  printf '%s\n' "3. [ ] Danh mục vật tư đầu vào được phép sử dụng theo Phụ lục TCVN 11041"
  printf '%s\n' "4. [ ] Checklist kiểm tra tuân thủ ghi nhãn sản phẩm hữu cơ theo Nghị định 109/2018/NĐ-CP"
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
