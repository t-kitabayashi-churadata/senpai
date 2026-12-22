---
name: setup
description: プラグイン senpai を入れた直後に、利用者が1回実行する設定コマンド。既存の ~/.claude との重複(同名のスキル、EVIDENCE.md の読み込み)と、確認を省略する設定、hook の無効化を見つけて警告する。利用者のファイルは書き換えない、消さない。利用者が /senpai:setup と打ったときだけ使う。
disable-model-invocation: true
---

# 設定コマンド(重複と危険な設定の警告)

プラグイン senpai を入れた直後に、1回だけ実行する。既存の `~/.claude` との重複を見つけて、警告する。

## 守ること

- 読み取りだけを行う。利用者のファイルを、書き換えない。消さない。移さない。
- 重複を見つけても、自動で直さない。警告して、どう整理するかは利用者に任せる。
- 言語は選ばせない。日本語で書く。

## 手順

1. 同名のスキルを探す。次の3つが `~/.claude/skills/` にあるかを、`ls` で調べる。
   - `~/.claude/skills/software-factory`
   - `~/.claude/skills/question-writing`
   - `~/.claude/skills/strict-code-review`
2. EVIDENCE.md の読み込みを探す。次のファイルで、行頭が `@` で `EVIDENCE.md` を含む行を、`grep -n -E '^@.*EVIDENCE\.md'` で調べる。パスとして書かれた言及は、読み込みではないので数えない。
   - `~/.claude/CLAUDE.md`
   - 作業中のプロジェクトの `CLAUDE.md`(あれば)
   取り込んでいる別ファイル(`@` で始まる行の指す先)がある場合は、その中も同じ条件で調べる。
3. 確認を省略する設定と、hook の無効化を探す。次のファイルで、`bypassPermissions` と `disableAllHooks` を `grep -n` で調べる。
   - `~/.claude/settings.json`、`~/.claude/settings.local.json`
   - 作業中のプロジェクトの `.claude/settings.json`、`.claude/settings.local.json`(あれば)
4. 結果を、次の形で報告する。

### 報告の形

見つかったものがあるとき:

| 見つかったもの | 場所(`ファイル:行`) | 起きること |
|---|---|---|
| 同名のスキル | `~/.claude/skills/software-factory` | 同じスキルが2つになる。呼び方は、既存が `/software-factory`、プラグインが `/senpai:software-factory`。説明文が同じ依頼に当てはまるため、どちらが自動で起動するかが定まらない |
| EVIDENCE.md の読み込み | `~/.claude/CLAUDE.md:5` | 会話の開始のたびに、プラグインも EVIDENCE.md の全文を渡す。同じ規範が2回読まれ、文脈を余分に使う |
| 確認を省略する設定(`bypassPermissions`) | `~/.claude/settings.json:12` | 操作の確認が出なくなる。意図した設定なら、問題はない |
| hook の無効化(`disableAllHooks`) | `~/.claude/settings.json:15` | senpai の hook(質問の前の確認、状態ファイルの更新の確認)が動かず、規範の一部が守られなくなる |

そのあとに、1文で書く。「重複をどう整理するか、設定を残すかは、利用者が決めてください。この設定コマンドは、ファイルを変更していません。」

見つかったものがないとき: 「重複と危険な設定は見つかりませんでした。この設定コマンドは、ファイルを変更していません。」の1文だけを書く。
