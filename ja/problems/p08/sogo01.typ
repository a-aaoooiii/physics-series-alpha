#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の例題と到達テスト6 は、両端を壁につないだ2つのおもり。ここは3つのおもりの輪で、動かしても元に戻す力のない向きがあり（つり合いの解がない・無数にある）、同じ角振動数の動きが2つあるので、実数の基底と複素数の基底のどちらでも運動をばらばらにできる。和が0の組の全体は、確認問題4.3 のように基底を探すのではなく、(2) の解の条件と階数から、K をかけた先の全体として調べる。第9節の円運動は、質点の軌道ではなく、輪を回る「ずれの山」として現れる。

// 図1：輪につながれた3つのおもり（上から見た図）。おもり1が右、反時計回りに2、3
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.98
  let P(a, l) = (l * calc.cos(a), l * calc.sin(a))
  circle((0, 0), radius: r, stroke: (paint: c.line, thickness: 0.6pt))
  // ばね（輪にそったジグザグ）
  for i in range(3) {
    let a0 = 120deg * i + 14deg
    let a1 = 120deg * (i + 1) - 14deg
    let n = 14
    let pts = (P(a0, r), P(a0 + 8deg, r))
    for k in range(n) {
      let a = a0 + 8deg + (a1 - a0 - 16deg) * (k + 0.5) / n
      pts.push(P(a, r + if calc.rem(k, 2) == 0 { 0.1 } else { -0.1 }))
    }
    pts.push(P(a1 - 8deg, r)); pts.push(P(a1, r))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  for i in range(3) {
    let a = 120deg * i
    let q = P(a, r)
    circle(q, radius: 0.22, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content(q, lab(size: 8.5pt, fill: c.blue)[#(i + 1)])
    // ずれの正の向き（反時計回り）
    let b = r + 0.38
    let aa = P(a - 4deg, b)
    let bb = P(a + 22deg, b)
    arc((0, 0), start: a - 4deg, stop: a + 22deg, radius: b, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  }
  content((r + 0.48, 0.42), anchor: "west", lab(size: 8.5pt, fill: c.red)[$u_1$])
  content(P(144deg, r + 0.5), anchor: "east", lab(size: 8.5pt, fill: c.red)[$u_2$])
  content(P(262deg, r + 0.55), anchor: "west", lab(size: 8.5pt, fill: c.red)[$u_3$])
  content((0, 0), lab(size: 8pt, fill: c.sub)[ばね定数 $k$])
})

#problem([1], level: "sogo", title: [輪につながれた3つのおもり], fuda: "8", secs: "8-1, 8-2, 8-4, 8-5, 8-6, 8-7, 8-8, 8-9, 8-10", time: [120分], types: ([長い計算], [作図], [説明]))[
  水平に置いたなめらかな輪にそって、質量 $m$ の3つのおもり1、2、3が動きます。おもりは、ばね定数 $k$ の同じ3本のばねで、輪にそって1周つながれています（図1）。ばねは輪にそって伸び縮みし、質量は無視できます。つり合いの位置では、どのばねも自然の長さです。つり合いの位置からの、輪にそったずれを、反時計回りを正として $u_1$、$u_2$、$u_3$ とし、$bold(u) = (u_1, u_2, u_3)$ と書きます。$bold(u)''$ は、時刻 $t$ での2階微分です。

  #zu([1], fig1, [上から見た輪。赤い矢印は、ずれの正の向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　運動方程式が、次の形にまとめられることを示しなさい。
      $ m bold(u)'' = -k K bold(u), quad K = mat(2, -1, -1; -1, 2, -1; -1, -1, 2) $],
    [(2)　おもりに、輪にそった一定の力 $bold(b) = (b_1, b_2, b_3)$ を加えて、つり合わせます。つり合いの式を掃き出し法で調べ、解があるための $bold(b)$ の条件と、$bold(b) = (F, -F, 0)$ のときのすべての解を求めなさい。また、$det K$ の値と $K$ の階数を答え、その意味を、おもりの動きで説明しなさい。],
    [(3)　$K bold(u) = bold(0)$ の解の全体と、$K bold(u)$ の形のベクトルの全体は、それぞれ何次元の、どんなベクトル空間ですか。また、$(1, 1, 1)$、$(1, 0, 0)$、$(0, 1, 0)$ を、この順に、ふつうの内積でグラム-シュミットの直交化をすると、次の3つになることを示しなさい。
      $ bold(e)_0 = 1 / sqrt(3) (1, 1, 1), quad bold(e)_1 = 1 / sqrt(6) (2, -1, -1), quad bold(e)_2 = 1 / sqrt(2) (0, 1, -1) $],
    [(4)　$bold(e)_0$、$bold(e)_1$、$bold(e)_2$ を列に並べた行列を $Q$ とします。$Q^upright(T) K Q$ が、対角に0、3、3がこの順に並び、ほかが0の行列になることを示しなさい。],
    [(5)　3つとも止まっているとき、おもり1だけを、時刻0に速さ $v_0$ で正の向きにはじきます。$u_1$、$u_2$、$u_3$ を $t$ の式で表し（$omega = sqrt(3 k \/ m)$ とします）、$u_1$ と $u_2$ のグラフを描きなさい。また、おもり1が負の向きに動く時間があることを示しなさい。],
    [(6)　$(u_1, u_2, u_3)$ を $(u_3, u_1, u_2)$ に移す行列を $S$ とします。$S$ が直交行列で、$det S = 1$、$S^3 = I$、$S K = K S$ であることを示しなさい。また、$S K = K S$ の意味を、輪の上のおもりの並び方から説明しなさい。],
    [(7)　$w = ee^(2 pi ii \/ 3)$ とし、次の2つを考えます。
      $ bold(c)_+ = 1 / sqrt(3) (1, w, w^2), quad bold(c)_- = 1 / sqrt(3) (1, w^2, w) $
      $bold(e)_0$、$bold(c)_+$、$bold(c)_-$ を列に並べた行列 $U$ がユニタリ行列で、$U^dagger K U$ も、対角に0、3、3が並び、ほかが0の行列になることを示しなさい。],
    [(8)　複素振幅の組が $sqrt(3) A bold(c)_+$（$A$ は正の定数）の振動 $bold(u)(t) = op("Re") [sqrt(3) A bold(c)_+ ee^(-ii omega t)]$ について、$u_1$、$u_2$、$u_3$ を $cos$ で表し、ずれの山が輪をどちら回りに回るかを答えなさい。また、この動きの $bold(e)_1$、$bold(e)_2$ の向きの成分を $q_1$、$q_2$ とすると、平面の点 $(q_1, q_2)$ はどう動きますか。],
    [(9)　1周の長さ $L$ の輪の上の位置を $x$（$0 <= x <= L$）とし、輪の上の関数に、内積 $integral_0^L f(x) g(x) dif x$ を使います。$1$、$cos(2 pi x \/ L)$、$sin(2 pi x \/ L)$ がたがいに直交することと、$x = 0$、$L \/ 3$、$2 L \/ 3$ での値の組が、順に $bold(e)_0$、$bold(e)_1$、$bold(e)_2$ の数倍になることを示しなさい。また、この3点での値だけでは $cos(4 pi x \/ L)$ と $cos(2 pi x \/ L)$ を見分けられないことを示し、その理由を次元を使って説明しなさい。],
  )
]
