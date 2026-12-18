#!/usr/bin/env python3
"""Python runner and input validator for ent-address-update-merger."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "005",
  "slug": "ent-address-update-merger",
  "title": "Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính",
  "description": "Hướng dẫn doanh nghiệp rà soát và thực hiện thủ tục cập nhật thông tin địa chỉ trụ sở chính, chi nhánh, văn phòng đại diện trên Giấy chứng nhận ĐKDN khi có nghị quyết sáp nhập tỉnh, huyện, xã.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Giấy chứng nhận ĐKDN hiện tại",
      "detail": "Mã số doanh nghiệp, địa chỉ trụ sở chính và danh sách chi nhánh/VPĐD/địa điểm kinh doanh hiện có."
    },
    {
      "field": "Tên đơn vị hành chính mới",
      "detail": "Tên phường/xã, tỉnh/thành phố mới chính thức theo Nghị quyết sắp xếp địa giới hành chính đã có hiệu lực."
    },
    {
      "field": "Danh sách giấy tờ liên quan",
      "detail": "Hóa đơn điện tử đang dùng, chữ ký số, con dấu (nếu có khắc địa chỉ hành chính cũ trên dấu) và giấy phép con."
    },
    {
      "field": "Thông tin Người đại diện",
      "detail": "Họ tên, CCCD và phương thức ký số nộp hồ sơ trực tuyến."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Đối chiếu địa chỉ cũ và đơn vị hành chính mới",
      "actions": [
        "Xác định chính xác tên phường/xã, tỉnh/thành phố mới tương ứng với địa chỉ cũ theo Nghị quyết có hiệu lực.",
        "Kiểm tra xem việc thay đổi có làm thay đổi cơ quan thuế quản lý trực tiếp hay chỉ cập nhật tên hành chính."
      ]
    },
    {
      "stepTitle": "Soạn hồ sơ thông báo cập nhật địa chỉ",
      "actions": [
        "Lập Thông báo thay đổi/cập nhật nội dung đăng ký doanh nghiệp (mục cập nhật địa chỉ do thay đổi địa giới hành chính).",
        "Chuẩn bị quyết định/biên bản họp nội bộ (nếu cần lưu hồ sơ nội bộ) và văn bản ủy quyền nộp hồ sơ."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ tại Phòng Đăng ký kinh doanh",
      "actions": [
        "Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp (lưu ý miễn lệ phí đăng ký thay đổi nếu thuộc trường hợp thay đổi do địa giới hành chính theo quy định).",
        "Nhận Giấy chứng nhận ĐKDN mới với địa chỉ hành chính đã cập nhật."
      ]
    },
    {
      "stepTitle": "Đồng bộ con dấu, hóa đơn điện tử và cơ quan thuế",
      "actions": [
        "Kiểm tra con dấu pháp nhân: nếu con dấu có ghi tên quận/huyện/tỉnh cũ, thực hiện khắc lại dấu mới theo quy chế công ty.",
        "Cập nhật địa chỉ mới trên phần mềm hóa đơn điện tử (nộp mẫu 01/ĐKTĐ-HĐĐT nếu cần theo hướng dẫn thuế) và thông báo cập nhật cho ngân hàng, BHXH."
      ]
    },
    {
      "stepTitle": "Cập nhật các giấy phép con và đơn vị phụ thuộc",
      "actions": [
        "Thực hiện thủ tục cập nhật tương ứng cho Chi nhánh, Văn phòng đại diện, Địa điểm kinh doanh nằm trong vùng sáp nhập.",
        "Rà soát và cập nhật địa chỉ trên các giấy phép chuyên ngành (ATTP, PCCC, Giấy phép bán lẻ, Giấy chứng nhận đầu tư IRC)."
      ]
    }
  ],
  "rules": [
    "Phân biệt hai trường hợp: Cập nhật địa chỉ do thay đổi địa giới hành chính (vị trí vật lý không đổi) khác với Chuyển địa chỉ trụ sở sang địa điểm vật lý mới.",
    "Giá trị pháp lý của Giấy chứng nhận ĐKDN cũ: Doanh nghiệp tiếp tục được sử dụng Giấy chứng nhận ĐKDN hiện có cho đến khi thực hiện thủ tục cập nhật hoặc kết hợp cập nhật khi thay đổi nội dung khác (trừ trường hợp pháp luật chuyên ngành yêu cầu đồng bộ ngay).",
    "Hóa đơn điện tử phải thể hiện đúng địa chỉ đã đồng bộ với hệ thống của Cơ quan Thuế tại thời điểm xuất hóa đơn."
  ],
  "pitfalls": [
    "Chọn nhầm thủ tục 'Chuyển địa chỉ trụ sở' dẫn đến phải làm thủ tục chốt thuế chuyển quận/tỉnh không cần thiết.",
    "Cập nhật trên ĐKKD nhưng quên cập nhật trên hệ thống hóa đơn điện tử, gây sai lệch thông tin hóa đơn đầu ra cho khách hàng.",
    "Quên khắc lại con dấu khi mặt dấu cũ có khắc tên đơn vị hành chính đã bị giải thể/sáp nhập."
  ],
  "checklist": [
    "Thông báo cập nhật thông tin đăng ký doanh nghiệp do thay đổi địa giới hành chính.",
    "Bảng đối chiếu địa chỉ cũ - địa chỉ mới cho trụ sở và các đơn vị phụ thuộc.",
    "Checklist đồng bộ hóa đơn điện tử, chữ ký số, ngân hàng, BHXH và con dấu.",
    "Danh mục giấy phép con cần điều chỉnh địa chỉ hành chính."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
