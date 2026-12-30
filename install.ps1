param(
    [Parameter(Mandatory = $true)]
    [string] $Target
)
$ErrorActionPreference = 'Stop'
$expectedCommit = '70764a9'
$targetPath = (Resolve-Path -LiteralPath $Target).Path
$overlayPath = Join-Path $PSScriptRoot 'overlay'
$gitStatus = & git -C $targetPath status --porcelain
if ($LASTEXITCODE -ne 0) { throw '目标目录不是 Git 仓库。' }
if ($gitStatus) { throw '目标仓库有未提交的修改，请先提交或备份，避免覆盖。' }
$actualCommit = & git -C $targetPath rev-parse HEAD
if ($LASTEXITCODE -ne 0 -or -not $actualCommit.StartsWith($expectedCommit)) {
    throw "目标版本不匹配，需要上游提交 $expectedCommit，实际为 $actualCommit。"
}
Get-ChildItem -LiteralPath $overlayPath -File -Recurse | ForEach-Object {
    $relative = [IO.Path]::GetRelativePath($overlayPath, $_.FullName)
    $destination = Join-Path $targetPath $relative
    $parent = Split-Path -Parent $destination
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    Copy-Item -LiteralPath $_.FullName -Destination $destination -Force
}
Write-Host '汉化补丁已安装。请在目标目录运行 npm install --force，再运行 npm run dev。'
