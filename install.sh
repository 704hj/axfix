#!/usr/bin/env bash
# axFix 전역 설치 스크립트 (macOS / Linux)
# skills/axfix → ~/.claude/skills/axfix 복사
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/axfix"
DST="$HOME/.claude/skills/axfix"

if [ ! -d "$SRC" ]; then
  echo "❌ skills/axfix 폴더를 찾을 수 없습니다. 저장소 루트에서 실행해주세요." >&2
  exit 1
fi

mkdir -p "$(dirname "$DST")"
rm -rf "$DST"
cp -R "$SRC" "$DST"

echo "✅ axFix 설치 완료: $DST"
echo "새 Claude Code 세션에서 /axfix 로 사용하세요."
