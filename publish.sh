#!/bin/zsh
# 사용법: ./publish.sh "변경 내용"   -> 커밋 후 업로드, 2~3분 뒤 사이트 반영
set -e
cd "$(dirname "$0")"
npx prettier --write --log-level warn _posts _projects _pages 2>/dev/null || true
git add -A
git commit -m "${1:-Update site}"
git pull --rebase -q
git push -q
echo "업로드 완료: https://minseon-son.github.io"
