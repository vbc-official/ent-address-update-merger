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
