#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：電場の装置の電荷。電極の下の面 +σ_f、膜の上の面 −P、膜の下の面 +P、板の上の面 −σ_f
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let metal = c.sub.lighten(55%)
  let W = 5.2
  rect((0, 3.3), (W, 3.85), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  rect((0, 2.0), (W, 3.3), fill: c.green.lighten(80%), stroke: (paint: c.green, thickness: 0.7pt))
  rect((0, 0.1), (W, 0.65), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  let row(y, n, t, col, sz) = {
    for k in range(n) {
      content(((k + 0.5) * W / n, y), anchor: "center", text(size: sz, weight: "bold", fill: col, t))
    }
  }
  row(3.44, 8, [$+$], c.red, 9pt)
  row(3.16, 6, [$-$], c.blue, 7.5pt)
  row(2.14, 6, [$+$], c.red, 7.5pt)
  row(0.5, 8, [$-$], c.blue, 9pt)
  arr((0.95, 2.93), (0.95, 2.4), color: c.blue, w: 1pt, s: 0.4)
  content((1.05, 2.66), anchor: "west", lab(size: 8pt, fill: c.blue)[$E_upright(g) \/ epsilon_upright(r)$])
  arr((3.3, 2.93), (3.3, 2.4), color: c.purple, w: 1.1pt, s: 0.4)
  content((3.4, 2.66), anchor: "west", lab(size: 8pt, fill: c.purple)[$P$])
  arr((0.95, 1.9), (0.95, 0.75), color: c.blue, w: 1.3pt, s: 0.5)
  content((1.05, 1.32), anchor: "west", lab(size: 8pt, fill: c.blue)[$E_upright(g)$])
  arr((4.1, 0.72), (4.1, 1.62), color: c.orange, w: 1.5pt, s: 0.5)
  content((4.0, 1.32), anchor: "east", lab(size: 8pt, fill: c.orange)[板を引く力])
  let r(y, t, col) = content((W + 0.15, y), anchor: "west", lab(size: 8pt, fill: col, t))
  r(3.55, [電極：$+sigma_upright(f)$（自由な電荷）], c.red)
  r(3.12, [膜の上の面：$-P$（分極電荷）], c.blue)
  r(2.14, [膜の下の面：$+P$（分極電荷）], c.red)
  r(0.5, [板：$-sigma_upright(f)$（自由な電荷）], c.blue)
})

