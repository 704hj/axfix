# axFix 전역 설치 스크립트 (Windows)
# skills/axfix → ~/.claude/skills/axfix 복사
$ErrorActionPreference = "Stop"

$src = Join-Path $PSScriptRoot "skills\axfix"
$dst = Join-Path $HOME ".claude\skills\axfix"

if (-not (Test-Path $src)) {
    Write-Error "skills\axfix 폴더를 찾을 수 없습니다. 저장소 루트에서 실행해주세요."
}

New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
Copy-Item -Recurse -Force $src $dst

Write-Host "✅ axFix 설치 완료: $dst"
Write-Host "새 Claude Code 세션에서 /axfix 로 사용하세요."
