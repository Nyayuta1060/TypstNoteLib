# API

## `template(..body)`

学習ノート全体の組版を設定します。

| 引数 | 既定値 | 説明 |
| --- | --- | --- |
| `title`, `author` | `none` | 題名、著者 |
| `paper` | `"a4"` | 用紙 |
| `margin` | `(x: 23mm, y: 22mm)` | 余白 |
| `text-fonts` | `("Libertinus Serif", "Noto Serif CJK JP")` | 本文フォント |
| `text-size` | `11pt` | 本文サイズ |
| `accent` | `rgb("#295e7a")` | 見出し・ボックスの色 |
| `heading-numbering` | `"1."` | 見出し番号形式 |

## 定義・定理・例

- `definition(body, title: none, numbered: true)`
- `theorem(body, title: none, numbered: true)`
- `example(body, title: none, numbered: true)`

種類ごとに独立した番号を付けます。`numbered: false` で番号を省略できます。

```typst
#theorem(title: [一般項])[
  等差数列の一般項は $a_n = a_1 + (n - 1)d$ である。
]
#proof[
  初項に公差を $n - 1$ 回加える。
]
```

## 補足・注意・証明

- `remark(body, title: none)` は補足事項を表示します。
- `warning(body, title: none)` は注意事項を表示します。
- `proof(body, title: [証明], qed: [□])` は証明と末尾記号を表示します。`qed: none` で末尾記号を省略できます。

## `code-example(source, lang: none, title: none, numbered: true)`

ソース文字列または Typst の raw ブロックを受け取り、コード例を表示します。文字列には `lang` で言語を指定できます。

```typst
#code-example("print(42)", lang: "python", title: [出力])
```
