---
name: setup
description: プラグイン senpai を入れた直後に、利用者が1回実行する設定コマンド。レトロスペクティブの結果(全体の見直し項目)の保存先を利用者に選ばせて記録し、既存の ~/.claude との重複(同名のスキル)と、確認を省略する設定、hook の無効化を見つけて警告する。利用者が /senpai:setup と打ったときだけ使う。
disable-model-invocation: true
---

# 設定コマンド(保存先の設定と、危険な設定の警告)

プラグイン senpai を入れた直後に、1回だけ実行する。保存先を決め、既存の `~/.claude` との重複と危険な設定を見つけて、警告する。保存先を変えたいときも、もう一度実行する。

## 守ること

- 書き込むのは、`~/.claude/.software-factory/設定.md` と、保存先のフォルダだけ。ほかの利用者のファイルを、書き換えない。消さない。移さない。
- 重複や危険な設定を見つけても、自動で直さない。警告して、どう整理するかは利用者に任せる。
- 言語は選ばせない。日本語で書く。

## 手順

### A. レトロスペクティブの保存先を決める

1. `~/.claude/.software-factory/設定.md` を読む。「レトロスペクティブの保存先:」の行があれば、いまの保存先として控える。なければ、いまの保存先は `~/.claude/.software-factory/retro/`(既定)。
2. 質問する前に、スキル `question-writing` を呼ぶ。`AskUserQuestion` で、保存先を聞く。選択肢は、次の3つ。
   - いまの保存先のまま使う(既定、または設定済みの場所)
   - 好きなフォルダを指定する(「その他」で、絶対パスか `~` で始まるパスを答えてもらう)
   - 既定(`~/.claude/.software-factory/retro/`)に戻す(いまが既定以外のときだけ出す)
3. 選ばれた保存先を、絶対パスにする(`~` は展開する)。フォルダがなければ、`mkdir -p` で作る。
4. `~/.claude/.software-factory/設定.md` に、次の1行を書く。ほかの行は残す。ファイルがなければ作る。

   `レトロスペクティブの保存先: <絶対パス>`

5. 保存先が前回と変わり、前の保存先に `*.md` があるときは、ファイルを移さない。前の保存先と件数を報告し、移すかどうかは利用者に任せる。

### B. 重複と危険な設定を探す

1. 同名のスキルを探す。次の3つが `~/.claude/skills/` にあるかを、`ls` で調べる。
   - `~/.claude/skills/software-factory`
   - `~/.claude/skills/question-writing`
   - `~/.claude/skills/strict-code-review`
2. 確認を省略する設定と、hook の無効化を探す。次のファイルで、`bypassPermissions` と `disableAllHooks` を `grep -n` で調べる。
   - `~/.claude/settings.json`、`~/.claude/settings.local.json`
   - 作業中のプロジェクトの `.claude/settings.json`、`.claude/settings.local.json`(あれば)

### C. 報告する

保存先を、1行で書く(例: 「レトロスペクティブの保存先: `/Users/xxx/notes/retro/`(`~/.claude/.software-factory/設定.md` に記録しました)」)。前の保存先にファイルが残るときは、その件数も書く。

そのあとに、B の結果を書く。

見つかったものがあるとき:

| 見つかったもの | 場所(`ファイル:行`) | 起きること |
|---|---|---|
| 同名のスキル | `~/.claude/skills/software-factory` | 同じスキルが2つになる。呼び方は、既存が `/software-factory`、プラグインが `/senpai:software-factory`。説明文が同じ依頼に当てはまるため、どちらが自動で起動するかが定まらない |
| 確認を省略する設定(`bypassPermissions`) | `~/.claude/settings.json:12` | 操作の確認が出なくなる。意図した設定なら、問題はない |
| hook の無効化(`disableAllHooks`) | `~/.claude/settings.json:15` | senpai の hook(質問の前の確認、状態ファイルの更新の確認)が動かず、規範の一部が守られなくなる |

そのあとに、1文で書く。「重複をどう整理するか、設定を残すかは、利用者が決めてください。この設定コマンドが変更したのは、`~/.claude/.software-factory/設定.md` と保存先のフォルダだけです。」

見つかったものがないとき: 「重複と危険な設定は見つかりませんでした。この設定コマンドが変更したのは、`~/.claude/.software-factory/設定.md` と保存先のフォルダだけです。」の1文だけを書く。
