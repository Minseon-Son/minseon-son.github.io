#!/bin/zsh
# 사용법
#   ./new.sh post 영문-주소     -> _posts/오늘날짜-영문-주소.md
#   ./new.sh project 영문-주소  -> _projects/영문-주소.md
set -e
cd "$(dirname "$0")"
type=$1; slug=$2
if [[ -z $type || -z $slug ]]; then
  echo "사용법: ./new.sh post|project 영문-주소"; exit 1
fi
case $type in
  post)    file="_posts/$(date +%F)-$slug.md"
           sed -i '' 's/^nav: false/nav: true/' _pages/blog.md
           perl -0pi -e 's/latest_posts:\n  enabled: false/latest_posts:\n  enabled: true/' _pages/about.md ;;
  project) file="_projects/$slug.md" ;;
  *) echo "post 또는 project만 가능"; exit 1 ;;
esac
[[ -e $file ]] && { echo "이미 있음: $file"; exit 1; }
mkdir -p "$(dirname "$file")"
sed "s/__DATE__/$(date '+%F %H:%M:%S')/" "templates/$type.md" > "$file"
echo "생성: $file"
open -a "Visual Studio Code" "$file" 2>/dev/null || true
