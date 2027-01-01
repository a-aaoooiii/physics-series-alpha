#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第6節の「管から流れ出す水」は、側面から出る水の速さが 1/s に比例することまで、第9節は div v = 0 の導出まで、確認問題6.3 は与えられた軸対称な場の発散まで。ここは、z によって変わる軸方向の速さから横向きの速度を決め、流線を壁の形にし、時間とともに変わらない流れの中で水が加速することまで進む。

// 図1：細くなる管。壁は s = a/√(1 + z/L)（横 z：1 目盛り L = 2.6 cm、縦 s：a = 1.25 cm の縮尺）
#let fig-pipe = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sz, sa) = (2.6, 1.25)
  let w(z) = sa / calc.sqrt(1 + z)
  let up = range(61).map(i => (sz * 3 * i / 60, w(3 * i / 60)))
  let dn = up.map(p => (p.at(0), -p.at(1))).rev()
  line(..up, ..dn, close: true, fill: c.blue-l, stroke: none)
  line(..up, stroke: (paint: c.ink, thickness: 1.4pt))
  line(..dn, stroke: (paint: c.ink, thickness: 1.4pt))
  // 軸
  line((-0.7, 0), (sz * 3 + 0.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dash-dotted"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sz * 3 + 0.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  // 速度の矢印（軸の上。長さは速さに比例）
  for z in (0.05, 0.75, 1.6) {
    arr((sz * z, 0), (sz * z + 0.34 * (1 + z), 0), color: c.orange, w: 1.3pt)
  }
  // 入り口の半径
  line((-0.22, 0), (-0.22, sa), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.32, sa / 2), anchor: "east", lab[$a$])
  // z = 0、3L
  for (z, tx) in ((0, [$z = 0$]), (3, [$z = 3 L$])) {
    line((sz * z, -w(z)), (sz * z, -sa - 0.18), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((sz * z, -sa - 0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // s と ŝ
  let (pz, ps) = (1.22, 0.55)
  line((sz * pz, 0), (sz * pz, ps), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((sz * pz, ps), radius: 0.045, fill: c.ink, stroke: none)
  content((sz * pz + 0.08, 0.27), anchor: "west", lab(size: 8.5pt)[$s$])
  arr((sz * pz, ps), (sz * pz, ps + 0.75), color: c.green, w: 1.1pt)
  content((sz * pz + 0.1, ps + 0.72), anchor: "west", lab(size: 8.5pt, fill: c.green)[$hat(bold(s))$])
  content((sz * 2.35, 0.98), anchor: "south", lab(size: 8pt)[管の壁])
})

#problem([1], level: "hyojun", title: [細くなる管の中の水], fuda: "15-1, 15-3, 15-6, 1-4", time: [30分], types: ([説明],))[
  $z$ 軸を中心とする、しだいに細くなる管の中を、水が $z$ 軸の正の向きに流れています（図1）。水は押しても縮まず、流れは時間とともに変わりません。壁との摩擦は無視します。

  $z$ 軸からの距離を $s$、$z$ 軸から垂直に外へ向かう単位ベクトルを $hat(bold(s))$ とします。$0 <= z <= 3 L$ での水の速度は、次の形で表されました（$v_0$ と $L$ は正の定数）。
  $ bold(v) = g(s) hat(bold(s)) + v_0 (1 + z / L) bold(e)_z $
  $g(s)$ は $s$ だけで決まる関数で、軸の上（$s -> 0$）でも限りなく大きくなることはありません。軸のまわりを回る成分はありません。

  #zu([1], fig-pipe, [細くなる管（軸を含む断面）。橙の矢印は、軸の上での水の速度。入り口 $z = 0$ での管の半径は $a$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　縮まない水の速度の場は、どの点でも $op("div") bold(v) = 0$ を満たします。このことから、$g(s)$ を求めなさい。],
    [(2)　入り口のふちの点（$z = 0$、$s = a$）を通る流線を、$s$ を $z$ の式で表して求めなさい。管の壁がこの形でなければならない理由を説明しなさい。また、（管の断面積）×（速度の $z$ 成分）が、どの断面でも同じ値になることを確かめなさい。],
    [(3)　軸の上を進む水の粒の加速度を、$z$ の式で求めなさい。また、$z = 0$ から $z = 3 L$ まで進むのにかかる時間を求めなさい。$a = 2.0$~cm、$L = 10$~cm、$v_0 = 1.0$~m/s のとき、$z = 30$~cm での管の半径と軸の上の速さ、$z = 0$ と $z = 30$~cm での加速度、かかる時間を、数値で答えなさい（$ln 4 = 1.39$）。],
    [(4)　どの場所でも、水の速度は時間とともに変わりません。それなのに、水の粒は加速しています。この2つが矛盾しない理由を説明しなさい。],
  )
]
