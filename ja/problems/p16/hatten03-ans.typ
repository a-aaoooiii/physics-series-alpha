#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) A：ひげは z 軸の負の側。上のかさ（青）の縁の円は φ が増える向き。(b) A′：ひげは z 軸の正の側。下のかさの縁は、外向きの法線と右手の関係だと φ が減る向き
// 斜めから見た図：(x, y, z) → (x, 0.28 y + z)
#let whisker(up) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  let k = 0.26
  let th = 47deg
  let zc = R * calc.cos(th)
  let rc = R * calc.sin(th)
  let ell(u) = (rc * calc.cos(u), k * rc * calc.sin(u) + zc)
  // かさを塗る
  let a0 = 90deg - th
  if up {
    line(..range(41).map(i => (R * calc.cos(a0 + (180deg - 2 * a0) * i / 40), R * calc.sin(a0 + (180deg - 2 * a0) * i / 40))), ..range(41).map(i => ell(180deg + 180deg * i / 40)), close: true, fill: c.blue-l, stroke: none)
  } else {
    line(..range(61).map(i => (R * calc.cos(a0 - (180deg + 2 * a0) * i / 60), R * calc.sin(a0 - (180deg + 2 * a0) * i / 60))), ..range(41).map(i => ell(180deg + 180deg * i / 40)), close: true, fill: c.blue-l, stroke: none)
  }
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.7pt))
  // 縁の円
  curve(ell, 0deg, 180deg, n: 40, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  curve(ell, 180deg, 360deg, n: 40, stroke: (paint: c.blue, thickness: 1.2pt))
  if up { arr(ell(294deg), ell(308deg), color: c.blue, w: 1.2pt, s: 0.65) } else { arr(ell(308deg), ell(294deg), color: c.blue, w: 1.2pt, s: 0.65) }
  // z 軸とひげ
  let s = if up { -1 } else { 1 }
  line((0, 0), (0, -s * 2.15), stroke: (paint: c.sub, thickness: 0.5pt), ..(if up { (mark: (end: "stealth", fill: c.sub, scale: 0.4)) } else { (:) }))
  line((0, 0), (0, s * 2.15), stroke: (paint: c.red, thickness: 2pt))
  arr((0, s * 1.95), (0, s * 1.72), color: c.red, w: 1.6pt, s: 0.75)
  arr((0, s * 0.95), (0, s * 0.72), color: c.red, w: 1.6pt, s: 0.75)
  if not up { arr((0, 2.15), (0, 2.45), color: c.sub, w: 0.5pt, s: 0.4) }
  content((0.1, if up { 2.12 } else { 2.42 }), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0.2, s * 1.85), anchor: "west", lab(size: 8.5pt, fill: c.red)[ひげ])
  // 原点から出る流れ
  for a in (20deg, 160deg, 200deg, 340deg) {
    arr((R * calc.cos(a), R * calc.sin(a)), ((R + 0.45) * calc.cos(a), (R + 0.45) * calc.sin(a)), color: c.orange, w: 1pt)
  }
  // θ
  let e = (rc, zc)
  line((0, 0), e, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  if up {
    curve(u => (0.42 * calc.sin(u), 0.42 * calc.cos(u)), 0deg, th, n: 16, stroke: (paint: c.sub, thickness: 0.6pt))
    content((0.27, 0.56), lab(size: 8.5pt, fill: c.sub)[$theta$])
  } else {
    curve(u => (0.42 * calc.sin(u), 0.42 * calc.cos(u)), th, 180deg, n: 24, stroke: (paint: c.sub, thickness: 0.6pt))
    content((0.78, -0.32), lab(size: 8.5pt, fill: c.sub)[$pi - theta$])
  }
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((-0.1, 0.02), anchor: "east", lab(size: 8.5pt)[O])
})

