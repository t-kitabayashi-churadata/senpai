#!/usr/bin/env bash
# 返答を終える前に、状態ファイル(STATE.md)が、成果物より古くないかを確かめる。
# 古ければ、一度だけ、更新を AI に求める(スキル software-factory の「状態ファイル.md」)。
# 成果物の更新は、ツール名ではなく、git の状態とファイルの更新時刻で見る。
# python3 や jq に頼らず、sed と git だけで判定する。

set -eu

input="$(cat)"

# 同じ返答の中で、すでに一度求めたなら、繰り返さない(無限ループの防止)。
printf '%s' "$input" | grep -q '"stop_hook_active" *: *true' && exit 0

cwd="$(printf '%s' "$input" | sed -n 's/.*"cwd" *: *"\([^"]*\)".*/\1/p' | head -n1)"
[ -n "$cwd" ] && [ -d "$cwd" ] || exit 0

root="$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null)" || exit 0
state="$HOME/.claude/.software-factory/$(basename "$root")/STATE.md"
[ -f "$state" ] || exit 0

state_time="$(stat -f %m "$state" 2>/dev/null || stat -c %Y "$state")"

# 成果物の最新の更新時刻。変更中のファイルと、最後のコミットの時刻のうち、新しいほう。
latest="$(git -C "$root" log -1 --format=%ct 2>/dev/null || echo 0)"
while IFS= read -r path; do
  [ -n "$path" ] || continue
  file="$root/$path"
  [ -e "$file" ] || continue
  t="$(stat -f %m "$file" 2>/dev/null || stat -c %Y "$file")"
  [ "$t" -gt "$latest" ] && latest="$t"
done <<EOF
$(git -C "$root" status --porcelain 2>/dev/null | sed 's/^...//')
EOF

if [ "$latest" -gt "$state_time" ]; then
  printf '%s\n' '{"decision":"block","reason":"状態ファイル(~/.claude/.software-factory/{PJ名}/STATE.md)が、成果物の更新より古いままです。いまの依頼と工程、保留、次にやることを更新してから、返答を終えてください(スキル software-factory の「状態ファイル.md」)。依頼が software-factory の対象でない小さな変更なら、そう明記して終えてください。"}'
fi
exit 0
