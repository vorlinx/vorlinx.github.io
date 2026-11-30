#!/usr/bin/env bash
set -euo pipefail
site_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
printf '旧站跳转页预览：http://127.0.0.1:2611\n按 Ctrl+C 停止服务。\n'
python3 -m http.server 2611 --bind 127.0.0.1 --directory "$site_dir"
