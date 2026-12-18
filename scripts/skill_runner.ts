import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