// 図3：1周にそった B（上）と H（下）。模式図。すき間は 2 か所。H は鉄で B/(μrμ0)、すき間で B/μ0
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let xs = (0, 4.3, 4.9, 8.0, 8.6)
  let ax(y, h, t) = {
    line((-0.15, y), (9.2, y), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y - 0.1), (0, y + h), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0, y + h + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub, t))
  }
  let yb = 2.35
  for (a, b) in ((4.3, 4.9), (8.0, 8.6)) {
    rect((a, 0), (b, yb + 1.15), fill: c.orange-l, stroke: none)
  }
  ax(yb, 1.35, [$B$])
  ax(0, 1.75, [$H$])
  content((9.26, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[道のり])
  content((9.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[道のり])
  line((0, yb + 0.85), (8.6, yb + 0.85), stroke: (paint: c.green, thickness: 1.5pt))
  content((2.1, yb + 0.92), anchor: "south", lab(size: 8pt, fill: c.green)[どこでも同じ])
  let lo = 0.07
  let hi = 1.3
  line((0, lo), (4.3, lo), (4.3, hi), (4.9, hi), (4.9, lo), (8.0, lo), (8.0, hi), (8.6, hi), (8.6, lo), stroke: (paint: c.blue, thickness: 1.5pt))
  content((2.1, 0.18), anchor: "south", lab(size: 8pt, fill: c.blue)[$B \/ (mu_upright(r) mu_0)$])
  content((6.45, 0.18), anchor: "south", lab(size: 8pt, fill: c.blue)[$B \/ (mu_upright(r) mu_0)$])
  content((4.2, hi), anchor: "east", lab(size: 8pt, fill: c.blue)[$B \/ mu_0$])
  for (a, t) in ((2.15, [鉄心]), (4.6, [すき間]), (6.45, [鉄の板]), (8.3, [すき間])) {
    content((a, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([1], level: "sogo", title: [電場で引くか、磁場で引くか], aim: [物質のある場の力を、電荷とエネルギーの2通りで求めること。2つの装置の力の桁の違いを、原子1個あたりの分極と磁化までたどって説明すること。], fuda: "22", back: [第2節の分極電荷、第3・4節の $bold(D)$ と境界条件（電場）、第5節の誘電体を引きこむ力の2通りの求め方、第6・7節の磁化と $bold(H)$、第8節の境界条件（磁場）とすき間のある鉄の輪、第18巻第4節の導体表面にはたらく力と仮想仕事の方法、第20巻第5・6節の自己インダクタンスと磁場のエネルギー])[
  #plan[
    前半の電場の装置は、膜の面で $bold(D)$ の法線成分がつながることから始めます。力は、板の電荷がほかの電荷から受ける力として求め、エネルギーの計算で確かめます。

    後半の磁場の装置は、$bold(B)$ の流束が1周でつながることと、$bold(H)$ の循環が $N I$ になることから始めます。力は、電場の装置の (3) と同じ考え方で、静電容量を自己インダクタンスにかえて求めます。

    最後に、2つの力の式の形が同じであることを見て、差がどの数から来るのかを、原子1個あたりの量で比べます。
  ]
  #solve[
    #strong[(1)]　電場は、電極から板へ向かう下向きで、どの面にも垂直です。膜の下の面に自由な電荷はないので、$bold(D)$ の法線成分がつながります。膜の中の電場を $E_upright(m)$ とすると
    $ epsilon_upright(r) epsilon_0 E_upright(m) = epsilon_0 E_upright(g), quad "つまり" quad E_upright(m) = E_upright(g) / epsilon_upright(r) $
    です。電極と板のポテンシャルの差は、膜とすき間の分の和です。
    $ V = E_upright(m) t + E_upright(g) g = E_upright(g) (t / epsilon_upright(r) + g) quad "より" quad E_upright(g) = V / (g + t \/ epsilon_upright(r)) $

    #kotae[$E_upright(m) = E_upright(g) \/ epsilon_upright(r)$ と $V = E_upright(m) t + E_upright(g) g$ から、$E_upright(g) = V \/ (g + t \/ epsilon_upright(r))$。]

    #strong[(2)]　電極の下の面の自由な電荷を、面積あたり $+sigma_upright(f)$ とします。導体の中では $bold(D) = bold(0)$ なので、$sigma_upright(f)$ は膜の中の $D$、つまり $epsilon_0 E_upright(g)$ に等しくなります。電場の流線は板の上の面で終わるので、板の上の面には $-sigma_upright(f)$ があります。

    膜の分極は、電場と同じ下向きで、大きさは
    $ P = epsilon_0 (epsilon_upright(r) - 1) E_upright(m) = (1 - 1 / epsilon_upright(r)) epsilon_0 E_upright(g) $
    です。分極が外を向く下の面に $+P$、内を向く上の面に $-P$ の分極電荷が現れます（図2）。分極は一様なので、膜の内部には現れません。

    #zu([2], fig2, [電場の装置の電荷。自由な電荷は、電極の下の面と板の上の面にある。膜の2つの面の分極電荷は、大きさが同じで符号が逆。])

    板の電荷 $-sigma_upright(f)$ を引くのは、板以外の電荷がつくる電場です。広い平面の面電荷密度 $sigma$ は、両側に大きさ $sigma \/ (2 epsilon_0)$ の一様な電場をつくります。平面からの距離にはよりません。膜の2つの面の電場は、大きさが同じで逆向きなので、膜の外では打ち消し合います。だから、膜の分極電荷は、板を引く力に加わりません。

    残るのは、電極の自由な電荷の電場 $sigma_upright(f) \/ (2 epsilon_0)$ です。板が受ける、面積あたりの上向きの力は
    $ sigma_upright(f) times sigma_upright(f) / (2 epsilon_0) = (epsilon_0 E_upright(g))^2 / (2 epsilon_0) = (epsilon_0 E_upright(g)^2) / 2 $
    です。膜の役目は、力を増やすことではなく、電極と板が触れて電荷が流れてしまうのを防ぐことです。

    #kotae[電荷は図2。膜の2つの面の電場は、膜の外では打ち消し合う。\ 板を引くのは電極の電場 $sigma_upright(f) \/ (2 epsilon_0)$ だけで、面積あたり $epsilon_0 E_upright(g)^2 \/ 2$。]

    #strong[(3)]　電極の電荷は $Q = 2 A sigma_upright(f) = 2 A epsilon_0 E_upright(g)$ なので、静電容量は
    $ C = Q / V = (2 epsilon_0 A) / (g + t \/ epsilon_upright(r)) $
    です。力 $F$ は、すき間 $g$ が増える向き（板を下げる向き）を正とします。

    #strong[ポテンシャルの差が一定]　$U = C V^2 \/ 2$ です。電池がする仕事 $V^2 dif C$ の半分がエネルギーの増加に、残りの半分が力の仕事になるので、$F = +(partial U \/ partial g)_V$ です。
    $ F = V^2 / 2 (dif C) / (dif g) = - V^2 / 2 dot (2 epsilon_0 A) / (g + t \/ epsilon_upright(r))^2 = - epsilon_0 E_upright(g)^2 A $

    #strong[電荷が一定]　$U = Q^2 \/ (2 C)$ で、外からの仕事はないので、$F = -(partial U \/ partial g)_Q$ です。
    $ F = - (dif) / (dif g) (Q^2 (g + t \/ epsilon_upright(r))) / (4 epsilon_0 A) = - Q^2 / (4 epsilon_0 A) = - epsilon_0 E_upright(g)^2 A $
    最後に $Q = 2 A epsilon_0 E_upright(g)$ を入れました。どちらも負なので、すき間を縮める向きの、同じ大きさの力です。面積 $2 A$ で割ると $epsilon_0 E_upright(g)^2 \/ 2$ で、(2) と一致します。

    #kotae[どちらの計算でも $F = -epsilon_0 E_upright(g)^2 A$ で、面積 $2 A$ で割ると $epsilon_0 E_upright(g)^2 \/ 2$。]

    #strong[(4)]　$E_upright(g) = 3.0 times 10^6$~V/m のとき、面積あたりの力は
    $ (epsilon_0 E_upright(g)^2) / 2 = (8.85 times 10^(-12) times (3.0 times 10^6)^2) / 2 approx 40 space "N/m"^2 $
    です。面積 $2 A = 2.0 times 10^(-3) space "m"^2$ をかけると、$0.080$~N です。約 8 g の物の重さしかありません。

    分極は (2) の $P = (1 - 1 \/ epsilon_upright(r)) epsilon_0 E_upright(g)$ で、かっこの中は1より小さいので、どんな膜を使っても
    $ P < epsilon_0 E_upright(g) = 8.85 times 10^(-12) times 3.0 times 10^6 approx 2.7 times 10^(-5) space "C/m"^2 $
    です。原子1個あたりの双極子モーメントは、これを 1 m³ あたりの数 $1.0 times 10^29$ で割った $2.7 times 10^(-34)$~C·m より小さくなります。電気量 $e$ の電荷のずれに直すと
    $ (2.7 times 10^(-34)) / (1.6 times 10^(-19)) approx 1.7 times 10^(-15) "m" $
    です。原子の大きさ（$10^(-10)$~m ほど）の、およそ6万分の1です。

    #kotae[力は最大で $0.080$~N（面積あたり $40 space "N/m"^2$）。\ $P = (1 - 1 \/ epsilon_upright(r)) epsilon_0 E_upright(g) < epsilon_0 E_upright(g)$ で、電荷のずれは大きくても $1.7 times 10^(-15)$~m。]

    #strong[(5)]　$op("div") bold(B) = 0$ で、もれがないので、磁場の通り道のどの断面でも磁束は同じです。断面積はどこでも $A$ なので、$B$ は鉄の中でもすき間でも同じ値です。すき間の面で $bold(B)$ の法線成分がつながることとも合います。

    $H$ は、鉄の中では $B \/ (mu_upright(r) mu_0)$、すき間では $B \/ mu_0$ です。通り道にそって $bold(H)$ の循環をとると、囲む自由な電流は $N I$ です。すき間は2つあるので
    $ B / (mu_upright(r) mu_0) ell + B / mu_0 times 2 g = N I quad "より" quad B = (mu_0 N I) / (2 g + ell \/ mu_upright(r)) $
    です。$B$ は1周どこでも同じで、$H$ は、すき間でだけ鉄の中の $mu_upright(r) = 2000$ 倍に跳び上がります（図3）。

    #zu([3], fig3, [磁場の通り道を1周するときの $B$ と $H$ の形（すき間の幅と、鉄の中の $H$ は、見えるように大きく描いた）。$H$ のグラフの下の面積の合計が $N I$。])

    #kotae[$bold(H)$ の循環 $B ell \/ (mu_upright(r) mu_0) + 2 B g \/ mu_0 = N I$ から、示す式になる。\ $B$ は1周で一定、$H$ は、すき間で鉄の中の $mu_upright(r)$ 倍（図3）。]

    #strong[(6)]　1回巻きあたりの磁束は $Phi = B A$ で、コイル全体では $N Phi = L I$ なので、自己インダクタンスは
    $ L = (N B A) / I = (mu_0 N^2 A) / (2 g + ell \/ mu_upright(r)) $
    です。電流を0から増やす仕事は、鉄が線形なら $L I^2 \/ 2$ で、これがたくわえられるエネルギー $U$ です。力 $F$ は、(3) と同じく、$g$ が増える向きを正とします。

    #strong[電流が一定]　$g$ が $dif g$ だけ変わると、磁束が変わって、起電力が生まれます。電流を保つために、電源は、導線で出る熱のほかに $I dif (N Phi) = I^2 dif L$ の仕事をします。エネルギーの増加は $I^2 dif L \/ 2$ なので、残りの半分が力の仕事 $F dif g$ です。
    $ F = I^2 / 2 (dif L) / (dif g) = - I^2 / 2 dot (2 mu_0 N^2 A) / (2 g + ell \/ mu_upright(r))^2 = - (B^2 A) / mu_0 $
    最後に (5) の式から $mu_0 N I \/ (2 g + ell \/ mu_upright(r)) = B$ を使いました。

    #strong[磁束が一定]　磁束が変わらなければ起電力は0で、電源は、力の仕事のための仕事をしません。エネルギーを磁束で書くと $U = (N Phi)^2 \/ (2 L)$ なので
    $ F = - (dif) / (dif g) (Phi^2 (2 g + ell \/ mu_upright(r))) / (2 mu_0 A) = - Phi^2 / (mu_0 A) = - (B^2 A) / mu_0 $
    です。どちらも、すき間を縮める向きの、同じ力です。2つの端の面積の合計 $2 A$ で割ると、面積あたり $B^2 \/ (2 mu_0)$ です。

    #kotae[$L = mu_0 N^2 A \/ (2 g + ell \/ mu_upright(r))$。\ どちらの計算でも $F = -B^2 A \/ mu_0$ で、面積 $2 A$ で割ると $B^2 \/ (2 mu_0)$。]

    #strong[(7)]　面積あたりの力は
    $ B^2 / (2 mu_0) = 1.5^2 / (2 times 4 pi times 10^(-7)) approx 9.0 times 10^5 space "N/m"^2 $
    です。面積 $2.0 times 10^(-3) space "m"^2$ をかけると、約 $1.8 times 10^3$~N で、およそ 180 kg の物の重さです。要る $N I$ は、(5) の式から
    $ N I = B / mu_0 (2 g + ell / mu_upright(r)) = 1.5 / (4 pi times 10^(-7)) times (1.0 times 10^(-3) + 0.20 times 10^(-3)) approx 1.4 times 10^3 "A" $
    です。1000 回巻けば、1.4 A の電流で足ります。

    鉄の中の $H$ は $B \/ (mu_upright(r) mu_0) approx 6.0 times 10^2$~A/m で、$B \/ mu_0 approx 1.19 times 10^6$~A/m に比べてとても小さいので、磁化は
    $ M = B / mu_0 - H approx 1.2 times 10^6 "A/m" $
    です。原子1個あたりの磁気モーメントは、これを原子の数で割って
    $ (1.2 times 10^6) / (8.5 times 10^28) approx 1.4 times 10^(-23) space "A·m"^2 $
    です。円運動する電子1個分の目安 $10^(-23) space "A·m"^2$ と、同じ桁です。

    #kotae[力は約 $1.8 times 10^3$~N（およそ 180 kg の物の重さ）、$N I approx 1.4 times 10^3$~A。\ $M approx 1.2 times 10^6$~A/m、原子1個あたり $1.4 times 10^(-23) space "A·m"^2$（目安と同じ桁）。]

    #strong[(8)]　面積が同じなので、力の比は、面積あたりの力の比です。丸める前の値で割ると
    $ (8.95 times 10^5) / 39.8 approx 2.2 times 10^4 $
    で、磁場の装置の力は、電場の装置の約2万倍です。同じ力を出すための電場 $E$ は、$epsilon_0 E^2 \/ 2 = B^2 \/ (2 mu_0)$ から
    $ E = B / sqrt(epsilon_0 mu_0) = 1.5 times 3.0 times 10^8 = 4.5 times 10^8 "V/m" $
    です。空気が放電する電場の150倍なので、この装置では出せません。

    2つの力の式は、どちらも「すき間のエネルギー密度」の形です。違いは、物質の助けを借りて、すき間の場をどこまで強くできるかにあります。

    #strong[分極]は、電場が、原子の中の電荷をずらしたり、双極子をもつ分子の向きをそろえたりして生まれます。どちらでも、放電する手前の電場では、(4) のとおり、電気量 $e$ の電荷を原子の大きさの数万分の1だけずらした分しかありません。しかも、膜の分極をどれだけ大きくしても、板を引くのはすき間の電場で、その上限は空気の放電で決まっています。

    #strong[磁化]では、鉄の原子が、中の電子のおかげで、はじめから磁気モーメントをもっています。磁場は、磁気モーメントを新しくつくるのではなく、向きをそろえるだけです。しかも鉄は強磁性で、原子どうしのあいだに、磁気モーメントの向きをそろえ合うはたらきがあります。そのため、わずか $6.0 times 10^2$~A/m の $H$ で、(7) のように、原子1個につき電子1個分ほどの磁気モーメントがそろいます。

    磁気モーメントをもつだけでは、これほどそろいません。常磁性のアルミニウム（磁化率 $2.2 times 10^(-5)$）では、同じ $H$ で、磁化は約 0.013 A/m です。

    そろった磁気モーメントは、鉄心の側面を長さあたり $1.2 times 10^6$~A/m で流れる磁化電流と同じです。鉄の中の道のり 0.40 m では $4.8 times 10^5$~A になり、コイルの $N I$ の約330倍です。強い磁場のほとんどを、電源ではなく鉄がつくっているのです。

    原子の磁気モーメントがそろいきると、鉄の助けは頭打ちになりますが、それは 2 T ほどで、(7) の 1.5 T よりも上です。だから、重い物を持ち上げる装置や、大きなモーターには磁場が使われます。

    #kotae[約 $2.2 times 10^4$ 倍。同じ力には $4.5 times 10^8$~V/m（放電する電場の150倍）が要る。\ 分極は電場が生んだわずかな分だけで、すき間の電場は放電で頭打ち。強磁性の鉄では、原子がもつ磁気モーメントが、小さな $H$ でそろって強い磁場をつくる。]
  ]
  #verify(
    unit: [$epsilon_0 E^2$ の単位は $"C·V/m"^3$ で、C·V は J、つまり N·m なので、$"N/m"^2$ です。$B^2 \/ mu_0$ の単位は T·A/m で、T は N/(A·m) なので、これも $"N/m"^2$ です。どちらも面積あたりの力になっています。],
    limit: [$t -> 0$（膜がない）とすると $E_upright(g) = V \/ g$ で、ふつうの平行板コンデンサーです。$mu_upright(r) -> infinity$ とすると $B -> mu_0 N I \/ (2 g)$ で、磁場はすき間だけで決まります。$g -> 0$ では $B -> mu_upright(r) mu_0 N I \/ ell$ で、すき間のない鉄心の値になります。],
    number: [力の大きさは、エネルギー密度からも確かめられます。磁束を一定にして板を $dif g$ だけ下げると、すき間の体積が $2 A dif g$ 増え、エネルギーが $(B^2 \/ (2 mu_0)) times 2 A dif g$ 増えます。これが引き下げる仕事なので、力は $B^2 A \/ mu_0$ です。],
  )
  #pitfall[
    - (2) で、板の電荷にすき間の電場 $E_upright(g)$ をそのままかける誤り：力が2倍の $epsilon_0 E_upright(g)^2$ になり、(4) は $0.16$~N になります。$E_upright(g)$ の半分は、板の電荷自身がつくる電場です。(3) のエネルギーの計算と2倍ちがうことで気づけます。
    - (5) で、すき間を1つだけ数える誤り：$B = mu_0 N I \/ (g + ell \/ mu_upright(r))$ となり、(7) の $N I$ が $8.4 times 10^2$~A と小さく出ます。磁場の通り道を指で1周たどり、すき間を何回横切るかを数えると気づけます。
    - (7) で、鉄の磁化を、すき間の $H = B \/ mu_0$ を使って $M = (mu_upright(r) - 1) H$ とする誤り：$2.4 times 10^9$~A/m になり、原子1個あたり $2.8 times 10^(-20) space "A·m"^2$ です。電子1個分の目安の約3000倍で、原子の中の電子の数ではとても足りないことから気づけます。
  ]
  #further[
    すき間を数 μm まで狭くすると、放電が育つだけの道のりがないので、空気は $3.0 times 10^6$~V/m よりずっと強い電場にも耐えます。そのため、髪の毛ほどの大きさの小さな機械では、電場で引く力もよく使われます。鉄の原子が磁気モーメントの向きをそろえ合うわけは、第54巻第2節「強磁性」で扱います。
  ]
]
