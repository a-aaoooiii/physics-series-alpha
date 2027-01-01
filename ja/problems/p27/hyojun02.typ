#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の例題と確認問題2.3 は線密度が場所で変わる弦で、端の条件は固有値によらない。ここは質量が右端の1点に集まり、端の条件に固有値が入る。端の項の計算をやり直して、直交の重みが質量であることを読み、重いおもりのときの振動数を近似する。

// 図1：左端を固定し、右端を質量 M の輪につないだ弦（ずれは大きく描いた）
#let fig-load = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 6.0
  let k = 0.86 / W
  let A = 1.35
  let f(x) = A * calc.sin(k * x)
  line((0, 0), (W + 0.5, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 左の壁
  line((0, -0.45), (0, 0.45), stroke: 1pt + c.ink)
  for i in range(5) { line((0, 0.4 - i * 0.18), (-0.14, 0.26 - i * 0.18), stroke: 0.5pt + c.sub) }
  // 右の棒
  line((W, -0.75), (W, 1.75), stroke: 1.6pt + c.sub)
  content((W + 0.12, 1.62), anchor: "west", lab(size: 8pt, fill: c.sub)[なめらかな棒])
  curve(t => (t, f(t)), 0, W, n: 60, stroke: 1.3pt + c.blue)
  rect((W - 0.13, f(W) - 0.13), (W + 0.13, f(W) + 0.13), radius: 0.05, fill: c.orange-l, stroke: 1.1pt + c.orange)
  content((W + 0.22, f(W)), anchor: "west", lab(fill: c.orange)[輪（質量 $M$）])
  content((2.6, 0.95), lab(fill: c.blue)[張力 $T$、線密度 $rho$])
  arr((3.9, 0.02), (3.9, f(3.9) - 0.03), color: c.ink, w: 0.7pt, s: 0.4)
  content((4.0, 0.33), anchor: "west", lab[$u(x, t)$])
  content((0, -0.55), anchor: "north", lab(size: 8pt)[$x = 0$])
  content((W, -0.8), anchor: "north", lab(size: 8pt)[$x = L$])
})

#problem([2], level: "hyojun", title: [弦の先のおもり：重みは、質量そのもの], fuda: "27-2, 11-5", time: [35分], types: ([作図], [説明]))[
  長さ $L$、線密度 $rho$（全質量は $m = rho L$）の弦を、張力 $T$ で張ります。左端 $x = 0$ は固定し、右端 $x = L$ は、なめらかな棒にそって上下に動く質量 $M$ の輪につなぎます（図1）。弦の上下のずれを $u(x, t)$ とし、傾きは小さく、重力は無視します。弦は $rho partial^2 u \/ partial t^2 = T partial^2 u \/ partial x^2$ に従います。

  1つの角振動数 $omega$ で振動する形を $u = X(x) cos omega t$ とします。左端の条件から $X = sin k x$（$k = omega sqrt(rho \/ T)$）です。$y = k L$、$mu = M \/ m$ とおきます。

  #zu([1], fig-load, [左端を固定し、右端を輪につないだ弦。ずれは大きく描いてある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　輪の運動方程式から、右端の条件が $T X'(L) = omega^2 M X(L)$ になることを導き、これが $cot y = mu y$ と書けることを示しなさい。],
    [(2)　(1) の条件には $omega$ が入っているので、「端の条件が固有値によらないときの直交性」は、そのままでは使えません。角振動数の違う2つの形 $X_j$、$X_n$ について、両端の項を計算し直して、次の式を示しなさい。
    $ rho integral_0^L X_j X_n dif x + M X_j (L) X_n (L) = 0 $
    また、この式の「重み」が何を表しているかを説明しなさい。],
    [(3)　$0 < y < 3 pi$ で $cot y$ と $mu y$ のグラフを描き、$n$ 番目の解 $y_n$ が $(n - 1) pi$ と $(n - 1 \/ 2) pi$ のあいだにあることを説明しなさい。また、$mu -> 0$ と $mu -> infinity$ で $y_n$ がどこへ近づくかを読み、それぞれどんな振動になるかを言葉で説明しなさい。],
    [(4)　おもりが弦よりずっと重いとき、$y$ が小さければ $tan y approx y + y^3 \/ 3$ であることを使って、いちばん低い角振動数が
    $ omega_1^2 approx T / (L (M + m \/ 3)) $
    となることを示しなさい。弦の質量の3分の1だけがおもりに加わる理由も説明しなさい。$mu = 1$ のとき、この近似の $y_1$ を、正しい値 $0.860$ と比べなさい（$sqrt(3) approx 1.732$）。],
  )
]
