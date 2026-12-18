# Typst Note Lib

学習ノート・技術資料向けの Typst パッケージです。

```typst
#import "@local/note:0.0.0": *

#show: template.with(title: [数学ノート])

#definition(title: [偶数])[
  2で割り切れる整数を偶数という。
]
```

## ローカル確認

ライブラリのルートから実行します。

```sh
typst compile --root . examples/basic.typ /tmp/note.pdf
```

- [API](docs/api.md)
- [使用例](examples/basic.typ)
