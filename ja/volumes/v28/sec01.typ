#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：時刻0に電流を流し始めた、限りなく長い直線導線（z軸）。点P（軸から距離s）に時刻tに届くのは、
// Pを中心とする半径ctの円の中の部分（|z| ≤ √(c²t² − s²)）の電流だけ。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s0 = 1.3
  let rr = 2.0
  let z0 = calc.sqrt(rr * rr - s0 * s0)
  line((0, -2.6), (0, 2.6), stroke: 1.2pt + c.sub)
  line((0, -z0), (0, z0), stroke: 3pt + c.orange)
  circle((s0, 0), radius: rr, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  circle((s0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((s0 + 0.1, 0.05), anchor: "south-west", lab(size: 8pt)[P])
  line((0, 0), (s0, 0), stroke: 0.6pt + c.ink)
  content((s0 / 2, -0.12), anchor: "north", lab(size: 8pt)[$s$])
  line((s0, 0), (0, z0), stroke: 0.6pt + c.blue)
  content((s0 * 0.55 + 0.1, z0 * 0.55), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$c t$])
  content((-0.31, z0 + 0.14), anchor: "east", lab(size: 8pt, fill: c.orange)[$z_0$])
  content((-0.31, -z0 - 0.14), anchor: "east", lab(size: 8pt, fill: c.orange)[$-z_0$])
  content((0.08, 2.5), anchor: "west", lab(size: 8pt, fill: c.sub)[導線（$z$軸）])
})

#opener(no: 1, title: [遅延ポテンシャル], subtitle: [電荷と電流の変化は、速さ$c$で遅れてポテンシャルに伝わる])

#goals(time: [80〜100分],
  [ローレンツゲージのポテンシャルの方程式に、波動方程式の遅延グリーン関数を使い、#strong[遅延ポテンシャル]を書ける],
  [遅延ポテンシャルが、電荷の保存からローレンツゲージの条件を満たすことを確かめられる],
  [変化がゆっくりなときにクーロンの法則・ビオ-サバールの法則の式に戻ることと、遅れを無視できない条件を見積もれる],
)

#prereq[第21巻第6・7節（時間変化する場のポテンシャル、ローレンツゲージ）、第27巻第7節（波動方程式の遅延グリーン関数）、第17巻第8節と第19巻第9節（静的なポテンシャルの式）、第15巻第9節（連続の式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

アンテナに高い振動数の電流を流すと、電磁波が出て、遠くの受信機に届きます。電荷や電流が時間とともに変わると、その影響は一瞬では伝わらず、速さ$c$で広がっていきます。

第21巻では、場をポテンシャル$phi$、$bold(A)$で書き、ローレンツゲージを選ぶと、それぞれが源のある波動方程式に従うことを見ました。

第27巻では、遅延グリーン関数を使って、その波動方程式を解きました。

この節では、2つを組み合わせて、電荷と電流からポテンシャルを求める式を作ります。この巻の放射の計算は、すべてこの式から始まります。