#solution([3], level: "hatten", title: [逆2乗の場を回転で書くと、ひげが残る], aim: [ストークスの定理を逆向きに使って、流束からベクトルポテンシャルを作ること。作れない場所がどうしても残ることを証明し、残った場所の意味を流束で読むこと。], fuda: "16-3, 16-4, 16-6, 7-10", back: [第3節のストークスの定理と閉じた面での回転の面積分、第4節のベクトルポテンシャルと勾配を足す自由、第6節の球座標の回転、第7巻第10節の立体角])[
  #plan[
    $bold(A)$ の循環は、縁の円にはられた面を通る $bold(B)$ の流束に等しくなります。$bold(B)$ は球面に垂直で、球面の上で一定の強さなので、面を球面の一部（かさの形）にとると、流束は面積の計算だけで求まります。対称性から、循環のほうも「円周 $times A_phi$」です。

    (2) の証明では、対称な形を仮定しません。球面を2つに分け、どんな $bold(A)$ でも成り立つ式と、流束 $4 pi$ を突き合わせます。

    (3) は、かさを反対側にとるだけです。縁の向きに気をつけます。
  ]
  #solve[
    #strong[(1)]　#strong[循環と流束を等しくおく]。半径 $r$ の球面の上で、角が $theta$ の点を通り、$z$ 軸を軸とする円を考えます。円の半径は $r sin theta$ です。$phi$ が増える向きにたどると、$bold(A)$ はいつも進む向きを向き、大きさは一定なので、循環は $2 pi r sin theta thin A_phi$ です。

    この円を縁とする面として、球面の、$z$ 軸の正の側のかさをとります（図1(a)）。縁の向きと右手の関係にある法線は外向きの $hat(bold(r))$ です。かさの上では $bold(B) dot hat(bold(r)) = 1 \/ r^2$ で一定なので、流束は、かさの面積を $r^2$ で割ったものです。これは、原点からかさを見た立体角にあたります。
    $ 1 / r^2 integral_0^(2 pi) integral_0^theta r^2 sin theta' dif theta' dif phi = 2 pi (1 - cos theta) $

    $bold(A)$ は、かさの上（$theta = 0$ も含む）でなめらかなので、ストークスの定理が使えます。$2 pi r sin theta thin A_phi = 2 pi (1 - cos theta)$ から、次のように決まります。
    $ A_phi = (1 - cos theta) / (r sin theta) $

    #strong[$theta = 0$ でなめらかなこと]。分子と分母に $1 + cos theta$ をかけると、分子は $1 - cos^2 theta = sin^2 theta$ なので、$A_phi = sin theta \/ (r (1 + cos theta))$ です。$r sin theta thin hat(bold(phi)) = (-y, x, 0)$ と $r cos theta = z$ を使うと、直交座標では
    $ bold(A) = 1 / (r (r + z)) (-y, x, 0) $
    と書けます。分母が0になるのは $z = -r$、つまり $z$ 軸の負の側（と原点）だけなので、$z$ 軸の正の側ではなめらかです。

    #strong[回転の確かめ]。$sin theta thin A_phi = (1 - cos theta) \/ r$ を $theta$ で偏微分すると $sin theta \/ r$ です。$r A_phi$ は $r$ によらないので、$hat(bold(theta))$ の成分は0です。
    $ op("rot") bold(A) = 1 / (r sin theta) dot (sin theta) / r hat(bold(r)) = 1 / r^2 hat(bold(r)) $
    計算に使ったのは $sin theta != 0$ だけなので、$0 < theta < pi$ のどこでも $op("rot") bold(A) = bold(B)$ です。

    #kotae[$bold(A) = (1 - cos theta) \/ (r sin theta) thin hat(bold(phi))$。円の循環は、かさの立体角 $2 pi (1 - cos theta)$ に等しい。]

    #strong[(2)]　#strong[細い円の循環]。角 $theta$ の円の循環は $2 pi (1 - cos theta)$ です。$theta -> pi$ とすると、円の半径 $r sin theta$ は0に近づくのに、循環は $4 pi$ に近づきます。円周が短くなる分だけ、$A_phi$ が限りなく大きくなるからです。

    #strong[どんな $bold(A)$ でも無理なこと]。原点を除いたどこでもなめらかで、$op("rot") bold(A) = bold(B)$ となる $bold(A)$ があったと仮定します。原点を中心とする球面を、赤道で、上の半分 $S_1$ と下の半分 $S_2$ に分け、どちらも外向きの法線をとります。

    $S_1$ の縁は、赤道を $phi$ が増える向きにたどる道です。$S_2$ の縁は、法線が下側で外を向くので、同じ赤道を逆向きにたどる道です。それぞれにストークスの定理を使って足すと、左辺の2つの循環は打ち消し合います。
    $ 0 = integral_(S_1) (op("rot") bold(A)) dot hat(bold(n)) dif S + integral_(S_2) (op("rot") bold(A)) dot hat(bold(n)) dif S = integral.surf bold(B) dot hat(bold(r)) dif S $
    ところが、右辺は、球面の面積 $4 pi r^2$ に $1 \/ r^2$ をかけた $4 pi$ で、0ではありません。仮定から矛盾が出たので、そのような $bold(A)$ はありません。証明では、$bold(A)$ の形を何も決めていないので、どんな形のものを探しても同じです。

    #strong[ひげの役目]。球面から、ひげの通る小さな穴を除きます。残りの面から出ていく流束は、穴を縮めると $4 pi$ に近づきます。これは、(1) のかさをほぼ球面全体まで広げたもので、穴の縁の循環 $4 pi$ と等しくなっています。

    ひげを細い管だとみて、管の中だけ $bold(A)$ をなめらかにつなぎ直したとします。こんどは球面全体で $bold(A)$ がなめらかなので、その回転が球面から出ていく流束は0です。管の外の面から $4 pi$ 出ていくのだから、管の中では、同じ $4 pi$ が球面の中へ入ってこなければなりません。

    これは、球面の半径によらず成り立ちます。つまり、原点から四方へ出ていく $4 pi$ は、遠くから、$z$ 軸の負の側のひげを通って、細い束になって原点まで運ばれてきた、とみなせます。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
        whisker(true), whisker(false),
        [(a) $bold(A)$], [(b) $bold(A)'$],
      )
    }, [逆2乗の場（橙）と、かさの形の面（青）。縁の矢印は、かさの外向きの法線と右手の関係の向き。かさは、ひげ（赤）の通らない側にとる。ひげの矢印は、$4 pi$ の流束が原点へ運ばれる向き。])

    #kotae[細い円の循環は $4 pi$ に近づく。\ なめらかな $bold(A)$ があれば閉じた球面の流束は0のはずだが、$bold(B)$ の流束は $4 pi$ なので、あるとすると矛盾。\ 流束 $4 pi$ は、遠くからひげを通って原点へ運ばれてくるとみなせる。]

    #strong[(3)]　#strong[$bold(A)'$ を作る]。$z$ 軸の正の側にひげがあるので、かさは負の側にとります（図1(b)）。角 $theta$ から $pi$ までのかさから外へ出る流束は、その立体角
    $ 2 pi integral_theta^pi sin theta' dif theta' = 2 pi (1 + cos theta) $
    です。外向きの法線と右手の関係にある縁の向きは、こんどは $phi$ が減る向きなので、循環は $-2 pi r sin theta thin A'_phi$ です。2つを等しくおくと
    $ bold(A)' = -(1 + cos theta) / (r sin theta) hat(bold(phi)) $
    です。$sin theta thin A'_phi = -(1 + cos theta) \/ r$ の $theta$ での偏微分も $sin theta \/ r$ なので、回転はやはり $bold(B)$ です。

    #strong[差]。引き算をすると、$cos theta$ が消えます。
    $ bold(A) - bold(A)' = ((1 - cos theta) + (1 + cos theta)) / (r sin theta) hat(bold(phi)) = 2 / (r sin theta) hat(bold(phi)) $
    球座標の勾配の $hat(bold(phi))$ 成分は $(1 \/ (r sin theta)) partial \/ partial phi$ なので、これは $nabla (2 phi)$ です。

    #strong[循環の意味]。道 $C$ は、球面を、$z$ 軸の正の側が通る部分 $S_+$ と、負の側が通る部分 $S_-$ に分けます。$S_+$ には $bold(A)$ のひげが通らず、外向きの法線は $C$ の向きと右手の関係にあります。だから、$bold(A)$ の循環は $S_+$ を通る $bold(B)$ の流束、つまり原点から $S_+$ を見た立体角 $Omega_+$ です。

    $S_-$ には $bold(A)'$ のひげが通りません。$C$ の向きと右手の関係にある法線は内向きなので、$bold(A)'$ の循環は、$S_-$ の立体角 $Omega_-$ に負の符号をつけた $-Omega_-$ です。

    #strong[差が形によらない理由]。立体角で見ると、2つの循環の差は
    $ integral.cont_C bold(A) dot dif bold(r) - integral.cont_C bold(A)' dot dif bold(r) = Omega_+ + Omega_- = 4 pi $
    です。$C$ をどう曲げても、$S_+$ と $S_-$ を合わせると、いつも球面全体だからです。

    勾配の形で見ると、差は $nabla (2 phi)$ の線積分で、$2 phi$ の増えた分です。$z$ 軸のまわりを1周すると $phi$ は $2 pi$ 増えるので、$C$ の形によらず $4 pi$ です。$2 phi$ は位置だけで1つに決まる関数ではないので、勾配の形なのに、閉じた道の循環が残ります。

    #kotae[$bold(A)' = -(1 + cos theta) \/ (r sin theta) thin hat(bold(phi))$、$bold(A) - bold(A)' = nabla (2 phi)$。\ $bold(A)$ の循環は、$z$ 軸の正の側が通るほうの立体角。$bold(A)'$ の循環は、反対側の立体角にマイナスをつけたもの。\ 差は全体の立体角 $4 pi$ で、$2 phi$ が1周で増える分 $2 times 2 pi$ と同じ。]
  ]
  #verify(
    unit: [$bold(B)$ は 1/m²、$bold(A)$ は $1 \/ r$ に比例するので 1/m です。循環は 1/m に m をかけて単位がなくなり、立体角（sr は単位のない量）と合います。],
    limit: [$theta -> 0$ では $1 - cos theta approx theta^2 \/ 2$、$sin theta approx theta$ なので、$A_phi approx theta \/ (2 r)$ です。$z$ 軸からの距離 $s = r theta$ で書くと $s \/ (2 r^2)$ です。$z$ 軸の近くの $bold(B)$ は、大きさ $B = 1 \/ r^2$ のほぼ一様な場なので、一様な場の $bold(A) = (B \/ 2)(-y, x, 0)$ の大きさ $B s \/ 2$ と一致します。],
    number: [赤道（$theta = pi \/ 2$）では $A_phi = 1 \/ r$ なので、循環は $2 pi r times 1 \/ r = 2 pi$ で、半球の立体角です。$bold(A)'$ の循環は $-2 pi$ で、差は $4 pi$ です。],
  )
  #pitfall[
    #slip([「発散が0だから、必ず $bold(B) = op("rot") bold(A)$ と書ける」とする], [その定理は、空間全体や直方体の中でのものです。原点を除いた領域では、原点を囲む球面を縮められません。], [球面の流束を計算すると $4 pi$ で、0になるはずの値と合わないことで気づけます。])
    #slip([(2) で、円が縮むのだから循環は0に近づくとする], [$bold(A)$ が限りなく大きくならない場所でだけ正しい話です。], [$theta = 0$ の側では、循環は0に近づきます。$theta = pi$ の側では、$2 pi (1 - cos theta)$ に $theta = pi$ を入れると $4 pi$ で、0にならないことで気づけます。])
    #slip([(3) で縁の向きを変えず、$bold(A)' = +(1 + cos theta) \/ (r sin theta) thin hat(bold(phi))$ とする], [負の側のかさでは、外向きの法線と右手の関係にある縁は、$phi$ が減る向きです。], [回転を計算すると $-hat(bold(r)) \/ r^2$ になり、$bold(B)$ と逆向きになることで気づけます。])
  ]
  #further[
    ひげは、まっすぐでなくてもかまいません。(2) の証明は、原点を囲むどんな閉じた面でも成り立つので、$bold(A)$ が使えない場所は、どの面の上にも必ず残ります。だから、ひげは原点から限りなく遠くまで続き、途中で切ることはできません。できるのは、勾配を足して別の場所へ移すことだけです。勾配を足す自由は、電磁気学では第21巻第7節「ゲージ変換」で使います。
  ]
]
