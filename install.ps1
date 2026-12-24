# skills-sync 一键安装脚本（Windows PowerShell）
# 用法：powershell -ExecutionPolicy Bypass -File install.ps1
# 作用：从公开上游仓库拉取 skill，安装到 %USERPROFILE%\.claude\skills\
# 所有上游均为公开仓库，本脚本只读拉取，不推送任何东西。
# 已存在的 skill 会跳过，不覆盖。

param(
    [string]$SkillsDir = (Join-Path $env:USERPROFILE ".claude\skills")
)

$ErrorActionPreference = "Stop"
$TmpDir = Join-Path $env:TEMP ("skills-sync-" + (Get-Date -Format "yyyyMMddHHmmss"))

function Install-Skill {
    param(
        [string]$Name,        # 安装到 skills\ 下的目录名
        [string]$SrcPath      # 已克隆仓库里的源目录
    )
    $dest = Join-Path $SkillsDir $Name
    if (Test-Path $dest) {
        Write-Host "[跳过] $Name 已存在" -ForegroundColor Yellow
        return
    }
    Write-Host "[安装] $Name" -ForegroundColor Cyan
    Copy-Item $SrcPath $dest -Recurse
    $nestedGit = Join-Path $dest ".git"
    if (Test-Path $nestedGit) { Remove-Item $nestedGit -Recurse -Force }
    # 去掉 Python 缓存目录
    Get-ChildItem $dest -Recurse -Directory -Filter "__pycache__" -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  完成 -> $dest" -ForegroundColor Green
}

New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# ---- 1. huashu-design（上游：alchaincyf/huashu-design，整仓即 skill）----
$huashu = Join-Path $TmpDir "huashu-design"
git clone --depth 1 https://github.com/alchaincyf/huashu-design.git $huashu | Out-Null
Install-Skill -Name "huashu-design" -SrcPath $huashu

# ---- 2. garden-skills 全家桶（上游：ConardLi/garden-skills）----
$gardenSkills = @(
    "beautiful-article", "figure-studio", "gpt-image-2", "kb-retriever",
    "motion-showreel", "sound-studio", "web-design-engineer", "web-video-presentation"
)
$garden = Join-Path $TmpDir "garden-skills"
git clone --depth 1 https://github.com/ConardLi/garden-skills.git $garden | Out-Null
foreach ($s in $gardenSkills) {
    Install-Skill -Name $s -SrcPath (Join-Path $garden ("skills\" + $s))
}

# ---- 3. frontend-design（上游：anthropics/skills）----
$anthropic = Join-Path $TmpDir "anthropics-skills"
git clone --depth 1 https://github.com/anthropics/skills.git $anthropic | Out-Null
Install-Skill -Name "frontend-design" -SrcPath (Join-Path $anthropic "skills\frontend-design")

Remove-Item $TmpDir -Recurse -Force
Write-Host ""
Write-Host "全部完成。重启 Claude Code 后生效。" -ForegroundColor Green