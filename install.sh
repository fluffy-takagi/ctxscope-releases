#!/bin/sh
# ctxscope のインストーラー。最新のリリースを取得して ~/.local/bin に置く
set -eu

repo="fluffy-takagi/ctxscope-releases"
dir="${CTXSCOPE_INSTALL_DIR:-$HOME/.local/bin}"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) target="x86_64-unknown-linux-musl" ;;
  Linux-aarch64 | Linux-arm64) target="aarch64-unknown-linux-musl" ;;
  Darwin-arm64) target="aarch64-apple-darwin" ;;
  Darwin-x86_64) target="x86_64-apple-darwin" ;;
  *)
    echo "対応していない環境です。Linux（WSL を含む）と macOS で使えます / unsupported platform: $(uname -s) $(uname -m)" >&2
    exit 1
    ;;
esac

file="ctxscope-$target.tar.gz"
base="https://github.com/$repo/releases/latest/download"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "ダウンロードしています / Downloading $file"
curl -fsSL "$base/$file" -o "$tmp/$file"
curl -fsSL "$base/SHA256SUMS" -o "$tmp/SHA256SUMS"
# macOS には sha256sum がないので shasum を使う
if command -v sha256sum >/dev/null 2>&1; then
  check="sha256sum -c -"
else
  check="shasum -a 256 -c -"
fi
(cd "$tmp" && grep " $file\$" SHA256SUMS | $check >/dev/null)

tar -xzf "$tmp/$file" -C "$tmp"
mkdir -p "$dir"
install -m 755 "$tmp/ctxscope" "$dir/ctxscope"

echo "インストールしました / Installed: $dir/ctxscope ($("$dir/ctxscope" --version))"
case ":$PATH:" in
  *":$dir:"*) ;;
  *) echo "PATH に $dir を追加してください / Add $dir to your PATH" ;;
esac
