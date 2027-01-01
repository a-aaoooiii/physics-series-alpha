#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.3・5.4 は、いつも安定なつり合い（壁のばね、つるした振り子）。確認問題10.3 の行列 (2 −1; −1 1) とも違う行列。ここは立てた棒で、重力が倒す向きにはたらき、ばねの強さで安定と不安定が入れかわる。境目と、倒れ始める向きを求める。

// 図1：下の端を軸に倒れる、2本の軽い棒。ばねはいつも水平
#let fig-rods = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.3
  let spring(x0, x1, y, nm) = {
    let n = 10
    let pts = ((x0, y), (x0 + 0.15, y))
    for j in range(n) { pts.push((x0 + 0.15 + (x1 - x0 - 0.3) * (j + 0.5) / n, y + if calc.rem(j, 2) == 0 { 0.1 } else { -0.1 })) }
    pts.push((x1 - 0.15, y))
    pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
    content(((x0 + x1) / 2, y + 0.18), anchor: "south", lab[#nm])
  }
  line((-2.6, 0), (5.2, 0), stroke: (paint: c.sub, thickness: 0.9pt))
  for i in range(16) { line((-2.45 + 0.5 * i, 0), (-2.65 + 0.5 * i, -0.17), stroke: (paint: c.sub, thickness: 0.4pt)) }
  rect((-2.6, 0), (-2.35, 2.9), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  let X = (0, 3.2)
  let an = (8, 13)
  let tops = range(2).map(i => (X.at(i) + L * calc.sin(an.at(i) * 1deg), L * calc.cos(an.at(i) * 1deg)))
  let y = 2.26
  spring(-2.35, tops.at(0).at(0) - 0.19, y, [$5 k$])
  spring(tops.at(0).at(0) + 0.19, tops.at(1).at(0) - 0.19, y, [$6 k$])
  for i in range(2) {
    let x0 = X.at(i)
    let p = tops.at(i)
    line((x0, 0), (x0, 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((x0, 0), p, stroke: (paint: c.blue, thickness: 1.4pt))
    circle((x0, 0), radius: 0.07, fill: c.ink, stroke: none)
    circle(p, radius: 0.19, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    content((p.at(0), p.at(1)), lab(size: 8pt, fill: c.orange)[#(i + 1)])
    arc((x0, 0), start: 90deg, stop: (90 - an.at(i)) * 1deg, radius: 1.35, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
    content((x0 - 0.08, 1.35), anchor: "east", lab(fill: c.red)[$theta_#(i + 1)$])
    content((x0 + 0.42 + 0.06 * i, 0.85), anchor: "west", lab(fill: c.blue)[$ell$])
  }
})

#problem([6], level: "hyojun", title: [並べて立てた棒を、ばねで支える], fuda: "9-5, 9-7, 2-8", time: [35分], types: ([説明],))[
  床の上に、長さ $ell$ の軽い棒を2本立てます。棒は、下の端を軸にして、同じ鉛直な面の中で、なめらかに回転できます。それぞれの先に質量 $m$ のおもりをつけます。おもり1は、ばね定数 $5 k$ のばねで左の壁に、おもり2は、ばね定数 $6 k$ のばねでおもり1につなぎます（図1）。棒がまっすぐ立っているとき、どちらのばねも自然の長さです。棒が鉛直からかたむく角を $theta_1$、$theta_2$（右向きを正）とします。ばねは十分に長く、いつも水平だとみなします。重力の加速度の大きさを $g$ とし、$s = k ell \/ (m g)$ とおきます。

  #zu([1], fig-rods, [2本の棒とばね（かたむきは大きく描いてある）。棒は、放っておけば倒れる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　角が小さいとき、ポテンシャルエネルギーを角の2次まで求め、次の形に書きなさい。$bold(theta) = (theta_1, theta_2)$ で、実対称行列 $A$ の成分は $s$ で表しなさい。
      $ U = 1 / 2 m g ell bold(theta)^upright(T) A bold(theta) + "（定数）" $],
    [(2)　2本の棒がまっすぐ立っているつり合いが安定になる $s$ の範囲を、$A$ の固有値を使う方法と、「1行1列の成分が正で、行列式も正」を使う方法の2通りで求めなさい。おもり1だけ（おもり2とそのばねがない）のときの範囲と比べ、違いが出る理由を説明しなさい。],
    [(3)　$s$ が (2) の範囲をわずかに下回ると、棒は倒れ始めます。2つのおもりのずれが同じ割合を保ったまま大きくなっていく倒れ方では、おもり2のずれは、おもり1のずれの何倍ですか。],
    [(4)　おもり2を、ばね定数 $5 k$ のばねで右の壁にもつなぎます（まっすぐ立っているとき、自然の長さ）。安定になる $s$ の範囲を求め、いちばん倒れやすいのはどんな動きか、真ん中のばねが役に立っているかを答えなさい。また、$s = 2 \/ 5$ のとき、2つの基準振動の角振動数を $g$ と $ell$ で表しなさい。],
  )
]
