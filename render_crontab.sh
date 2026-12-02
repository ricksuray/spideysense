#!/usr/bin/env bash
set -euo pipefail

OUT_FILE="reports/crontab.html"
mkdir -p reports

CRON_TEXT="$(crontab -l 2>&1 || true)"
ESCAPED_CRON="$(printf '%s\n' "$CRON_TEXT" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')"
NOW_STR="$(date '+%m/%d/%Y %I:%M %p')"

cat << HTML > "$OUT_FILE"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Crontab Schedule</title>
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; background-color: #0f0f12; color: #e1e1e6; margin: 0; padding: 8px; }
    .card { background: #1c1c1f; border-radius: 14px; padding: 14px; margin-bottom: 8px; border: 1px solid #2c2c30; }
    .title { font-size: 11px; font-weight: 700; color: #0a84ff; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 8px; border-bottom: 1px solid #2c2c30; padding-bottom: 4px; }
    .row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; font-size: 14px; }
    .label { color: #9898ed; }
    .value { font-weight: 600; color: #ffffff; }
    .badge-green { background: #243b24; color: #30d158; padding: 2px 8px; border-radius: 6px; font-size: 11px; font-weight: bold; }
    .code-box { background: #000000; padding: 10px; border-radius: 8px; font-family: 'SF Mono', Menlo, Monaco, monospace; font-size: 12px; color: #30d158; overflow-x: auto; white-space: pre-wrap; margin-top: 4px; border: 1px solid #2c2c30; line-height: 1.5; }
  </style>
</head>
<body>
  <div class="card">
    <div class="title">⏱️ Active Crontab Snapshot</div>
    <div class="row"><span class="label">Status:</span><span class="value"><span class="badge-green">UPDATED</span></span></div>
    <div class="row"><span class="label">Generated On:</span><span class="value">${NOW_STR}</span></div>
    <div class="row"><span class="label">Host:</span><span class="value">$(hostname)</span></div>
  </div>
  <div class="card">
    <div class="title">📋 crontab -l Output</div>
    <div class="code-box">${ESCAPED_CRON}</div>
  </div>
</body>
</html>
HTML