#recall(src: [第21巻第6・7節、第27巻第7節、第17巻第8節、第19巻第9節、第15巻第9節])[
  - ポテンシャル（第21巻第6・7節）：場は$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$です。ローレンツゲージ$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t = 0$を選ぶと、$c = 1 \/ sqrt(mu_0 epsilon_0)$として、マクスウェル方程式は、この条件と次の方程式を合わせたものと同じです。
    $ nabla^2 phi - 1 / c^2 (partial^2 phi) / (partial t^2) = -rho / epsilon_0, quad nabla^2 bold(A) - 1 / c^2 (partial^2 bold(A)) / (partial t^2) = -mu_0 bold(J) $
  - 遅延グリーン関数（第27巻第7節）：$nabla^2 psi - (1 \/ c^2) partial^2 psi \/ partial t^2 = -f$の、原因のあとにだけ応答する解は、次の式です。時刻$t - abs(bold(r) - bold(r)') \/ c$を遅れた時刻と呼びました。
    $ psi(bold(r), t) = integral (f(bold(r)', t - abs(bold(r) - bold(r)') \/ c)) / (4 pi abs(bold(r) - bold(r)')) dif V' $
  - 静的なポテンシャル（第17巻第8節、第19巻第9節）：電荷と定常電流のつくるポテンシャルは、次の式でした。
    $ phi = 1 / (4 pi epsilon_0) integral rho / abs(bold(r) - bold(r)') dif V', quad bold(A) = mu_0 / (4 pi) integral bold(J) / abs(bold(r) - bold(r)') dif V' $
  - 連続の式（第15巻第9節）：電荷は保存するので、$partial rho \/ partial t + op("div") bold(J) = 0$です。
]

#part[遅延ポテンシャル]

#step(1, [波動方程式の解を、そのまま使う])[
  $phi$の方程式は、第27巻の式で$f = rho \/ epsilon_0$とした形です。$bold(A)$の方程式は、直交座標の成分ごとに、$f = mu_0 J_x$などとした形です。

  点$bold(r)'$から点$bold(r)$までの距離を$R = abs(bold(r) - bold(r)')$、遅れた時刻を$t_"r" = t - R \/ c$と書くと、解は
  $ phi(bold(r), t) = 1 / (4 pi epsilon_0) integral (rho(bold(r)', t_"r")) / R dif V', quad bold(A)(bold(r), t) = mu_0 / (4 pi) integral (bold(J)(bold(r)', t_"r")) / R dif V' $
  です。$t_"r"$は$R$を通して$bold(r)'$にもよるので、源の点ごとに違う時刻の値を使います。
]

#definition(title: [定義　遅延ポテンシャル])[
  ステップ1の$phi$と$bold(A)$を、#strong[遅延ポテンシャル]（retarded potentials）と呼びます。

  点$bold(r)$の時刻$t$のポテンシャルを決めるのは、それぞれの源の点の、距離を光が進む時間$R \/ c$だけ前の電荷と電流です。
]

#readeq[
  - #strong[意味]：静的なポテンシャルの式の、$rho$と$bold(J)$の時刻を、遅れた時刻に置きかえただけの形です。遠くの源ほど、古い情報が届きます。
  - #strong[符号]：正の電荷は$phi$を正に、電流の各部分はその向きの$bold(A)$をつくります。
  - #strong[単位]：$phi$は$(1 \/ epsilon_0) times "C/m"^3 times "m"^2 = "C/(F/m·m)" = "V"$で、静的な場合と同じです。
  - #strong[確かめ]：$rho$と$bold(J)$が時刻によらなければ、$t_"r"$が何であっても値は同じなので、第17巻と第19巻の式に戻ります。
]

#part[ローレンツゲージの条件を確かめる]

ステップ1の式は、ローレンツゲージを選んだ方程式の解です。解そのものがローレンツゲージの条件を満たしていなければ、つじつまが合いません。それを確かめます。

#step(2, [$bold(r)$での微分と$bold(r)'$での微分の関係])[
  $bold(J)(bold(r)', t_"r") \/ R$は、$R$を通して$bold(r)$と$bold(r)'$の両方に依存し、$nabla' R = -nabla R$です。$bold(r)$で微分する$op("div")$は、$1 \/ R$と$t_"r"$だけを微分するので
  $ op("div") bold(J) / R = bold(J) dot nabla 1 / R - 1 / (R c) (partial bold(J)) / (partial t) dot nabla R $
  です（$nabla t_"r" = -nabla R \/ c$）。$bold(r)'$で発散をとると、時刻を固定して$bold(J)$の発散をとった項$[op("div")' bold(J)] \/ R$が加わります。$R$の勾配は符号が逆になるので
  $ op("div")' bold(J) / R = [op("div")' bold(J)] / R - op("div") bold(J) / R $
  です。ここで$[op("div")' bold(J)]$は、時刻を止めて$bold(r)'$で発散をとり、時刻$t_"r"$の値を入れたものです（$[thin]$は遅れた時刻の値の印）。
]

#block(breakable:false)[
#step(3, [電荷の保存から、条件が出る])[
  ステップ2の式を$bold(r)'$で全空間にわたって積分します。$op("div")' (bold(J) \/ R)$の積分は、ガウスの定理で遠くの面の流束になり、電流が限られた範囲にあれば0です（$R = 0$の点は、第19巻第9節と同じく、小さな球を除いて考えます）。したがって
  $ op("div") bold(A) = mu_0 / (4 pi) integral ([op("div")' bold(J)]) / R dif V' = -mu_0 / (4 pi) integral ([partial rho \/ partial t]) / R dif V' $
  です（連続の式）。一方、$phi$を$t$で微分すると、$rho(bold(r)', t - R \/ c)$の$t$での微分は$[partial rho \/ partial t]$なので
  $ mu_0 epsilon_0 (partial phi) / (partial t) = mu_0 / (4 pi) integral ([partial rho \/ partial t]) / R dif V' $
  です。2つを足すと0で、ローレンツゲージの条件$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t = 0$が成り立ちます。電荷が保存することが、ちょうど条件を支えています。
]
]

#part[遅れを無視できないとき]

#step(4, [ゆっくりした変化では、静的な式に戻る])[
  源の大きさと、源から調べる点までの距離が、どちらも$L$くらいとします。源が周期$T$（角振動数$omega$）で変わるとき、遅れ$R \/ c$は$L \/ c$くらいです。

  $L \/ c$が$T$よりずっと小さい、つまり$L$が波長$lambda = c T$よりずっと小さければ、$rho(bold(r)', t_"r") approx rho(bold(r)', t)$で、ポテンシャルは各時刻の静的な式で求まります。

  このような変化を、準定常と呼びます。第20巻第2節で、各時刻の磁場をその時刻の電流から求めた準定常電流は、この場合です。

  たとえば、家庭の電気（50~Hz）の波長は$lambda = (3.0 times 10^8 \/ 50)$~m $= 6.0 times 10^6$~mで、部屋の大きさとは比べものにならないので、準定常です。

  一方、携帯電話の電波（約1~GHz）では$lambda approx 0.3$~mで、アンテナの大きさや受信機までの距離と同じくらいか、それより短いので、遅れを無視できません。
]

#example("read-1",split:false,title: [時刻0に電流を流し始めた導線])[
  $z$軸にそった限りなく長い導線に、時刻0から一定の電流$I_0$を流し始めます（$t < 0$では0）。軸から距離$s$の点Pの$bold(A)$を求めます。

  電流はどこでも同じなので、導線に電荷はたまらず（$rho = 0$）、$phi = 0$です。

  導線の点$z$からPまでの距離は$R = sqrt(s^2 + z^2)$で、その点の電流がPでの積分に入るのは、遅れた時刻$t - R \/ c > 0$、つまり$R < c t$のときだけです。

  $c t < s$なら導線のどこからも変化が届いていないので、$bold(A) = bold(0)$です。$c t > s$では、$abs(z) < z_0 = sqrt(c^2 t^2 - s^2)$の部分だけが積分に残り（図1.1）、電流は$z$の向きなので
  $ A_z = mu_0 / (4 pi) integral_(-z_0)^(z_0) I_0 / sqrt(s^2 + z^2) dif z = (mu_0 I_0) / (2 pi) ln (z_0 + sqrt(s^2 + z_0^2)) / s = (mu_0 I_0) / (2 pi) ln (sqrt(c^2 t^2 - s^2) + c t) / s $
  です（$integral dif z \/ sqrt(s^2 + z^2) = ln(z + sqrt(s^2 + z^2))$、$sqrt(s^2 + z_0^2) = c t$）。電流を流し始めた知らせは、時刻$s \/ c$にPに届き、そのあと$A_z$は少しずつ大きくなります。
]

#zu("1.1", fig11, [時刻0に電流を流し始めた導線。点Pの時刻$t$のポテンシャルを決めるのは、Pを中心とする半径$c t$の円の中にある部分（太線、$abs(z) <= z_0$）の電流だけ。])

#stuck[
  #qa(
    [ステップ2の$[op("div")' bold(J)]$と、$op("div")' (bold(J) \/ R)$は、何が違うのですか。],
    [$[op("div")' bold(J)]$は、電流密度$bold(J)(bold(r)', t')$を、時刻$t'$を止めて$bold(r)'$で微分してから、$t' = t_"r"$を入れたものです。$op("div")' (bold(J) \/ R)$は、$t_"r"$を入れたあとの関数を、$bold(r)'$で微分したもので、$t_"r"$と$1 \/ R$を通した微分も含みます。この違いを分けて書くのが、ステップ2の計算です。],
  )
  #qa(
    [ポテンシャルが遅れて伝わるなら、ゲージを変えるとどうなりますか。],
    [クーロンゲージ（第21巻第7節）では、$phi$は各時刻のクーロンの式で決まり、遅れません。それでも、電場と磁場は同じです。$bold(A)$の側が、$phi$の遅れない部分を打ち消すからです。ゲージによって変わるのはポテンシャルの見かけで、観測できる場は速さ$c$で伝わります。],
  )
]

