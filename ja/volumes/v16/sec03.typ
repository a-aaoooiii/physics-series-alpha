#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：面を 3×3 の小さな正方形に分け、それぞれを反時計回りにたどる（小さな矢印）。
// 内側の辺は、となりの正方形どうしで逆向きにたどるので打ち消し、外側の縁（青の太線）だけが残る。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.2
  let n = 3
  let off = 0.13
  for i in range(n) {
    for j in range(n) {
      let x0 = i * s
      let y0 = j * s
      rect((x0, y0), (x0 + s, y0 + s), stroke: (paint: c.line, thickness: 0.5pt))
      let m = s / 2
      arr((x0 + m - 0.14, y0 + off), (x0 + m + 0.14, y0 + off), color: c.orange, w: 0.8pt, s: 0.45)
      arr((x0 + s - off, y0 + m - 0.14), (x0 + s - off, y0 + m + 0.14), color: c.orange, w: 0.8pt, s: 0.45)
      arr((x0 + m + 0.14, y0 + s - off), (x0 + m - 0.14, y0 + s - off), color: c.orange, w: 0.8pt, s: 0.45)
      arr((x0 + off, y0 + m + 0.14), (x0 + off, y0 + m - 0.14), color: c.orange, w: 0.8pt, s: 0.45)
    }
  }
  rect((0, 0), (n * s, n * s), stroke: (paint: c.blue, thickness: 1.4pt))
  content((n * s + 0.15, n * s / 2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[縁 $C$])
  content((n * s / 2, -0.15), anchor: "north", lab(size: 8.5pt, fill: c.sub)[面 $S$ を小さな正方形に分ける])
})

// 図3.2：同じ縁（半径 R の円、反時計回り）をもつ2つの面。斜めから見た図（(x, y, z) → (x, 0.35y + z)）。
// (a) 平らな円板（法線は上向きの e_z）、(b) 半球（法線は外向き）。手前の縁の矢印は右向き（上から見て反時計回り）。
#let cap-panel(dome) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let k = 0.35
  let ell(u) = (R * calc.cos(u), k * R * calc.sin(u))
  if not dome {
    // 円板を薄く塗る
    line(..range(73).map(i => ell(i * 5deg)), fill: c.blue.lighten(85%), stroke: none, close: true)
  } else {
    // 見えている半球の面（上半分の円と、手前の縁のあいだ）を薄く塗る
    line(..range(37).map(i => (R * calc.cos(i * 5deg), R * calc.sin(i * 5deg))), ..range(37).map(i => ell(180deg + i * 5deg)), fill: c.blue.lighten(85%), stroke: none, close: true)
    curve(u => (R * calc.cos(u), R * calc.sin(u)), 0, calc.pi, n: 60, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  // 縁：奥の半分は破線、手前の半分は実線
  curve(ell, 0, calc.pi, n: 40, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  curve(ell, calc.pi, 2 * calc.pi, n: 40, stroke: (paint: c.blue, thickness: 1.1pt))
  arr((-0.15, -k * R), (0.2, -k * R), color: c.blue, w: 1.1pt, s: 0.6)
  content((R + 0.1, -0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$C$])
  if not dome {
    arr((0, 0), (0, 0.95), color: c.red, w: 1pt)
    content((0.08, 0.92), anchor: "west", lab(size: 8.5pt, fill: c.red)[$hat(bold(n)) = bold(e)_z$])
  } else {
    let a = 55deg
    let p = (R * calc.cos(a), R * calc.sin(a))
    arr(p, (p.at(0) + 0.6 * calc.cos(a), p.at(1) + 0.6 * calc.sin(a)), color: c.red, w: 1pt)
    content((p.at(0) + 0.62 * calc.cos(a) + 0.05, p.at(1) + 0.6 * calc.sin(a)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$hat(bold(n))$])
  }
})

#opener(no: 3, title: [ストークスの定理], subtitle: [縁の循環を、面の上の回転で数える])

#goals(time: [80〜100分],
  [面を小さな面に分けると内側の辺の線積分が打ち消し合うことから、#strong[ストークスの定理] $integral.cont_C bold(E) dot dif bold(r) = integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S$ を導き、縁の向きと面の向きの関係を説明できる],
  [平面の場合の#strong[グリーンの定理]を書き、縁の線積分で面積を求められる],
  [同じ縁をもつ違う面で、回転の面積分が同じになることを確かめ、計算の楽な面を選べる],
)

#prereq[第1・2節（循環、回転）、第15巻第4・5節（ガウスの定理を小さな箱から導く手順、面要素と面積分）、第5巻第6・7節（重積分、極座標と球座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節では、小さな道の循環が「回転 $times$ 面積」で書けることを見ました。では、大きな道の循環はどうなるでしょうか。

第15巻では、大きな箱を小さな箱に分けると、となりの箱どうしで流束が打ち消し、外側の面の流束だけが残ることから、ガウスの定理を導きました。同じ考えを、面と縁で使います。

その結果が#strong[ストークスの定理]です。閉じた道の循環が、その道を縁とする面の上の回転の面積分に等しい、という定理です。

電磁気学では、この定理で、アンペールの法則とファラデーの法則を、線積分の形と、各点で成り立つ微分の形とのあいだで行き来します。

#recall(src: [第15巻第4・5節、第5巻第6・7節])[
  - 面積分（第15巻第5節）：面 $S$ を小さな部分に分け、その面積（面要素）$dif S$ に、その場所での $bold(E) dot hat(bold(n))$（$hat(bold(n))$ は単位法線ベクトル）をかけて足し合わせたものが、流束 $integral_S (bold(E) dot hat(bold(n))) dif S$ です。法線の向きを逆にとると、符号が変わります。閉じた面では $integral.surf_S$ と書きました。
  - ガウスの定理の導き方（第15巻第4節）：領域を小さな箱に分けると、となりの箱が共有する面では、外向きの法線が逆向きなので流束が打ち消し、外側の面の流束だけが残りました。
  - 球面の面要素（第15巻第5節）：半径 $R$ の球面の上では、球座標（第5巻第7節）の角 $theta$、$phi$ を使って、面要素は $R^2 sin theta dif theta dif phi$ です。
]

#part[小さな面に分けて足す]

#step(1, [面の向きと、縁の向き])[
  面 $S$ と、その縁（ふち）の閉じた曲線 $C$ を考えます。面には、単位法線ベクトル $hat(bold(n))$ の向きを決めておきます。

  縁の向きは、法線と右手の関係になるようにとります。右手の親指を $hat(bold(n))$ に向けたとき、残りの指が曲がる向きです。

  頭を $hat(bold(n))$ の向きにして縁の上を歩くと、面がいつも左手に見える向き、と言っても同じです。
]

