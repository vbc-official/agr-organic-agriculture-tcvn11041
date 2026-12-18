<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-organic-agriculture-tcvn11041.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-organic-agriculture-tcvn11041'
)

$ErrorActionPreference = 'Stop'
$SkillId = '385'
$SkillSlug = 'agr-organic-agriculture-tcvn11041'
$RepoUrl = 'https://github.com/vbc-official/agr-organic-agriculture-tcvn11041.git'

$RequiredInputs = @(
    @{ Field = 'Lịch sử sử dụng đất 3 năm gần nhất'; Detail = 'Thông tin canh tác trước đây (loại cây, phân bón hóa học, thuốc trừ cỏ/trừ sâu đã từng sử dụng).' },
    @{ Field = 'Bản đồ ranh giới & các hộ xung quanh'; Detail = 'Sơ đồ thửa đất, hướng gió, hướng dòng chảy nước tưới và hoạt động sản xuất của các hộ giáp ranh.' },
    @{ Field = 'Nguồn giống & vật tư đầu vào'; Detail = 'Dự kiến nguồn giống hữu cơ/không biến đổi gen (Non-GMO), nguồn phân chuồng ủ hoai và chế phẩm sinh học.' },
    @{ Field = 'Kế hoạch luân canh & đa dạng sinh học'; Detail = 'Cơ cấu cây trồng luân canh, cây phân xanh (họ đậu) và biện pháp quản lý cỏ dại không dùng hóa chất.' }
)
$Checklist = @(
    'Kế hoạch sản xuất hữu cơ (OSP) và Lộ trình chuyển đổi đất 24-36 tháng',
    'Sơ đồ thiết lập vùng đệm (Buffer Zone) và phương án ngăn ngừa nhiễm chéo nguồn nước',
    'Danh mục vật tư đầu vào được phép sử dụng theo Phụ lục TCVN 11041',
    'Checklist kiểm tra tuân thủ ghi nhãn sản phẩm hữu cơ theo Nghị định 109/2018/NĐ-CP'
)

$WorkflowSteps = @(
    @{ Step = 'Đánh giá hiện trạng đất, nước và xác định thời gian chuyển đổi'; Actions = @('Lấy mẫu đất và nước kiểm nghiệm kim loại nặng và dư lượng hóa chất bảo vệ thực vật tồn dư.', 'Xác định thời gian chuyển đổi bắt buộc theo TCVN 11041: tối thiểu 24 tháng đối với cây hàng năm và 36 tháng đối với cây lâu năm trước khi thu hoạch vụ đầu tiên được gắn nhãn hữu cơ (có thể xem xét rút ngắn nếu chứng minh đất hoang hóa/không dùng hóa chất trên 3 năm).') },
    @{ Step = 'Thiết lập vùng đệm (Buffer Zone) và ngăn ngừa nhiễm chéo'; Actions = @('Trồng hàng rào cây xanh, đào mương ngăn hoặc để khoảng cách an toàn dọc theo ranh giới tiếp giáp với ruộng canh tác thông thường để chặn trôi dạt thuốc BVTV.', 'Thu hoạch riêng vùng đệm như sản phẩm thông thường, tuyệt đối không gộp chung sản lượng vùng đệm vào sản lượng hữu cơ.') },
    @{ Step = 'Chuẩn hóa đầu vào: Giống Non-GMO, phân hữu cơ và thuốc sinh học'; Actions = @('Sử dụng giống hữu cơ (hoặc giống thông thường chưa xử lý hóa chất nếu không có giống hữu cơ và được tổ chức chứng nhận chấp thuận), nghiêm cấm sinh vật biến đổi gen (GMO).', 'Xây dựng quy trình ủ phân chuồng đạt nhiệt độ tiêu diệt mầm bệnh (55-65 độ C trong thời gian quy định), không dùng phân bắc hoặc bùn thải công nghiệp.') },
    @{ Step = 'Xây dựng Kế hoạch quản lý hệ thống hữu cơ (OSP) và nhật ký tách biệt'; Actions = @('Lập Kế hoạch sản xuất hữu cơ (Organic System Plan) mô tả chi tiết luân canh cây trồng, làm cỏ cơ học/che phủ, bảo vệ thiên địch.', 'Thiết lập sổ sách theo dõi xuyên suốt từ đầu vào đến thu hoạch, đảm bảo làm sạch thiết bị/máy phun/kho chứa nếu sản xuất song song (Parallel Production).') },
    @{ Step = 'Đăng ký đánh giá chứng nhận và kiểm soát ghi nhãn hữu cơ'; Actions = @('Nộp hồ sơ tới Tổ chức chứng nhận hữu cơ được công nhận, trải qua đánh giá thực địa và kiểm tra mẫu ngẫu nhiên.', 'Tuân thủ quy tắc ghi nhãn theo Nghị định 109/2018/NĐ-CP: chỉ được ghi ''100% hữu cơ'' hoặc ''Hữu cơ'' (>= 95% thành phần hữu cơ), sản phẩm trong thời gian chuyển đổi chỉ được ghi ''Sản phẩm đang chuyển đổi sang hữu cơ''.') }
)
$Rules = @(
    'Thời gian chuyển đổi (Conversion Period) theo TCVN 11041-2: Cây hàng năm >= 24 tháng trước khi gieo trồng vụ hữu cơ đầu tiên (hoặc 12 tháng canh tác theo quy trình hữu cơ tính đến ngày thu hoạch tùy điều kiện đất sạch); Cây lâu năm >= 36 tháng trước lần thu hoạch hữu cơ đầu tiên.',
    'Quy tắc ghi nhãn Nghị định 109/2018/NĐ-CP: >= 95% thành phần khối lượng là hữu cơ mới được gắn nhãn ''Hữu cơ / Organic''; 70% đến < 95% chỉ được ghi ''Sản xuất từ thành phần hữu cơ''; < 70% chỉ được liệt kê ở bảng thành phần.',
    'Nguyên tắc Không Khoan Nhượng: Tuyệt đối không dùng phân bón hóa học tổng hợp, thuốc diệt cỏ, thuốc trừ sâu tổng hợp, chất kích thích tăng trưởng tổng hợp và GMO.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chuẩn hóa quy trình sản xuất Nông nghiệp hữu cơ theo TCVN 11041'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