#misread[
  「電場は、遅れた時刻の電荷がつくるクーロンの電場で、磁場は、遅れた時刻の電流のビオ-サバールの磁場」は誤りです。

  遅れるのはポテンシャルで、電場と磁場は、遅延ポテンシャルを$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$と微分して求めます。微分は$t_"r"$にもはたらくので、電荷と電流の時間の変化の割合を含む項が加わります。

  その項が、遠くまで届く電磁波（第3節）をつくります。
]

#summary[遅延ポテンシャルは、静的な式の$rho$、$bold(J)$を遅れた時刻の値にしたものです。\ ローレンツゲージの条件を満たし、$R << lambda$なら静的な式に戻ります。]

#exercise("E1-0", [電流を止めたあとに届く変化],kind:[例題])[
真空中で、無限に長い導線を$z$軸に沿って置きます。導線の全体に同時に、時刻0から10~nsの間だけ$+z$向きに一定の電流を流します。

光の速さは$c=0.30$~m/nsです。時刻30~nsに点$(3,0,0)$~mでベクトルポテンシャルを求めるとき、積分に残る導線の範囲を$abs(z)$で表してください。両端の瞬間は除きます。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  遅れの大きさを見積もります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　月までの距離$3.84 times 10^8$~mを、電波が進む時間を求めなさい。],
    [(2)　長さ0.3~mの回路の中で、遅れ$L \/ c$を、家庭の電気（50~Hz）と電子レンジのマイクロ波（2.45~GHz）の、それぞれの周期と比べなさい。準定常とみてよいのはどちらですか。],
  )
]

