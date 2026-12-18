#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="005"
SKILL_SLUG="ent-address-update-merger"
REPO_URL="https://github.com/vbc-official/ent-address-update-merger.git"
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
  printf '  - %s: %s\n' "Giấy chứng nhận ĐKDN hiện tại" "Mã số doanh nghiệp, địa chỉ trụ sở chính và danh sách chi nhánh/VPĐD/địa điểm kinh doanh hiện có."
  printf '  - %s: %s\n' "Tên đơn vị hành chính mới" "Tên phường/xã, tỉnh/thành phố mới chính thức theo Nghị quyết sắp xếp địa giới hành chính đã có hiệu lực."
  printf '  - %s: %s\n' "Danh sách giấy tờ liên quan" "Hóa đơn điện tử đang dùng, chữ ký số, con dấu (nếu có khắc địa chỉ hành chính cũ trên dấu) và giấy phép con."
  printf '  - %s: %s\n' "Thông tin Người đại diện" "Họ tên, CCCD và phương thức ký số nộp hồ sơ trực tuyến."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Thông báo cập nhật thông tin đăng ký doanh nghiệp do thay đổi địa giới hành chính."
  printf '%s\n' "2. [ ] Bảng đối chiếu địa chỉ cũ - địa chỉ mới cho trụ sở và các đơn vị phụ thuộc."
  printf '%s\n' "3. [ ] Checklist đồng bộ hóa đơn điện tử, chữ ký số, ngân hàng, BHXH và con dấu."
  printf '%s\n' "4. [ ] Danh mục giấy phép con cần điều chỉnh địa chỉ hành chính."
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
