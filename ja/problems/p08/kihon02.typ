#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.2 は、x 軸と直線 y = x の折り返しを1回ずつ、決まった角で計算する。第8節ステップ4 は、直交行列の分類の中で折り返しの行列に触れるだけ。ここは、鏡の角を文字にして「折り返し2回は、あいだの角の2倍の回転」を示し、直角に立てた2枚の鏡が、どの向きの光も来た向きへ返す理由と、直角だけが当たる順番によらない理由を、光の道すじの図と合わせて説明する。

// 図1：左は、x 軸と角 α をなす鏡に当たって返る光。右は、進む向きのベクトル d と、それを鏡の直線について折り返した d'
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 25deg
  let dir(a, r) = (r * calc.cos(a), r * calc.sin(a))
  let add(p, q) = (p.at(0) + q.at(0), p.at(1) + q.at(1))
  // 左：鏡と光。進む向きは −50°、返った向きは 2α + 50° = 100°
  let O = (0, 0)
  let (din, dout) = (-50deg, 2 * al + 50deg)
  line(add(O, dir(al + 180deg, 1.9)), add(O, dir(al, 2.3)), stroke: (paint: c.ink, thickness: 2pt))
  line((-1.2, -0.56), (2.5, -0.56), stroke: (paint: c.sub, thickness: 0.5pt))
  content((2.55, -0.56), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$ 軸の向き])
  arc((-1.2 + 0.85, -0.56), start: 0deg, stop: al, radius: 0.85, stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.1, -0.33), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$alpha$])
  arr(dir(din + 180deg, 2.0), dir(din + 180deg, 0.06), color: c.blue, w: 1.2pt)
  arr((0, 0), dir(dout, 2.0), color: c.red, w: 1.2pt)
  content(add(dir(al, 2.3), (0.08, 0.02)), anchor: "west", lab[鏡])
  content(add(dir(din + 180deg, 2.0), (-0.08, 0)), anchor: "east", lab(fill: c.blue)[来る光])
  content(add(dir(dout, 2.0), (0.16, 0)), anchor: "west", lab(fill: c.red)[返る光])
  // 右：進む向きのベクトル
  let P = (6.6, 0.35)
  let r = 1.55
  line(add(P, dir(al + 180deg, 0.9)), add(P, dir(al, 2.3)), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  arr(P, add(P, dir(din, r)), color: c.blue, w: 1.2pt)
  arr(P, add(P, dir(dout, r)), color: c.red, w: 1.2pt)
  line(add(P, dir(din, r)), add(P, dir(dout, r)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content(add(P, add(dir(din, r), (0.1, -0.05))), anchor: "west", lab(fill: c.blue)[来る光の進む向き $bold(d)$])
  content(add(P, add(dir(dout, r), (0.18, 0.12))), anchor: "west", lab(fill: c.red)[返る光の進む向き $S(alpha) bold(d)$])
  content(add(P, add(dir(al, 2.3), (0.08, 0.02))), anchor: "west", lab[鏡に平行な直線])
})

#problem([2], level: "kihon", title: [直角に立てた2枚の鏡], fuda: "8-2", time: [20分], types: ([作図],))[
  平面の中を光が進みます。平らな鏡は、この平面では直線です。光が鏡に当たると、進む向きのベクトルは、鏡に平行な成分がそのままで、鏡に垂直な成分だけが符号を変えます（反射の法則）。つまり、進む向きのベクトルは、鏡に平行な直線について折り返されます（図1）。$x$ 軸から反時計回りに測って角 $alpha$ をなす直線についての、この折り返しの行列を $S(alpha)$ と書くことにします。

  #zu([1], fig-k02, [左：鏡に当たって返る光。右：進む向きのベクトルだけを取り出したもの。鏡に平行な直線（破線）について折り返される。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　基本ベクトル $bold(e)_x = (1, 0)$ と $bold(e)_y = (0, 1)$ の行き先を図に描いて、$S(alpha)$ を求めなさい。],
    [(2)　光が、角 $alpha$ の鏡に当たり、続けて角 $beta$ の鏡に当たりました。2回の折り返しを合わせた操作は、角 $2(beta - alpha)$ の回転であることを、行列の積で示しなさい。],
    [(3)　$x$ 軸の $x > 0$ の部分と、$y$ 軸の $y > 0$ の部分に鏡を立てます。向き $(-2, -1)$ に進む光が、先に $x$ 軸の鏡の点 $(3, 0)$ に当たる場合と、先に $y$ 軸の鏡の点 $(0, 1)$ に当たる場合について、2枚目の鏡に当たって出ていくまでの道すじを、それぞれ描きなさい。また、光がどの向きから来ても、2枚に1回ずつ当たれば、来た向きへ平行に返る理由を、(2) を使って説明しなさい。],
    [(4)　2枚の鏡のなす角を $60 degree$ に変えて、$x$ 軸の向きと、そこから $60 degree$ の向きに立てます。2回の折り返しを合わせた操作は、当たる順番で変わりますか。また、当たる順番を変えても操作が同じになるのは、なす角が $90 degree$ のときに限ることを説明しなさい。ただし、なす角は $0 degree$ より大きく $180 degree$ より小さいとします。],
  )
]