#step(2, [小さな面に分け、それぞれの縁の循環を足す])[
  面 $S$ を、ほとんど平らな小さな面 $Delta S_1, Delta S_2, dots$ に分けます（図3.1）。それぞれの小さな面の縁を、$hat(bold(n))$ と右手の関係の向きにたどると、その循環は
  $ Gamma_i approx (op("rot") bold(E)) dot hat(bold(n))_i thin Delta S_i $
  です。$hat(bold(n))_i$ は小さな面 $i$ の法線です。この式は、座標面に平行な面では第2節ステップ3・4で、傾いた面では第2節の「手が止まりやすいところ」で、小さな長方形や平行四辺形の各辺の線積分から導きました（ストークスの定理は使っていません）。

  すべての $i$ について足すと、右辺は、面を細かくしたとき面積分 $integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S$ になります。小さな面ごとの「≈」のずれは、足しても積み重なりません。

  第15巻第4節ステップ5と同じく、ずれを $Delta S_i$ で割った値は面を細かくすると0に近づき、ずれの合計は、その値のいちばん大きいものに面全体の面積をかけたものをこえないからです。
]

#zu("3.1", fig31, [面を小さな面に分け、それぞれの縁を同じ向き（ここでは反時計回り）にたどる。内側の辺は、となりの小さな面どうしで逆向きにたどるので（並んだ橙の矢印）、線積分が打ち消し合う。外側の縁 $C$（青）だけが残る。])

#step(3, [内側の辺は打ち消す])[
  左辺の $sum_i Gamma_i$ を、辺ごとに分けて見ます。となり合う2つの小さな面が共有する辺は、片方の面ではある向きに、もう片方では逆向きにたどります（図3.1の並んだ矢印）。

  同じ辺を逆向きにたどると線積分の符号が変わるので、2つの線積分は打ち消し合います。打ち消さずに残るのは、となりのない辺、つまり縁 $C$ の上の辺だけです。

  したがって、$sum_i Gamma_i$ は、$C$ にそった循環 $integral.cont_C bold(E) dot dif bold(r)$ に等しくなります。
]

#theorem(title: [定理　ストークスの定理（Stokes#"'" theorem）])[
  向きを決めた面 $S$ と、その縁を右手の関係の向きにたどる閉じた曲線 $C$ について、$bold(E)$ が $S$ と $C$ の上でなめらかなら
  $ integral.cont_C bold(E) dot dif bold(r) = integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S $
  が成り立ちます。
]

