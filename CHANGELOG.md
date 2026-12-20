# 変更履歴

版番号は、`.claude-plugin/plugin.json` の `version` と一致させる。更新のたびに、この文書へ書く。

## 1.0.1

- 機能の変更なし。更新の手順(版番号を上げると、利用者が自分のタイミングで更新できること)を確かめるための版。

## 1.0.0

- 初版。
- 開発の進め方(スキル `software-factory`)、行動規範(`EVIDENCE.md`)、質問の書き方(スキル `question-writing`)、コードレビュー(スキル `strict-code-review`)を同梱。
- 会話の開始のたびに、フックで `EVIDENCE.md` の全文を AI に渡す。
- 設定コマンド `/senpai:setup` で、既存の `~/.claude` との重複を警告する(ファイルは変更しない)。