#exercise("s1.2", [1.2])[
  $z$軸に沿う無限に長い導線に時刻0から一定の電流$I_0$を$+z$向きに流します。軸から距離$s$の点で$phi=0$です。$c t > s$の時刻を考え、$w = sqrt(c^2 t^2 - s^2)$と書きます。$A_z=(mu_0 I_0 \/ (2 pi)) ln((w+c t) \/ s)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$E_z = -partial A_z \/ partial t = -mu_0 I_0 c \/ (2 pi w)$を示しなさい。],
    [(2)　$bold(B) = op("rot") bold(A)$の方位角の向きの成分が、$B_phi = -partial A_z \/ partial s = mu_0 I_0 c t \/ (2 pi s w)$であることを示しなさい。],
    [(3)　$t -> infinity$で、$E_z$と$B_phi$がどうなるかを調べ、第19巻第4節の直線電流の磁場と比べなさい。],
  )
]

#exercise("s1.3", [1.3])[
  電荷が保存しない（$partial rho \/ partial t + op("div") bold(J) != 0$となる）源を、ステップ1の式に入れたとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点の点電荷が、時刻0から$q(t) = q_0 t \/ tau$と増えます（$t < 0$では0。電流はどこにもありません）。$phi$と$bold(A)$を書き、$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t$を求めなさい。],
    [(2)　一般に、ステップ3のどこが成り立たなくなり、ポテンシャルの方程式とマクスウェル方程式の関係がどうなるかを説明しなさい。],
  )
]

#deepdive[
  遅延ポテンシャルを微分すると、電場と磁場を、遅れた時刻の$rho$、$partial rho \/ partial t$、$bold(J)$、$partial bold(J) \/ partial t$で直接書く式が得られます（ジェフィメンコの式と呼ばれます）。

  また、遅延ポテンシャルの組$(phi \/ c, bold(A))$は、相対論では1つの4元ベクトルとしてまとまります（第31巻第2節「4元ポテンシャル」）。

  波動方程式には、原因より前に応答する解（先進ポテンシャル）もありますが、第27巻第7節「波動方程式のグリーン関数」と同じ理由で使いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ポテンシャルの方程式に遅延グリーン関数を使い、遅延ポテンシャルを書ける], [ステップ1、定義、式を読む、確認問題1.3(1)]),
  ([遅延ポテンシャルがローレンツゲージの条件を満たすことを、電荷の保存から確かめられる], [ステップ2・3、手が止まりやすいところ、確認問題1.3]),
  ([準定常とみてよい条件を見積もり、遅れを無視できない例で場を求められる], [ステップ4、#study-ref("read-1")[解説例「時刻0に電流を流し始めた導線」]、図1.1、よくある誤解、確認問題1.1・1.2]),
)

#nextsec([第2節　振動する電気双極子])[
  いちばん簡単な放射の源は、電荷の向きが行ったり来たりする電気双極子です。次の節では、その遅延ポテンシャルを、遠くの点で近似して求めます。
]
]