#readeq[
  - #strong[意味]：縁を1周する循環は、面の上の「小さな渦」をすべて足し合わせたものです。内側の辺ではとなり合う面の線積分が打ち消し合い、縁の線積分だけが残ります。
  - #strong[符号]：面の法線を逆にとると、縁の向きも逆になり、両辺の符号がそろって変わります。
  - #strong[単位]：両辺とも、場の単位に m をかけたものです（回転は場の単位 $div$ m、面積は m²）。
  - #strong[確かめ]：小さな平らな面では、右辺は $(op("rot") bold(E)) dot hat(bold(n)) thin Delta S$ で、第2節の式に戻ります。
]

#step(4, [円板で確かめる])[
  第1節の回る場 $bold(E) = a (-y, x, 0)$ では、$op("rot") bold(E) = (0, 0, 2 a)$ です（第2節）。縁 $C$ を原点を中心とする半径 $R$ の円（反時計回り）とし、面 $S$ をその円板にとると、法線は右手の関係から $hat(bold(n)) = bold(e)_z$ です（図3.2(a)）。

  $(op("rot") bold(E)) dot hat(bold(n)) = 2 a$ は一定なので
  $ integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S = 2 a times pi R^2 = 2 pi a R^2 $
  です。第1節で線積分から求めた循環 $2 pi a R^2$ と一致します。
]

#example("read-5",title: [同じ縁をもつ半球で確かめる])[
  同じ縁 $C$ をもつ面として、半径 $R$ の上半分の球面（半球）をとります（図3.2(b)）。右手の関係から、法線は外向き $hat(bold(n)) = bold(r) \/ R$ です。

  球座標で、$bold(e)_z dot hat(bold(n)) = cos theta$、面要素は $R^2 sin theta dif theta dif phi$ なので
  $ integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S = integral_0^(2 pi) integral_0^(pi \/ 2) 2 a cos theta thin R^2 sin theta dif theta dif phi = 2 a R^2 times 2 pi times 1 / 2 = 2 pi a R^2 $
  です（$integral_0^(pi \/ 2) cos theta sin theta dif theta = 1 \/ 2$）。円板と同じ値になりました。
]

#zu("3.2", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    cap-panel(false), cap-panel(true),
    [(a) 円板], [(b) 半球],
  )
}, [同じ縁 $C$（青。上から見て反時計回り）をもつ2つの面を、斜めから見た図。どちらも法線 $hat(bold(n))$（赤）は $C$ の向きと右手の関係にある。回転の面積分は、どちらの面でも同じになる。])

#step(5, [面は、縁だけで決まる])[
  #study-ref("read-5")[解説例「同じ縁をもつ半球で確かめる」]のように、ストークスの定理の左辺は縁 $C$ だけで決まるので、右辺は $C$ を縁とする面なら、$bold(E)$ がその面の上でなめらかなかぎり、どんな面でとっても同じ値になります。

  計算の楽な面を選んでかまいません。円の縁なら、ふつうは平らな円板が楽です。

  同じ縁をもつ2つの面を合わせると、閉じた面になります。縁と右手の関係にとった2つの法線は、閉じた面の外向きと比べると、片方が外向き、もう片方が内向きです（図3.2 なら、半球の $hat(bold(n))$ は外向き、円板の $bold(e)_z$ は内向き）。

  そのため、閉じた面から外へ出ていく $op("rot") bold(E)$ の流束は、2つの面の値の差です。2つの面の値が等しいことは、この流束が0であることと同じです。
]

#part[平面の場合：グリーンの定理]

#step(6, [平面の場で書き直す])[
  場が平面の中だけにあり、$bold(E) = (P(x, y), Q(x, y), 0)$ と書けるとします。$x y$ 平面の中の領域 $D$ と、その境界 $C$ を、内側を左に見る向き（反時計回り）にたどると、法線は $bold(e)_z$ で、$(op("rot") bold(E)) dot bold(e)_z = partial Q \/ partial x - partial P \/ partial y$ です。ストークスの定理は、次の形になります。
]

#theorem(title: [定理　グリーンの定理（Green#"'"s theorem）])[
  平面の領域 $D$ の境界 $C$ を、内側を左に見る向きにたどります。$P$、$Q$ の偏導関数が $D$ と $C$ の上で連続なら
  $ integral.cont_C (P dif x + Q dif y) = integral.double_D ((partial Q) / (partial x) - (partial P) / (partial y)) dif x dif y $
  が成り立ちます。
]

