#!/usr/bin/env python3
"""Python runner and input validator for agr-organic-agriculture-tcvn11041."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "385",
  "slug": "agr-organic-agriculture-tcvn11041",
  "title": "Chuẩn hóa quy trình sản xuất Nông nghiệp hữu cơ theo TCVN 11041",
  "description": "Hướng dẫn lộ trình chuyển đổi đất, thiết lập vùng đệm cách ly, quản lý dinh dưỡng và sâu bệnh bằng biện pháp sinh học, lập hồ sơ kiểm soát nội bộ để đạt chứng nhận Nông nghiệp hữu cơ Việt Nam theo TCVN 11041.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Lịch sử sử dụng đất 3 năm gần nhất",
      "detail": "Thông tin canh tác trước đây (loại cây, phân bón hóa học, thuốc trừ cỏ/trừ sâu đã từng sử dụng)."
    },
    {
      "field": "Bản đồ ranh giới & các hộ xung quanh",
      "detail": "Sơ đồ thửa đất, hướng gió, hướng dòng chảy nước tưới và hoạt động sản xuất của các hộ giáp ranh."
    },
    {
      "field": "Nguồn giống & vật tư đầu vào",
      "detail": "Dự kiến nguồn giống hữu cơ/không biến đổi gen (Non-GMO), nguồn phân chuồng ủ hoai và chế phẩm sinh học."
    },
    {
      "field": "Kế hoạch luân canh & đa dạng sinh học",
      "detail": "Cơ cấu cây trồng luân canh, cây phân xanh (họ đậu) và biện pháp quản lý cỏ dại không dùng hóa chất."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Đánh giá hiện trạng đất, nước và xác định thời gian chuyển đổi",
      "actions": [
        "Lấy mẫu đất và nước kiểm nghiệm kim loại nặng và dư lượng hóa chất bảo vệ thực vật tồn dư.",
        "Xác định thời gian chuyển đổi bắt buộc theo TCVN 11041: tối thiểu 24 tháng đối với cây hàng năm và 36 tháng đối với cây lâu năm trước khi thu hoạch vụ đầu tiên được gắn nhãn hữu cơ (có thể xem xét rút ngắn nếu chứng minh đất hoang hóa/không dùng hóa chất trên 3 năm)."
      ]
    },
    {
      "stepTitle": "Thiết lập vùng đệm (Buffer Zone) và ngăn ngừa nhiễm chéo",
      "actions": [
        "Trồng hàng rào cây xanh, đào mương ngăn hoặc để khoảng cách an toàn dọc theo ranh giới tiếp giáp với ruộng canh tác thông thường để chặn trôi dạt thuốc BVTV.",
        "Thu hoạch riêng vùng đệm như sản phẩm thông thường, tuyệt đối không gộp chung sản lượng vùng đệm vào sản lượng hữu cơ."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa đầu vào: Giống Non-GMO, phân hữu cơ và thuốc sinh học",
      "actions": [
        "Sử dụng giống hữu cơ (hoặc giống thông thường chưa xử lý hóa chất nếu không có giống hữu cơ và được tổ chức chứng nhận chấp thuận), nghiêm cấm sinh vật biến đổi gen (GMO).",
        "Xây dựng quy trình ủ phân chuồng đạt nhiệt độ tiêu diệt mầm bệnh (55-65 độ C trong thời gian quy định), không dùng phân bắc hoặc bùn thải công nghiệp."
      ]
    },
    {
      "stepTitle": "Xây dựng Kế hoạch quản lý hệ thống hữu cơ (OSP) và nhật ký tách biệt",
      "actions": [
        "Lập Kế hoạch sản xuất hữu cơ (Organic System Plan) mô tả chi tiết luân canh cây trồng, làm cỏ cơ học/che phủ, bảo vệ thiên địch.",
        "Thiết lập sổ sách theo dõi xuyên suốt từ đầu vào đến thu hoạch, đảm bảo làm sạch thiết bị/máy phun/kho chứa nếu sản xuất song song (Parallel Production)."
      ]
    },
    {
      "stepTitle": "Đăng ký đánh giá chứng nhận và kiểm soát ghi nhãn hữu cơ",
      "actions": [
        "Nộp hồ sơ tới Tổ chức chứng nhận hữu cơ được công nhận, trải qua đánh giá thực địa và kiểm tra mẫu ngẫu nhiên.",
        "Tuân thủ quy tắc ghi nhãn theo Nghị định 109/2018/NĐ-CP: chỉ được ghi '100% hữu cơ' hoặc 'Hữu cơ' (>= 95% thành phần hữu cơ), sản phẩm trong thời gian chuyển đổi chỉ được ghi 'Sản phẩm đang chuyển đổi sang hữu cơ'."
      ]
    }
  ],
  "rules": [
    "Thời gian chuyển đổi (Conversion Period) theo TCVN 11041-2: Cây hàng năm >= 24 tháng trước khi gieo trồng vụ hữu cơ đầu tiên (hoặc 12 tháng canh tác theo quy trình hữu cơ tính đến ngày thu hoạch tùy điều kiện đất sạch); Cây lâu năm >= 36 tháng trước lần thu hoạch hữu cơ đầu tiên.",
    "Quy tắc ghi nhãn Nghị định 109/2018/NĐ-CP: >= 95% thành phần khối lượng là hữu cơ mới được gắn nhãn 'Hữu cơ / Organic'; 70% đến < 95% chỉ được ghi 'Sản xuất từ thành phần hữu cơ'; < 70% chỉ được liệt kê ở bảng thành phần.",
    "Nguyên tắc Không Khoan Nhượng: Tuyệt đối không dùng phân bón hóa học tổng hợp, thuốc diệt cỏ, thuốc trừ sâu tổng hợp, chất kích thích tăng trưởng tổng hợp và GMO."
  ],
  "pitfalls": [
    "Dùng nước tưới từ kênh mương chung chảy qua ruộng lúa phun thuốc hóa học bên trên mà không có ao lắng/lọc sinh học hoặc kiểm soát.",
    "Mua phân hữu cơ công nghiệp trên thị trường nhưng không kiểm tra kỹ thành phần dẫn đến dính chất bổ sung hóa học bị cấm trong hữu cơ.",
    "Tự ý in chữ 'Organic / Hữu cơ' lên bao bì khi chưa có giấy chứng nhận của tổ chức được chỉ định (vi phạm Nghị định 109/2018/NĐ-CP)."
  ],
  "checklist": [
    "Kế hoạch sản xuất hữu cơ (OSP) và Lộ trình chuyển đổi đất 24-36 tháng",
    "Sơ đồ thiết lập vùng đệm (Buffer Zone) và phương án ngăn ngừa nhiễm chéo nguồn nước",
    "Danh mục vật tư đầu vào được phép sử dụng theo Phụ lục TCVN 11041",
    "Checklist kiểm tra tuân thủ ghi nhãn sản phẩm hữu cơ theo Nghị định 109/2018/NĐ-CP"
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
