---
name: setup
description: プラグイン senpai を入れた直後に、利用者が1回実行する設定コマンド。既存の ~/.claude との重複(同名のスキル、EVIDENCE.md の読み込み)を見つけて警告する。利用者のファイルは書き換えない、消さない。利用者が /senpai:setup と打ったときだけ使う。
disable-model-invocation: true
---

# 設定コマンド(重複の警告)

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
2. EVIDENCE.md の読み込みを探す。次のファイルで、`EVIDENCE.md` という文字列を `grep -n` で調べる。
   - `~/.claude/CLAUDE.md`
   - 作業中のプロジェクトの `CLAUDE.md`(あれば)
3. 結果を、次の形で報告する。

### 報告の形

見つかったものがあるとき:

| 見つかったもの | 場所(`ファイル:行`) | 起きること |
|---|---|---|
| 同名のスキル | `~/.claude/skills/software-factory` | 同じスキルが2つになる。呼び方は、既存が `/software-factory`、プラグインが `/senpai:software-factory`。説明文が同じ依頼に当てはまるため、どちらが自動で起動するかが定まらない |
| EVIDENCE.md の読み込み | `~/.claude/CLAUDE.md:5` | 会話の開始のたびに、プラグインも EVIDENCE.md の全文を渡す。同じ規範が2回読まれ、文脈を余分に使う |

そのあとに、1文で書く。「どちらかを外すかは、利用者が決めてください。この設定コマンドは、ファイルを変更していません。」

見つかったものがないとき: 「重複は見つかりませんでした。この設定コマンドは、ファイルを変更していません。」の1文だけを書く。
