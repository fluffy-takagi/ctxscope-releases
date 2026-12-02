# ctxscope

Claude Code が API に送るリクエストを中継して記録し、コンテキストの全文（system prompt、ツール定義、メッセージ）をブラウザで見られるようにするローカルツールです。

このリポジトリは配布用で、ビルド済みのバイナリとインストーラーだけを置いています。

## 動作環境

- Linux（x86_64 / arm64）。Windows では WSL の中で使います
- macOS（Apple Silicon / Intel）
- Claude Code（`claude` コマンド）

## インストール

```bash
curl -fsSL https://raw.githubusercontent.com/fluffy-takagi/ctxscope-releases/main/install.sh | sh
```

`~/.local/bin/ctxscope` に入ります。別の場所に入れるときは `CTXSCOPE_INSTALL_DIR` で指定します。更新するときも同じコマンドを実行します。

## 使い方

```bash
# プロキシ経由で claude を起動する。UI は http://127.0.0.1:7380
ctxscope run

# claude に引数を渡す場合はコマンドごと書く
ctxscope run -- claude --resume

ctxscope status   # 常駐プロセスの状態
ctxscope stop     # 常駐プロセスを止める
```

ブラウザで `http://127.0.0.1:7380` を開くと、リクエストの一覧と、各リクエストで LLM が読んだ内容を見られます。

記録はメモリの中にだけ置かれ、ctxscope が止まると消えます。外部には送られません。ctxscope は、`claude` と UI をどちらも閉じて 10 分経つと自動で止まります。

あとから見返したいときは、保存先のファイルを指定します。会話の全文が入るので、取り扱いに注意してください。

```bash
ctxscope run --db ~/ctxscope.db
```

## アンインストール

```bash
ctxscope stop
rm ~/.local/bin/ctxscope
rm -r ~/.local/share/ctxscope   # ログも消す場合
```

## English

ctxscope is a local tool that records the requests Claude Code sends to the API and shows the full context in your browser. It runs on Linux (x86_64 / arm64, including WSL on Windows) and macOS (Apple Silicon / Intel).

```bash
curl -fsSL https://raw.githubusercontent.com/fluffy-takagi/ctxscope-releases/main/install.sh | sh
ctxscope run
```

Then open `http://127.0.0.1:7380`. Recordings are kept in memory only and disappear when ctxscope stops. Pass `--db <file>` to keep them.
