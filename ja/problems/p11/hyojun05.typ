#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.3 は、手が弦の端に加える力 ZV を求める。確認問題8.4・ステップ5 は自由端と固定端の反射。ここは、端に速さに比例する抵抗をつけ、はね返る割合が係数で変わること、受けとるエネルギーを直接計算して保存を確かめること、反射をなくす条件の意味を扱う。

// 図1：右端の輪に、速さに比例する抵抗力がはたらく弦
#let fig-damper = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let L = 8.0
  let F(X) = 0.95 * calc.exp(-calc.pow((X - 3.0) / 0.62, 2))
  line((-0.2, 0), (L + 1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 1.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 棒（油を塗った部分に色）
  rect((L - 0.13, -1.05), (L + 0.13, 1.15), fill: c.orange-l, stroke: none)
  line((L, -1.05), (L, 1.15), stroke: (paint: c.sub, thickness: 1.6pt))
  curve(X => (X, F(X)), 0, L, n: 220, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((L, 0), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 1.4pt))
  arr((3.75, 0.75), (4.85, 0.75), color: c.blue, w: 0.9pt)
  content((4.95, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$f(x - v t)$、速さ $v$])
  content((L + 0.25, 0.32), anchor: "west", lab(size: 8.5pt, fill: c.red)[軽い輪])
  content((L + 0.25, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.orange)[油を塗った棒])
  content((L - 0.2, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((1.0, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.blue)[弦（インピーダンス $Z$）])
})

#problem([5], level: "hyojun", title: [波を吸いこむ端], fuda: "11-7, 11-8, 3-3", time: [35分], types: ([説明],))[
  左へどこまでも長い弦（$x < 0$）があります。張力は $S$、波の速さは $v$、波のインピーダンスは $Z = S \/ v$ です。右端 $x = 0$ には、質量の無視できる輪がついていて、弦に垂直な棒に沿って動けます。棒には粘りけのある油が塗ってあり、輪には、速さに比例する抵抗力 $-b partial u \/ partial t$ がはたらきます（$u(x, t)$ は弦に垂直な向きのずれ、$b$ は正の定数で単位は kg/s）。

  左から、右へ進む山 $u = f(x - v t)$ が来ます（図1）。山の幅は限られていて、山が着く前には、端の近くの弦はまっすぐで止まっています。傾きは小さく、重力は無視できます。

  #zu([1], fig-damper, [右端の輪に、速さに比例する抵抗力がはたらく弦。左から山が来る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　端 $x = 0$ の条件を書き、はね返って左へ進む波が
      $ r f(-x - v t), quad r = (Z - b) / (Z + b) $
      であることを示しなさい。$f$ は正弦波とは限りません。],
    [(2)　輪が抵抗力に逆らって動くとき、端が波から受けとる仕事率は $b (partial u \/ partial t)^2$ です。これをすべての時刻について積分したエネルギーは、山が運んできたエネルギーの何倍ですか。$Z$ と $b$ で表し、$1 - r^2$ と一致することを確かめなさい。],
    [(3)　$b = 0$ でも $b -> infinity$ でも、端がエネルギーをまったく受けとらないのはなぜですか。また、$b = Z$ のとき反射が消える理由を、「右にも同じ弦がどこまでも続いている場合」と比べて説明しなさい。],
    [(4)　$Z = 0.20$~kg/s の弦で、はね返る山の高さを、来た山の高さの1割以下にしたいとします（上下の向きは問いません）。$b$ をどの範囲に選べばよいですか。このとき、端が受けとるエネルギーは、来たエネルギーの少なくとも何%ですか。],
  )
]
