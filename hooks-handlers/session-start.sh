#!/usr/bin/env bash
# 会話の開始のたびに、EVIDENCE.md の全文を additionalContext として AI に渡す。
# python3 や jq に頼らず、sed と awk だけで JSON の文字列にする。

set -eu

root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
file="${root}/EVIDENCE.md"

if [ ! -f "$file" ]; then
  exit 0
fi

header='以下は、プラグイン senpai(シニアエンジニアの観点)の行動規範 EVIDENCE.md の全文です。どの依頼でも守ってください。'

escape() {
  sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e "s/$(printf '\t')/\\\\t/g" -e "s/$(printf '\r')//g" \
    | awk '{printf "%s\\n", $0}'
}

body="$(printf '%s\n\n' "$header" | escape)$(escape < "$file")"

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$body"
