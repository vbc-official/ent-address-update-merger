<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-address-update-merger.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-address-update-merger'
)

$ErrorActionPreference = 'Stop'
$SkillId = '005'
$SkillSlug = 'ent-address-update-merger'
$RepoUrl = 'https://github.com/vbc-official/ent-address-update-merger.git'

$RequiredInputs = @(
    @{ Field = 'Giấy chứng nhận ĐKDN hiện tại'; Detail = 'Mã số doanh nghiệp, địa chỉ trụ sở chính và danh sách chi nhánh/VPĐD/địa điểm kinh doanh hiện có.' },
    @{ Field = 'Tên đơn vị hành chính mới'; Detail = 'Tên phường/xã, tỉnh/thành phố mới chính thức theo Nghị quyết sắp xếp địa giới hành chính đã có hiệu lực.' },
    @{ Field = 'Danh sách giấy tờ liên quan'; Detail = 'Hóa đơn điện tử đang dùng, chữ ký số, con dấu (nếu có khắc địa chỉ hành chính cũ trên dấu) và giấy phép con.' },
    @{ Field = 'Thông tin Người đại diện'; Detail = 'Họ tên, CCCD và phương thức ký số nộp hồ sơ trực tuyến.' }
)
$Checklist = @(
    'Thông báo cập nhật thông tin đăng ký doanh nghiệp do thay đổi địa giới hành chính.',
    'Bảng đối chiếu địa chỉ cũ - địa chỉ mới cho trụ sở và các đơn vị phụ thuộc.',
    'Checklist đồng bộ hóa đơn điện tử, chữ ký số, ngân hàng, BHXH và con dấu.',
    'Danh mục giấy phép con cần điều chỉnh địa chỉ hành chính.'
)

$WorkflowSteps = @(
    @{ Step = 'Đối chiếu địa chỉ cũ và đơn vị hành chính mới'; Actions = @('Xác định chính xác tên phường/xã, tỉnh/thành phố mới tương ứng với địa chỉ cũ theo Nghị quyết có hiệu lực.', 'Kiểm tra xem việc thay đổi có làm thay đổi cơ quan thuế quản lý trực tiếp hay chỉ cập nhật tên hành chính.') },
    @{ Step = 'Soạn hồ sơ thông báo cập nhật địa chỉ'; Actions = @('Lập Thông báo thay đổi/cập nhật nội dung đăng ký doanh nghiệp (mục cập nhật địa chỉ do thay đổi địa giới hành chính).', 'Chuẩn bị quyết định/biên bản họp nội bộ (nếu cần lưu hồ sơ nội bộ) và văn bản ủy quyền nộp hồ sơ.') },
    @{ Step = 'Nộp hồ sơ tại Phòng Đăng ký kinh doanh'; Actions = @('Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp (lưu ý miễn lệ phí đăng ký thay đổi nếu thuộc trường hợp thay đổi do địa giới hành chính theo quy định).', 'Nhận Giấy chứng nhận ĐKDN mới với địa chỉ hành chính đã cập nhật.') },
    @{ Step = 'Đồng bộ con dấu, hóa đơn điện tử và cơ quan thuế'; Actions = @('Kiểm tra con dấu pháp nhân: nếu con dấu có ghi tên quận/huyện/tỉnh cũ, thực hiện khắc lại dấu mới theo quy chế công ty.', 'Cập nhật địa chỉ mới trên phần mềm hóa đơn điện tử (nộp mẫu 01/ĐKTĐ-HĐĐT nếu cần theo hướng dẫn thuế) và thông báo cập nhật cho ngân hàng, BHXH.') },
    @{ Step = 'Cập nhật các giấy phép con và đơn vị phụ thuộc'; Actions = @('Thực hiện thủ tục cập nhật tương ứng cho Chi nhánh, Văn phòng đại diện, Địa điểm kinh doanh nằm trong vùng sáp nhập.', 'Rà soát và cập nhật địa chỉ trên các giấy phép chuyên ngành (ATTP, PCCC, Giấy phép bán lẻ, Giấy chứng nhận đầu tư IRC).') }
)
$Rules = @(
    'Phân biệt hai trường hợp: Cập nhật địa chỉ do thay đổi địa giới hành chính (vị trí vật lý không đổi) khác với Chuyển địa chỉ trụ sở sang địa điểm vật lý mới.',
    'Giá trị pháp lý của Giấy chứng nhận ĐKDN cũ: Doanh nghiệp tiếp tục được sử dụng Giấy chứng nhận ĐKDN hiện có cho đến khi thực hiện thủ tục cập nhật hoặc kết hợp cập nhật khi thay đổi nội dung khác (trừ trường hợp pháp luật chuyên ngành yêu cầu đồng bộ ngay).',
    'Hóa đơn điện tử phải thể hiện đúng địa chỉ đã đồng bộ với hệ thống của Cơ quan Thuế tại thời điểm xuất hóa đơn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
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
