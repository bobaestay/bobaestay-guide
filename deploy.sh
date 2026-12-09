#!/usr/bin/env bash
# bobaestay/bobaestay-guide → GitHub Pages 배포 + 실서빙 검증
# 사용: bash work/bobaestay-guide/deploy.sh   (저장소가 이미 존재하고 앱에 접근 권한이 있을 때)
set -uo pipefail
REPO="bobaestay/bobaestay-guide"
BASE="https://bobaestay.github.io/bobaestay-guide"
cd "$(dirname "$0")" || exit 1

echo "== 1) 원격 확인 =="
git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/${REPO}.git"
git remote -v

echo "== 2) 푸시 =="
git push -u origin main 2>&1 | tail -5

echo "== 3) Pages 활성화 (main / 루트) =="
gh api -X POST "/repos/${REPO}/pages" \
  -f "source[branch]=main" -f "source[path]=/" 2>&1 | head -5
gh api -X PUT "/repos/${REPO}/pages" \
  -f "source[branch]=main" -f "source[path]=/" 2>&1 | head -5
gh api "/repos/${REPO}/pages" --jq '{status,url,cname,html_url,source}' 2>&1 | head -5

echo "== 4) 실서빙 대기 (최대 6분) =="
for i in $(seq 1 36); do
  code=$(curl -s -o /dev/null -w '%{http_code}' "${BASE}/" || true)
  echo "  [$i] ${code} ${BASE}/"
  [ "$code" = "200" ] && break
  sleep 10
done

echo "== 5) 기기별 URL·이미지 확인 =="
for u in "${BASE}/" "${BASE}/?item=microwave" "${BASE}/?item=washer" "${BASE}/?item=induction" \
         "${BASE}/images/microwave.jpg" "${BASE}/images/washer.jpg" "${BASE}/images/induction.jpg"; do
  printf '  %s  ' "$(curl -s -o /dev/null -w '%{http_code} %{size_download}B' "$u")"
  echo "$u"
done

echo "== 6) Pages 빌드 상태 =="
gh api "/repos/${REPO}/pages/builds/latest" --jq '{status,error,commit,duration}' 2>&1 | head -3
