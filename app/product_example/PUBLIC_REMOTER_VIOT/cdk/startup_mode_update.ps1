$ErrorActionPreference = 'Stop'

function Show-ResultAndExit {
    param(
        [int]$ExitCode,
        [string]$Mode,
        [string]$Project,
        [string]$Lib2g4,
        [string]$Rf2g4,
        [string]$LdFile,
        [string]$LdLink,
        [string]$BootOtp,
        [string]$LibStatus,
        [string]$BootStatus,
        [string]$LinkStatus,
        [string]$Message
    )

    Write-Host ''
    Write-Host '============================='
    if ($ExitCode -eq 0) {
        Write-Host '      修改完成'
    }
    else {
        Write-Host '      修改失败'
    }
    Write-Host '============================='
    if ($Mode) { Write-Host "模式          : $Mode" }
    if ($Project) { Write-Host "工程文件      : $Project" }
    if ($Lib2g4) { Write-Host "lib2g4_base   : $Lib2g4" }
    if ($Rf2g4) { Write-Host "librf2g4      : $Rf2g4" }
    if ($LdFile) { Write-Host "LD 文件项     : $LdFile" }
    if ($LdLink) { Write-Host "LDFile        : $LdLink" }
    if ($BootOtp) { Write-Host "BOOT_OTP      : $BootOtp" }
    Write-Host '-----------------------------'
    Write-Host "库文件路径    : $LibStatus"
    Write-Host "BOOT_OTP      : $BootStatus"
    Write-Host "链接脚本      : $LinkStatus"
    if ($Message) {
        Write-Host '-----------------------------'
        Write-Host "说明          : $Message"
    }
    Write-Host ''
    Read-Host '请按回车键退出'
    exit $ExitCode
}

