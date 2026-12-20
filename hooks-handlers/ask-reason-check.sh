#!/usr/bin/env bash
# 質問(AskUserQuestion)を出す前に、理由を尋ねる質問の選択肢に、AI の作業量の語が入っていないか確かめる。
# 入っていれば、質問を止めて、理由を AI に返す(行動規範 12章、ヒアリング工程の全体の見直し項目)。
# python3 や jq に頼らず、grep だけで判定する。

set -eu

input="$(cat)"

# 質問の文に「理由」がなければ、対象外。
printf '%s' "$input" | grep -q '理由' || exit 0

# 選択肢のラベルに、作業量の語が入っているかを確かめる。
if printf '%s' "$input" | grep -o '"label" *: *"[^"]*"' | grep -Eq '重い|工数|手間|大変|作業量|面倒'; then
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"理由の選択肢に、AI の作業量(重い、工数、手間、大変、面倒)を入れないでください。人間の判断の材料だけを入れて、質問を出し直してください(行動規範 12章)。"}}'
fi
exit 0
