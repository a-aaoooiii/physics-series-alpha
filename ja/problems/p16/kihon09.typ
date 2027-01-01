#import "/template/companion.typ": *
// 本編との違い：確認問題7.1(1) は、成分で書いた f と E で、公式と直接の計算を比べる。ここは成分をいっさい書かずに公式だけをつなぎ、1つの場が「回転の形」と「勾配の形」の両方に書けることを見つける。

#problem([9], level: "kihon", title: [成分を書かずに、公式だけで], fuda: "16-7, 4-3", time: [20分], types: ([説明],))[
  この問題では、ベクトルの成分を書かずに、次の公式だけを使って計算します。$bold(r)$ は位置ベクトル、$r = |bold(r)|$、$hat(bold(r)) = bold(r) \/ r$ で、$bold(omega)$ は場所によらない定ベクトルです。考える範囲は、原点を除いた $r > 0$ とします。
  - 積の微分の公式：
    $ op("div") (f bold(E)) = f op("div") bold(E) + nabla f dot bold(E), quad op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E) $
    $ op("div") (bold(E) times bold(F)) = bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F), quad nabla (f g) = f nabla g + g nabla f $
  - 位置ベクトルの公式：
    $ op("div") bold(r) = 3, quad op("rot") bold(r) = bold(0), quad nabla f(r) = f'(r) hat(bold(r)), quad nabla (bold(omega) dot bold(r)) = bold(omega), quad op("rot") (bold(omega) times bold(r)) = 2 bold(omega) $
  - ベクトル三重積：$bold(a) times (bold(b) times bold(c)) = bold(b) (bold(a) dot bold(c)) - bold(c) (bold(a) dot bold(b))$

  $f(r)$ はなめらかな関数、$f'$ は $r$ での微分です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$n$ を定数として、$op("div") (r^n bold(r)) = (n + 3) r^n$ を示しなさい。また、$op("rot") (f(r) bold(r)) = bold(0)$ を示しなさい。],
    [(2)　$op("div") (f(r) thin bold(omega) times bold(r)) = 0$ を示しなさい。],
    [(3)　次の式を示しなさい。
      $ op("rot") ((bold(omega) times bold(r)) / r^3) = (3 (bold(omega) dot hat(bold(r))) hat(bold(r)) - bold(omega)) / r^3 $],
    [(4)　(3) の右辺の場を $bold(B)$ とします。$bold(B) = -nabla (bold(omega) dot bold(r) \/ r^3)$ でもあることを示しなさい。このように、「回転の形」と「勾配の形」の両方に書ける場では、発散と回転はどうなっていますか。理由も答えなさい（理由には、上の公式のほかに、回転の形の場や勾配の場でいつも成り立つ性質を使ってかまいません）。],
  )
]