function Test-RelativeDirectory {
    param(
        [string]$Name,
        [string]$Value
    )

    if ([string]::IsNullOrWhiteSpace($Value)) {
        throw "$Name 不能为空"
    }
    if ($Value.Contains('\')) {
        throw "$Name 只能使用 / 作为分隔符"
    }
    if (-not $Value.StartsWith('../')) {
        throw "$Name 必须以 ../ 开头"
    }
    if ($Value.EndsWith('/')) {
        throw "$Name 不能以 / 结尾"
    }
    if ($Value.StartsWith('./') -or $Value.Contains('/./')) {
        throw "$Name 不能包含 ./"
    }
    if ($Value.StartsWith('/')) {
        throw "$Name 必须是相对路径"
    }
    if ($Value.Length -ge 2 -and $Value[1] -eq ':') {
        throw "$Name 不能是 Windows 绝对路径"
    }
}

function Replace-ByMatch {
    param(
        [string]$Text,
        [object[]]$Replacements
    )

    $ordered = $Replacements | Sort-Object { $_.Match.Index } -Descending
    foreach ($item in $ordered) {
        $Text = $Text.Substring(0, $item.Match.Index) + $item.Replacement + $Text.Substring($item.Match.Index + $item.Match.Length)
    }
    return $Text
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $scriptDir

$flashLibDir = $env:FLASH_LIB_DIR
$otpLibDir = $env:OTP_LIB_DIR
$ldDir = $env:LD_DIR

$mode = ''
$projectName = ''
$targetLib2g4 = ''
$targetRf2g4 = ''
$targetLdFile = ''
$targetLdLink = ''
$targetBoot = ''
$libStatus = '未执行'
$bootStatus = '未执行'
$linkStatus = '未执行'
$message = ''

try {
    Test-RelativeDirectory -Name 'FLASH_LIB_DIR' -Value $flashLibDir
    Test-RelativeDirectory -Name 'OTP_LIB_DIR' -Value $otpLibDir
    Test-RelativeDirectory -Name 'LD_DIR' -Value $ldDir

    $projects = Get-ChildItem -LiteralPath $scriptDir -Filter '*.cdkproj' -File
    if ($projects.Count -eq 0) {
        throw '当前 cdk 目录下没有找到 .cdkproj 文件'
    }
    if ($projects.Count -ne 1) {
        throw "当前 cdk 目录下找到 $($projects.Count) 个 .cdkproj，只允许存在 1 个"
    }

    $project = $projects[0]
    $projectName = $project.Name

    Write-Host '============================='
    Write-Host '      选择启动方式'
    Write-Host '============================='
    Write-Host ''
    Write-Host '  1. FLASH 模式'
    Write-Host '  2. OTP 模式'
    Write-Host ''

    $choice = $env:BOOT_MODE_CHOICE
    if ([string]::IsNullOrWhiteSpace($choice)) {
        $choice = Read-Host '请输入 1 或 2，然后按回车'
    }
    $choice = $choice.Trim()
    switch ($choice) {
        '1' {
            $mode = 'FLASH'
            $targetLib2g4 = "$flashLibDir/lib2g4_base.a"
            $targetRf2g4 = "$flashLibDir/librf2g4.a"
            $targetLdFile = "$ldDir/cp800x_2g4_flash.ld"
            $targetBoot = 'BOOT_OTP=0;'
        }
        '2' {
            $mode = 'OTP'
            $targetLib2g4 = "$otpLibDir/lib2g4_base.a"
            $targetRf2g4 = "$otpLibDir/librf2g4.a"
            $targetLdFile = "$ldDir/cp800x_2g4_otp.ld"
            $targetBoot = 'BOOT_OTP=1;'
        }
        default {
            throw '输入无效，只能输入 1 或 2'
        }
    }

    $targetLdLink = '$(ProjectPath)/' + $targetLdFile

    $content = Get-Content -LiteralPath $project.FullName -Raw -Encoding UTF8
    $linePattern = '(?m)^([ \t]*)<File Name\s*=\s*"?[^>\n]*{0}"?>\s*$'
    $defPattern = '(?m)^([ \t]*)<Define>BOOT_OTP=.*?;</Define>\s*$'
    $ldLinkPattern = '(?m)^([ \t]*)<LDFile>.*?</LDFile>\s*$'
    $ldLinePattern = '(?m)^([ \t]*)<File Name\s*=\s*"?[^>\n]*\.ld"?>\s*$'

    $lib2g4Regex = [string]::Format($linePattern, 'lib2g4_base\.a')
    $rf2g4Regex = [string]::Format($linePattern, 'librf2g4\.a')
    $flashLdName = 'cp800x_2g4_flash.ld'
    $otpLdName = 'cp800x_2g4_otp.ld'

    $lib2g4Matches = [regex]::Matches($content, $lib2g4Regex)
    if ($lib2g4Matches.Count -ne 1) {
        throw "lib2g4_base.a 匹配数量异常：$($lib2g4Matches.Count)"
    }

    $rf2g4Matches = [regex]::Matches($content, $rf2g4Regex)
    if ($rf2g4Matches.Count -ne 1) {
        throw "librf2g4.a 匹配数量异常：$($rf2g4Matches.Count)"
    }

    $bootMatches = [regex]::Matches($content, $defPattern)
    if ($bootMatches.Count -ne 1) {
        throw "BOOT_OTP 匹配数量异常：$($bootMatches.Count)"
    }

    $ldLinkMatches = [regex]::Matches($content, $ldLinkPattern)
    if ($ldLinkMatches.Count -ne 1) {
        throw "LDFile 匹配数量异常：$($ldLinkMatches.Count)"
    }

    $ldFileMatches = [regex]::Matches($content, $ldLinePattern)
    if ($ldFileMatches.Count -lt 1) {
        throw '没有找到 .ld 文件项'
    }

    $ldCandidates = @()
    foreach ($match in $ldFileMatches) {
        if ($match.Value -match [regex]::Escape($flashLdName) -or $match.Value -match [regex]::Escape($otpLdName)) {
            $ldCandidates += $match
        }
    }

    if ($ldFileMatches.Count -eq 1) {
        $ldMatch = $ldFileMatches[0]
    }
    elseif ($ldCandidates.Count -eq 1) {
        $ldMatch = $ldCandidates[0]
    }
    else {
        throw '链接脚本文件项无法唯一定位'
    }

    $newContent = Replace-ByMatch -Text $content -Replacements @(
        [pscustomobject]@{
            Match = $lib2g4Matches[0]
            Replacement = $lib2g4Matches[0].Groups[1].Value + '<File Name="' + $targetLib2g4 + '">'
        }
        [pscustomobject]@{
            Match = $rf2g4Matches[0]
            Replacement = $rf2g4Matches[0].Groups[1].Value + '<File Name="' + $targetRf2g4 + '">'
        }
        [pscustomobject]@{
            Match = $bootMatches[0]
            Replacement = $bootMatches[0].Groups[1].Value + '<Define>' + $targetBoot + '</Define>'
        }
        [pscustomobject]@{
            Match = $ldLinkMatches[0]
            Replacement = $ldLinkMatches[0].Groups[1].Value + '<LDFile>' + $targetLdLink + '</LDFile>'
        }
        [pscustomobject]@{
            Match = $ldMatch
            Replacement = $ldMatch.Groups[1].Value + '<File Name="' + $targetLdFile + '">'
        }
    )

    $verifyLib2g4 = [regex]::Matches($newContent, [regex]::Escape('<File Name="' + $targetLib2g4 + '">')).Count
    $verifyRf2g4 = [regex]::Matches($newContent, [regex]::Escape('<File Name="' + $targetRf2g4 + '">')).Count
    $verifyBoot = [regex]::Matches($newContent, [regex]::Escape('<Define>' + $targetBoot + '</Define>')).Count
    $verifyLdLink = [regex]::Matches($newContent, [regex]::Escape('<LDFile>' + $targetLdLink + '</LDFile>')).Count
    $verifyLdFile = [regex]::Matches($newContent, [regex]::Escape('<File Name="' + $targetLdFile + '">')).Count

    if ($verifyLib2g4 -eq 1 -and $verifyRf2g4 -eq 1) {
        $libStatus = '成功'
    }
    else {
        $libStatus = '失败'
    }

    if ($verifyBoot -eq 1) {
        $bootStatus = '成功'
    }
    else {
        $bootStatus = '失败'
    }

    if ($verifyLdLink -eq 1 -and $verifyLdFile -eq 1) {
        $linkStatus = '成功'
    }
    else {
        $linkStatus = '失败'
    }

    if ($libStatus -ne '成功' -or $bootStatus -ne '成功' -or $linkStatus -ne '成功') {
        throw '写入后的结果校验失败'
    }

    $tmp = $project.FullName + '.tmp'
    [System.IO.File]::WriteAllText($tmp, $newContent, [System.Text.UTF8Encoding]::new($false))
    Move-Item -LiteralPath $tmp -Destination $project.FullName -Force

    Show-ResultAndExit -ExitCode 0 -Mode $mode -Project $projectName -Lib2g4 $targetLib2g4 -Rf2g4 $targetRf2g4 -LdFile $targetLdFile -LdLink $targetLdLink -BootOtp $targetBoot -LibStatus $libStatus -BootStatus $bootStatus -LinkStatus $linkStatus -Message '3 个地方都修改成功'
}
catch {
    if ($libStatus -eq '未执行') { $libStatus = '失败' }
    if ($bootStatus -eq '未执行') { $bootStatus = '失败' }
    if ($linkStatus -eq '未执行') { $linkStatus = '失败' }
    $message = $_.Exception.Message
    Show-ResultAndExit -ExitCode 1 -Mode $mode -Project $projectName -Lib2g4 $targetLib2g4 -Rf2g4 $targetRf2g4 -LdFile $targetLdFile -LdLink $targetLdLink -BootOtp $targetBoot -LibStatus $libStatus -BootStatus $bootStatus -LinkStatus $linkStatus -Message $message
}
