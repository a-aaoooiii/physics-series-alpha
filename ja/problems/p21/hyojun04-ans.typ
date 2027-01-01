#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：輪の面からの磁荷の位置 ζ/b と、磁束（μ0 q_m を1とする）。
// 外からの磁束 Φext（橙の破線）：ζ<0 で (1/2)(1 + w)、ζ>0 で −(1/2)(1 − w)、w = ζ/√(ζ² + b²)。
// 輪の電流の磁束 L I（青）：−(1/2)(1 + w)。棒磁石（+q_m が先、−q_m が 1.5b うしろ）の L I（緑の点線）
#let fig-flux = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 2.1
  let w(u) = u / calc.sqrt(u * u + 1)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-5 * sx, 0), (5 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.12 * sy), (0, 0.72 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5 * sx + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[磁荷の位置])
  content((0, 0.72 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[磁束（$mu_0 q_"m"$ を1とする）])
  for (yy, tx) in ((0.5, [$0.5$]), (-0.5, [$-0.5$]), (-1, [$-1$])) {
    line((-0.06, yy * sy), (0.06, yy * sy), stroke: st)
  }
  content((0.14, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$0.5$])
  content((-0.16, -0.54 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-0.5$])
  content((-0.14, -1 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
  line((-5 * sx, -sy), (5 * sx, -sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  // 外からの磁束
  let so = (paint: c.orange, thickness: 1.2pt, dash: "dashed")
  curve(u => (u * sx, 0.5 * (1 + w(u)) * sy), -5, 0, stroke: so)
  curve(u => (u * sx, -0.5 * (1 - w(u)) * sy), 0, 5, stroke: so)
  content((-1.0 * sx, 0.3 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[磁荷の磁束 $Phi_"m"$])
  // 輪の電流の磁束
  curve(u => (u * sx, -0.5 * (1 + w(u)) * sy), -5, 5, stroke: (paint: c.blue, thickness: 1.5pt))
  content((3.4 * sx, -0.9 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$L I$（磁荷）])
  // 棒磁石
  curve(u => (u * sx, (-0.5 * (1 + w(u)) + 0.5 * (1 + w(u - 1.5))) * sy), -5, 5, stroke: (paint: c.green, thickness: 1.3pt, dash: "dotted"))
  content((3.0 * sx, -0.17 * sy), anchor: "north-west", lab(size: 8pt, fill: c.green)[$L I$（棒磁石）])
})

#solution([4], level: "hyojun", title: [もし磁荷があったら：足りないもう1つの項], aim: [変位電流を見つけた「両辺の発散をとって、保存の式と比べる」考え方を、別の法則に使えるようになること。直した法則から、測れる結果を引き出すこと。], fuda: "21-1, 21-2, 21-3, 20-5", back: [第1節の「発散をとって矛盾を見つける」手順、第2節の変位電流の見つけ方、第20巻の自己インダクタンス])[
  #plan[
    アンペールの法則が電荷の保存と矛盾したとき、両辺の発散をとり、足りない項の発散を決めました。ここでも、同じ手順をファラデーの法則に使います。

    (3) では、抵抗が0の導線の中には電場がないことに注目します。輪を1周する電場の線積分が0になるので、直した法則から、輪を通る磁束の変化が磁荷だけで決まります。磁荷が近くにあるときの複雑な場は、はじめと終わりだけを比べれば、計算せずに済みます。
  ]
  #solve[
    #strong[(1)]　ファラデーの法則の両辺の発散をとります。回転の発散はいつも0なので、左辺は0です。右辺では、時間の微分と発散の順序を入れかえ、仮定 $op("div") bold(B) = mu_0 rho_"m"$ を使います。
    $ 0 = -(partial) / (partial t) op("div") bold(B) = -mu_0 (partial rho_"m") / (partial t) $
    つまり、この法則が正しいなら、$rho_"m"$ はどこでも時間によらないことになります。ところが、磁荷が動けば、磁荷が出ていく場所と入ってくる場所で $rho_"m"$ は変わります。そこでは $partial rho_"m" \/ partial t = -op("div") bold(J)_"m" != 0$ なので、矛盾します。
    #kotae[発散をとると $partial rho_"m" \/ partial t = 0$ が出てしまい、磁荷が動く場所で仮定と矛盾する。]

    #strong[(2)]　右辺に $bold(X)$ を足した式 $op("rot") bold(E) = -partial bold(B) \/ partial t + bold(X)$ で、もう1回両辺の発散をとります。左辺は0なので、$op("div") bold(X)$ が決まります。磁荷の保存 $partial rho_"m" \/ partial t = -op("div") bold(J)_"m"$ も使うと
    $ op("div") bold(X) = mu_0 (partial rho_"m") / (partial t) = -mu_0 op("div") bold(J)_"m" = op("div") (-mu_0 bold(J)_"m") $
    となればよいとわかります。いちばん簡単なのは、かっこの中どうしを等しくした $bold(X) = -mu_0 bold(J)_"m"$ です。磁荷が流れていないところでは0になるので、いまのファラデーの法則に戻ります。

    直した法則 $op("rot") bold(E) = -partial bold(B) \/ partial t - mu_0 bold(J)_"m"$ を、面 $S$ で面積分します。左辺にストークスの定理を使うと
    $ integral.cont_C bold(E) dot dif bold(r) = -(dif Phi) / (dif t) - mu_0 I_"m" $
    です。$Phi$ は $S$ を通る磁束、$I_"m"$ は、$S$ を $hat(bold(n))$ の向きに1秒あたりに通る磁荷です。
    #kotae[$bold(X) = -mu_0 bold(J)_"m"$。積分の形は $integral.cont_C bold(E) dot dif bold(r) = -upright(d) Phi \/ upright(d) t - mu_0 I_"m"$。]

    #strong[(3)]　抵抗が0の導線では、中の電場は0です（0でなければ、限りなく大きな電流が流れてしまいます）。そこで、輪にそった曲線を $C$、輪に張った平らな面を $S$ にとると、(2) の式の左辺はいつも0で
    $ (dif Phi) / (dif t) = -mu_0 I_"m" $
    です。磁荷が近づく前から、遠くへ去ったあとまで、時間で積分します。$S$ を通った磁荷の合計は $q_"m"$ なので
    $ Phi_"後" - Phi_"前" = -mu_0 q_"m" $
    です。磁束 $Phi$ は、輪の電流がつくる分 $L I$ と、磁荷の磁場がつくる分の和です。前も後も、磁荷は遠くにあるので、磁荷の分は0です。前の電流は0なので $Phi_"前" = 0$、後は $Phi_"後" = L I$ です。これで、残る電流が決まりました。
    $ L I = -mu_0 q_"m", quad I = -(mu_0 q_"m") / L $

    途中で何が起きているかも見ておきます（図2）。磁荷が手前から近づくと、磁荷の磁束 $Phi_"m"$ は0から増えて、輪の面に着く直前には $mu_0 q_"m" \/ 2$ になります。磁荷から出る磁束 $mu_0 q_"m"$ の半分が、面を通るからです。輪はこれを打ち消すように、$L I$ を $-mu_0 q_"m" \/ 2$ まで変えます。

    通り抜けると、磁荷の磁場は面を逆向きに通るようになり、$Phi_"m"$ は $mu_0 q_"m" \/ 2$ から $-mu_0 q_"m" \/ 2$ へとびます。このとびは、右辺の $-mu_0 I_"m"$ とちょうど釣り合うので、電流はとびません。そのあと $Phi_"m"$ は0へ戻っていき、輪はその分だけ、もう一度 $L I$ を負の向きへ変えます。前半と後半が同じ向きに重なって、合計が $-mu_0 q_"m"$ になります。
    #kotae[$I = -mu_0 q_"m" \/ L$（$hat(bold(n))$ と左手の関係にある向き）。磁荷の速さや通る場所にはよらない。]

    #zu([2], fig-flux, [通り抜ける途中の磁束。磁荷の磁束 $Phi_"m"$（橙の破線）は輪の面でとぶが、輪の電流の磁束 $L I$（青）は、つながったまま $-1$ へ変わる。棒磁石（緑の点線）では、$L I$ は0に戻る。輪の半径を $b$ として、横軸は輪の面から左右に $5 b$ まで。棒磁石は長さ $1.5 b$ で、横軸は先に通る N 極の位置。])

    #strong[(4)]　ふつうの棒磁石には磁荷がなく、$op("div") bold(B)$ は磁石の中でも0です。輪の面を通る磁荷もないので $I_"m" = 0$ で、輪を通る磁束 $Phi$ は、はじめから終わりまで変わりません。磁石が遠くへ去ったあとは $Phi = L I$ なので、$L I = 0$、つまり電流は残りません。

    磁石が通っているあいだは、電流が流れます。N 極を先にして通るなら、N 極が近づくときに流れはじめた電流を、あとから来る S 極が、もとに戻すのです。棒磁石を $+q_"m"$ と $-q_"m"$ の組とみなしても、通り抜ける磁荷の合計が0なので、同じ結論になります。

    したがって、どんな磁石や電流が、どんな動き方で通っても、遠くへ去れば輪の電流は0に戻ります。何かが通ったあとに電流が残り、しかもその大きさが $mu_0 q_"m" \/ L$ という決まった値なら、磁荷が通った印になります。
    #kotae[棒磁石では0。電流が残るのは、磁荷が輪を通り抜けたときだけだから。]
  ]
  #verify(
    unit: [$mu_0$ は T·m/A、$q_"m"$ は A·m なので、$mu_0 q_"m"$ は T·m²（$= "Wb"$）です。$L I$ は H·A で、$1 "H" = 1 "Wb/A"$ なので、やはり Wb です。],
    limit: [$q_"m" -> 0$ なら $I$ は0に近づきます。$L$ が大きい輪ほど、同じ磁束を小さな電流でつくれるので、残る電流は小さくなります。どちらも式と合います。],
    other: [電流の向きを、レンツの法則で確かめます。正の磁荷（N 極）が近づくと、$hat(bold(n))$ の向きの磁束が増えます。輪は逆向きの磁束をつくって、これを妨げるので、$I$ は負です。(3) の符号と合います。],
    other-label: [向き],
  )
  #pitfall[
    #slip([(2) で符号をまちがえ、$bold(X) = +mu_0 bold(J)_"m"$ とする], [電荷の場合の $+mu_0 bold(J)$ をまねると、こうなります。符号は、保存の式と合わせて決めなければなりません。], [両辺の発散をとり直すと、右辺が $-2 mu_0 partial rho_"m" \/ partial t$ になって0になりません。(3) の電流も正になり、レンツの法則と合いません。])
    #slip([(3) で、いまのファラデーの法則のまま考えて、「磁荷も遠くへ去ったので電流は0」とする], [磁荷が面を通る瞬間に、$Phi_"m"$ は $mu_0 q_"m"$ だけ下へとびます。いまの法則で磁束の合計を一定に保つには、$L I$ が上へ $mu_0 q_"m"$ だけ、一瞬でとばなければなりません。], [電流が一瞬でとぶと、起電力 $-L dif I \/ upright(d) t$ が限りなく大きくなってしまいます。])
    #slip([(3) で、磁荷が輪の面に着くまでだけを数えて、$L I = -mu_0 q_"m" \/ 2$ とする], [面を通ったあとも、磁荷の磁束は $-mu_0 q_"m" \/ 2$ から0へ変わり続け、輪の電流を変えます。], [図2で、$L I$ の曲線は、磁荷が面を通るところで、まだ下がっている途中です。])
  ]
  #further[
    磁荷があると、4つの式は、電場と磁場を入れかえても、符号を除いて同じ形になります。抵抗が0の輪は、超伝導体（第54巻第4節「超伝導の現象」）で実際に作れ、このしくみで磁荷が探されてきました。いまのところ、確かな信号は見つかっていません。
  ]
]
