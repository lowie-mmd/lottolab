#!/usr/bin/env bash
# 手動更新開獎資料（M7 v1.3）
# 在自己電腦抓台彩新開獎 → 有新期數就提交 data/draws.json 並推上 GitHub
# → 雲端流程自動接手跑測試、回測、統計與站台資料。
#
# 用法（在 lottolab 資料夾裡）：
#   bash scripts/manual_update.sh
# 需要：git、python3、requests（pip install -r requirements.txt 或 pip install requests）
set -euo pipefail

cd "$(dirname "$0")/.."
PY="${PYTHON:-python3}"

if ! "$PY" -c "import requests" 2>/dev/null; then
  echo "找不到 requests 套件。請先執行：$PY -m pip install requests"
  exit 1
fi

echo "同步 GitHub 最新版本…"
git pull --ff-only

echo "抓取新開獎…"
PYTHONPATH=src "$PY" -m scraper.build_draws --update

if git diff --quiet -- data/draws.json; then
  echo "沒有新期數，不用推。"
  exit 0
fi

git add data/draws.json
git commit -m "手動更新：開獎資料 $(date +%Y-%m-%d)"
git push
echo "已推上 GitHub，雲端會接著跑回測並更新網站。"
