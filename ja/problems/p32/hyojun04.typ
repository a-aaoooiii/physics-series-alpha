#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「ディーゼルエンジンの圧縮」と到達テスト2(1) は、準静的な断熱圧縮。ここは、おもりを一度にのせる準静的でない圧縮で、途中の圧力が決まらないとき、始めと終わりだけで解く。おもりをどけたときに元へ戻らないことと、分けてのせると可逆に近づくことまで見る。

// 図1：断熱壁の筒と軽いピストン。(a) おもり1つでつり合う (b) 同じおもりをもう1つのせた瞬間
#let fig-piston = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cyl(ox, h, nw, name) = {
    rect((ox, 0), (ox + 2.0, h), fill: c.blue-l, stroke: none)
    line((ox, 2.9), (ox, 0), (ox + 2.0, 0), (ox + 2.0, 2.9), stroke: (paint: c.ink, thickness: 2.2pt))
    rect((ox + 0.04, h), (ox + 1.96, h + 0.16), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    for k in range(nw) {
      rect((ox + 0.62, h + 0.16 + 0.42 * k), (ox + 1.38, h + 0.56 + 0.42 * k), fill: if k == 0 { c.orange-l } else { white }, stroke: (paint: c.orange, thickness: 0.9pt))
    }
    content((ox + 1.0, 2.98), anchor: "south", lab(size: 8pt, fill: c.sub)[真空])
    content((ox + 1.0, -0.14), anchor: "north", lab(size: 8.5pt, name))
  }
  cyl(0, 1.7, 1, [(a) はじめ])
  content((1.0, 0.85), anchor: "center", lab(size: 8.5pt)[$P_1$、$V_1$、$T_1$])
  cyl(4.6, 1.7, 2, [(b) もう1つのせた瞬間])
  content((5.6, 0.85), anchor: "center", lab(size: 8.5pt, fill: c.blue)[気体])
  content((-0.18, 1.78), anchor: "east", lab(size: 8pt)[ピストン])
  content((-0.18, 0.5), anchor: "east", lab(size: 8pt)[断熱壁の筒])
  arr((7.0, 2.3), (7.0, 1.5), color: c.red, w: 1.1pt)
  content((7.12, 1.9), anchor: "west", lab(size: 8pt, fill: c.red)[下がり始める])
})

#problem([4], level: "hyojun", title: [おもりを一度にのせる、分けてのせる], fuda: "32-3, 32-4, 32-9", time: [35分], types: ([説明],))[
  断熱壁の筒を立てて2原子の理想気体 $n$~mol（$C_V = (5 \/ 2) n R$）を入れ、熱を通さない軽いピストンでふたをします。ピストンは筒と摩擦なく動き、ピストンの外側は真空です。ピストンにおもりを1つのせると、圧力 $P_1$、体積 $V_1$、温度 $T_1$ でつり合いました（図1の (a)）。ピストンの重さは無視できます。

  #zu([1], fig-piston, [(a) おもり1つでつり合っている。(b) 同じおもりをもう1つ、一度にのせた瞬間。このあとピストンは下がり、ゆれてから止まる。])

  必要なら、次の値を使いなさい。
  $ ln 2 = 0.69315, quad ln 3 = 1.09861, quad ln 7 = 1.94591, quad ln 23 = 3.13549, quad 2^(2 \/ 7) = 1.219 $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　同じおもりをもう1つ、一度にのせて手を放します。ピストンは下がり、上下にゆれてから止まります。止まったあとの気体の温度と体積は、$T_1$、$V_1$ の何倍ですか。同じ気体を、準静的な断熱過程で圧力 $2 P_1$ まで押し縮めたときの値とも比べなさい。],
    [(2)　(1) の変化で、気体のエントロピーはどれだけ増えましたか。$n R$ を単位にして求めなさい。],
    [(3)　続けて、(1) で足したほうのおもりだけを、いまの高さのまま、すばやく横へどけます。ピストンが再び止まる高さは、はじめの (a) より上ですか、下ですか。足したおもり（のせたときの高さと比べます）、残したおもり、気体のエネルギーが、(a) と比べてどれだけ変わったかも、$P_1 V_1$ を単位にして答えなさい。],
    [(4)　はじめの (a) の状態から、もう一度始めます。(1) で足したおもりを、重さが半分ずつの2つに分けます。1つをのせて、ピストンが止まるのを待ってから、もう1つをのせます。終わりの温度と、気体のエントロピーの増加を求め、(1)、(2) と比べなさい。もっと細かく分けていくとどうなるかを、(3) と結びつけて説明しなさい。],
  )
]
