#import "../dev/lib.typ": *

#show: template.with(title: [数学ノート], author: [Nyayuta])

= 数列

#definition(title: [等差数列])[
  隣り合う項の差が一定である数列を等差数列という。
]

#theorem(title: [一般項])[
  初項 $a_1$、公差 $d$ の等差数列の第 $n$ 項は
  $ a_n = a_1 + (n - 1)d $
  である。
]

#proof[
  初項に公差を $n - 1$ 回加えると、第 $n$ 項になる。
]

#example[
  初項が $3$、公差が $2$ のとき、第 $5$ 項は $11$。
]

#remark[添字は $1$ から始める。]
#warning[等比数列と混同しないこと。]

#code-example("def term(a, d, n):\n    return a + (n - 1) * d", lang: "python", title: [一般項の計算])
