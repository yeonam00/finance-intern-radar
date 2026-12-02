@echo off
chcp 65001 > nul
cd /d "%~dp0"
set PYTHONIOENCODING=utf-8

rem PC(한국 IP)에서는 GitHub 서버에서 막히는 사이트(금융투자협회, 캐치 등)까지 모두 수집된다.
rem 수집 후 GitHub에 올리면 Pages 대시보드도 자동으로 다시 배포된다.

echo [1/3] GitHub 최신 기록 받는 중...
git pull --rebase -q origin main

echo [2/3] 금융 인턴 공고 수집 중... (약 8~10분)
python -W ignore run.py

echo [3/3] 결과 올리는 중...
git add data/jobs.json dashboard.html
git diff --cached --quiet || git commit -q -m "수집 (로컬 PC)"
git pull --rebase -X theirs -q origin main
git push -q origin main

start "" "%~dp0dashboard.html"