#step(7, [縁をたどって面積を測る])[
  $P = -y \/ 2$、$Q = x \/ 2$ を選ぶと、$partial Q \/ partial x - partial P \/ partial y = 1 \/ 2 + 1 \/ 2 = 1$ なので、右辺は $D$ の面積 $A$ です。
  $ A = 1 / 2 integral.cont_C (x dif y - y dif x) $
  縁をたどるだけで、囲まれた面積がわかります。たとえば、楕円 $x = a cos t$、$y = b sin t$（$0 <= t <= 2 pi$）では、$x y' - y x' = a b cos^2 t + a b sin^2 t = a b$（′ は $t$ での微分）なので
  $ A = 1 / 2 integral_0^(2 pi) a b dif t = pi a b $
  です。
]

#misread[
  「ストークスの定理の面は、平らでなければならない」は誤りです。縁が $C$ であれば、半球のように曲がった面でも同じ値になります（#study-ref("read-5")[解説例「同じ縁をもつ半球で確かめる」]）。

  ただし、縁の向きと面の法線の向きは、勝手には選べません。右手の関係になるように、組で選びます。
]

#stuck[
  #qa(
    [球面のように、縁のない閉じた面ではどうなりますか。],
    [縁がないので、左辺の循環は0です。つまり、閉じた面の上では、いつも $integral.surf_S (op("rot") bold(E)) dot hat(bold(n)) dif S = 0$ です。閉じた面を、赤道のような曲線で2つに分け、それぞれにストークスの定理を使うと、縁の向きが逆になるので、2つの循環が打ち消し合う、と考えても同じです。],
  )
]

#summary[ストークスの定理：縁の循環 $integral.cont_C bold(E) dot dif bold(r)$ は、面の上の $integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S$ です。\ 平面ではグリーンの定理になり、縁の線積分で面積を測れます。]

#exercise("E3-0", [三角形を下から見る],kind:[例題])[
$bold(E)=(0,x^2,0)$ とします。$x y$ 平面で原点から $(0,1,0)$、$(2,0,0)$ の順に線分で結び、原点へ戻ります。ストークスの定理で循環を求め、斜辺だけを使って検算してください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $bold(E) = (z, x, y)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(E)$ を計算しなさい。],
    [(2)　$x y$ 平面の上の、原点を中心とする半径 $R$ の円（反時計回り）の循環を、線積分で直接計算しなさい。],
    [(3)　(2) を、ストークスの定理で、同じ円を縁とする上半分の球面（半球）の上の面積分として求め、一致することを確かめなさい。法線の向きは、縁の向きから決めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  グリーンの定理を使って、次の面積を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　頂点が $(0, 0)$、$(a, 0)$、$(0, b)$ の直角三角形（$a > 0$、$b > 0$）の面積を、境界を反時計回りにたどって $(1 \/ 2) integral.cont thin (x dif y-y dif x)$ から求めなさい。],
    [(2)　(1) で、線積分が0になる辺を挙げ、その理由を答えなさい。],
  )
]

#exercise("s3.3", [3.3])[
  ずれの流れ $bold(E) = (a y, 0, 0)$ と、原点を中心とする半径 $R$ の円 $C$（$x y$ 平面、反時計回り）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ストークスの定理で、$C$ にそった循環を求めなさい。],
    [(2)　$C$ をパラメータ表示して、線積分で直接計算し、(1) と一致することを確かめなさい。],
  )
]

#deepdive[
  地図の上の土地の面積を、境界をなぞるだけで測る「面積計（プラニメーター）」という道具があります。

  ステップ7と同じく、回転が一定の場の縁の線積分で面積を測るしくみ（グリーンの定理）を、腕と車輪の機械で実現したものです。

  また、グリーンの定理は、複素関数の積分の大切な定理（第25巻第7節「コーシーの積分定理」）を導く道具にもなります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ストークスの定理を導き、縁と面の向きの関係を説明できる], [ステップ1〜3、図3.1、定理、式を読む、よくある誤解]),
  ([グリーンの定理を書き、縁の線積分で面積を求められる], [ステップ6・7、グリーンの定理、確認問題3.2]),
  ([同じ縁の違う面で値が同じになることを確かめ、楽な面を選べる], [ステップ4・5、#study-ref("read-5")[解説例「同じ縁をもつ半球で確かめる」]、図3.2、手が止まりやすいところ、確認問題3.1・3.3]),
)

#nextsec([第4節　渦なしの場と湧き出しなしの場])[
  回転が0の場では、どんな閉じた道の循環も0になり、場はポテンシャルの勾配で書けそうです。次の節では、この「渦なしの場」と、発散が0の「湧き出しなしの場」の性質を、領域の形（穴があるかどうか）に注意して調べます。
]
]
