# senpai(シニアエンジニアの観点)

Claude Code のプラグイン。次の2つを、どの依頼でも常に守らせる。

- 開発の進め方: スキル `software-factory`(要求、ヒアリング、要件定義、開発、テスト、引き渡し、レトロスペクティブ)
- 行動規範: `EVIDENCE.md`(根拠の示し方と報告の書き方)

同梱するスキル: `software-factory`、`question-writing`、`strict-code-review`、`setup`(設定コマンド)。日本語だけで配布する。

## 入れ方

Claude Code で、次の2行を打つ。

```
/plugin marketplace add t-kitabayashi-churadata/senpai
/plugin install senpai@senpai
```

入れた直後に、設定コマンドを1回実行する。

```
/senpai:setup
```

設定コマンドは、既存の `~/.claude` との重複(同名のスキル、EVIDENCE.md の読み込み)を見つけて警告する。ファイルは変更しない。

## 使い方

- ソフトウェアを作る、または変える依頼を出すと、AI が自動で工程(要求から)を始める。雑談、自明な修正、外から見える動作が変わらない小さな変更では始めない。
- 自動で始まらなかったときは、`/senpai:software-factory` で始める。
- 規範(`EVIDENCE.md`)は、会話の開始のたびに、フックで AI に渡される。

## 作られるファイル

| 種類 | 場所 |
|---|---|
| 状態ファイル、ヒアリング論点、用語集、やらないこと、テスト項目 | `~/.claude/.software-factory/{PJ名}/`(`{PJ名}` は作業中のプロジェクトのルートフォルダ名。プロジェクトの git には混ざらない) |
| 全体の見直し項目(レトロスペクティブ) | `~/.claude/.software-factory/retro/<工程名>.md`(最初は空) |

## 更新

版番号(`.claude-plugin/plugin.json` の `version`)と、変更履歴(`CHANGELOG.md`)で管理する。変更内容を確認してから、`/plugin` の Installed タブの Update now か、`claude plugin update senpai@senpai` で更新する。

## ライセンス

MIT。`LICENSE` を参照。
