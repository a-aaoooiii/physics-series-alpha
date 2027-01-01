#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：z の向き（紙面の手前向き）に進む重力波が通るときの、xy 面の粒子の輪（12個、半径1）の形。
// 上：+ の偏り（h_+ = A cos ωt）、下：× の偏り（h_× = A cos ωt）。A = 0.35 と大げさに描いた。灰の破線は元の円。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 0.35
  let r0 = 0.62
  let dx = 2.25
  let phases = (0, 1, 2, 3)
  let plab = ([$omega t = 0$], [$pi slash 2$], [$pi$], [$3 pi slash 2$])
  for (row, kind) in ((0, "plus"), (1, "cross")) {
    let y0 = -row * 1.9
    for (k, ph) in phases.enumerate() {
      let x0 = 1.6 + k * dx
      let h = A * calc.cos(ph * calc.pi / 2)
      circle((x0, y0), radius: r0, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
      let pts = range(0, 73).map(j => {
        let th = j * 2 * calc.pi / 72
        let (cx, cy) = (calc.cos(th), calc.sin(th))
        if kind == "plus" { (x0 + r0 * cx * (1 + h / 2), y0 + r0 * cy * (1 - h / 2)) } else { (x0 + r0 * (cx + h / 2 * cy), y0 + r0 * (cy + h / 2 * cx)) }
      })
      line(..pts, stroke: 0.9pt + (if kind == "plus" { c.blue } else { c.orange }))
      for j in range(12) {
        let th = j * 2 * calc.pi / 12
        let (cx, cy) = (calc.cos(th), calc.sin(th))
        let p = if kind == "plus" { (x0 + r0 * cx * (1 + h / 2), y0 + r0 * cy * (1 - h / 2)) } else { (x0 + r0 * (cx + h / 2 * cy), y0 + r0 * (cy + h / 2 * cx)) }
        circle(p, radius: 0.05, fill: c.ink, stroke: none)
      }
      if row == 0 { content((x0, y0 + 0.95), anchor: "south", lab(size: 8pt)[#plab.at(k)]) }
    }
    content((0.55, y0), anchor: "east", lab(size: 8pt)[#(if kind == "plus" { [$+$の偏り] } else { [$times$の偏り] })])
  }
  // 座標の向き
  arr((9.7, -1.4), (10.3, -1.4), color: c.sub, s: 0.4)
  arr((9.7, -1.4), (9.7, -0.8), color: c.sub, s: 0.4)
  content((10.35, -1.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((9.7, -0.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

// 図6.2：ある瞬間に、輪の中心の粒子から見て、まわりの粒子が受ける相対的な加速度の向き（ḧ > 0 の瞬間）。
// 左：+ の偏り（(x, −y) の向き）、右：× の偏り（(y, x) の向き）。
#let fig62 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  group({
    set-origin((0, 0))
    quiver((x, y) => (x, -y), r: 1.0, n: 5, scale: 0.34, color: c.blue)
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((0, -1.35), anchor: "north", lab(size: 8pt)[$+$の偏り])
  })
  group({
    set-origin((3.6, 0))
    quiver((x, y) => (y, x), r: 1.0, n: 5, scale: 0.34, color: c.orange)
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((0, -1.35), anchor: "north", lab(size: 8pt)[$times$の偏り])
  })
})

#opener(no: 6, title: [重力波], subtitle: [時空のゆがみが、光の速さで伝わる])

#goals(time: [80〜100分],
  [真空の$square overline(h)_(mu nu) = 0$の平面波の解を書き、#strong[重力波]が光の速さで伝わる横波であることを示せる],
  [残ったゲージの自由を使い、重力波を2~つの偏り$h_+$、$h_times$だけで表せる（TTゲージ）],
  [重力波が通るときの、自由な粒子の間の距離の変化$Delta L slash L = h slash 2$を計算し、粒子の輪の変形を描ける],
)

#prereq[#box[第5節]（線形化したアインシュタイン方程式、ゲージ変換、ローレンツゲージ）、#box[第11巻]#sym.wj;#box[第10節]（平面波、波数ベクトル）、#box[第48巻]#sym.wj;#box[第4〜6節]（時空の測地線方程式、潮汐力と曲率、計量から距離を測る）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第5節]で、重力が弱いとき、アインシュタイン方程式は$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$という波動方程式になることを見ました。

電磁気では、同じ形の$square A^mu = -mu_0 J^mu$から、電荷がなくても伝わる電磁波（光）が出てきました。それなら、物質のない場所でも、時空のゆがみ$h_(mu nu)$が波として伝わるはずです。

アインシュタインは1916~年にこの波を予言しましたが、とても弱いため、実際にとらえられたのは、約100~年後の2015~年でした（発表は2016~年）。

波が通ると、自由に動く2つの粒子の間隔はどう変わるでしょうか。粒子の座標と、計量から求める距離を区別して調べます。

#recall(src: [#box[第5節]、#box[第11巻]#sym.wj;#box[第10節]、#box[第48巻]#sym.wj;#box[第4〜6節]])[
  - 線形化したアインシュタイン方程式（#box[第5節]）：$overline(h)_(mu nu) = h_(mu nu) - (1 slash 2) eta_(mu nu) h$について、ローレンツゲージ$partial^mu overline(h)_(mu nu) = 0$では$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$です（$c = 1$）。ゲージ変換$x^mu -> x^mu + xi^mu$では
    $ overline(h)_(mu nu) -> overline(h)_(mu nu) - partial_mu xi_nu - partial_nu xi_mu + eta_(mu nu) partial_alpha xi^alpha $
    と変わり、発散は$square xi_nu$だけ変わります。
  - 平面波（#box[第11巻]#sym.wj;#box[第10節]）：3~次元の波動方程式の解$u = A cos(bold(k) dot bold(x) - omega t)$（#box[第11巻]の位置$bold(r)$を、ここでは$bold(x)$と書きます）を平面波と呼び、$bold(k)$を波数ベクトルと呼びました。波は$bold(k)$の向きに速さ$omega slash abs(bold(k))$で進みます。
  - 測地線と距離（#box[第48巻]#sym.wj;#box[第4・6節]）：自由な粒子は、測地線方程式
    $ (dif^2 x^lambda) / (dif tau^2) + Gamma^lambda_(alpha beta) u^alpha u^beta = 0 $
    にしたがいます。$g_(0 i) = 0$のとき、同じ時刻$t$の2#sym.wj;点の距離は、計量の空間の部分$g_(i j) dif x^i dif x^j$の平方根を、2#sym.wj;点を結ぶ線にそって足したものです。
  - 潮汐力と曲率（#box[第48巻]#sym.wj;#box[第5節]）：すぐ近くを自由落下する2~つの粒子の間隔$xi^i$は$upright(d)^2 xi^i slash upright(d) t^2 = -R^i""_(0 j 0) xi^j$で変わり、この相対的な加速度が潮汐力でした。
]

#part[真空を伝わる波]

#step(1, [平面波の解])[
  物質のない場所では$T_(mu nu) = 0$で、方程式は$square overline(h)_(mu nu) = 0$です。10~個の成分がそれぞれ、速さ1（光の速さ）の波動方程式を満たします。そこで、平面波
  $ overline(h)_(mu nu) = A_(mu nu) cos(bold(k) dot bold(x) - omega t) $
  を考えます（$A_(mu nu)$は定数で、$mu$、$nu$について対称）。$square = nabla^2 - partial_t^2$を作用させると$(-|bold(k)|^2 + omega^2) overline(h)_(mu nu)$なので、解であるためには$omega = |bold(k)|$です。

  波は光の速さで進みます。ローレンツゲージの条件は、微分すると$sin$の係数として
  $ k^mu A_(mu nu) = 0, quad k^mu = (omega, bold(k)) $
  になります（4~つの式）。
]

#step(2, [ゲージの自由がまだ残っている])[
  $square xi_nu = 0$を満たす$xi$でゲージ変換しても、発散は変わらないので、ローレンツゲージのままです。同じ波と同じ形の$xi_nu = B_nu sin(bold(k) dot bold(x) - omega t)$（$B_nu$は定数）を選ぶと、振幅は
  $ A'_(mu nu) = A_(mu nu) - k_mu B_nu - k_nu B_mu + eta_(mu nu) k^alpha B_alpha $
  と変わります（$k_mu = eta_(mu nu) k^nu = (-omega, bold(k))$）。4~つの数$B_nu$を選べるので、さらに4~つの成分を0にできます。
]

#step(3, [$z$の向きに進む波で、成分を消す])[
  $bold(k) = (0, 0, omega)$の波で、$omega = 1$とします（$omega$は$B_nu$にかかるだけなので、一般の$omega$でも同じです）。$k^mu = (1, 0, 0, 1)$、$k_mu = (-1, 0, 0, 1)$なので、ローレンツゲージの条件は$A_(0 nu) + A_(3 nu) = 0$です。ステップ2の式で成分ごとに書くと
  $ A'_(0 0) = A_(0 0) + B_0 - B_3, quad A'_(0 1) = A_(0 1) + B_1, quad A'_(0 2) = A_(0 2) + B_2 $
  $ A'_(1 1) = A_(1 1) + B_0 + B_3, quad A'_(2 2) = A_(2 2) + B_0 + B_3 $
  で、$A'_(1 2) = A_(1 2)$は変わりません。$B_1 = -A_(0 1)$、$B_2 = -A_(0 2)$、$B_0 - B_3 = -A_(0 0)$と選ぶと、$A'_(0 0) = A'_(0 1) = A'_(0 2) = 0$になり、ローレンツゲージの条件から、$3$の添字をふくむ成分もすべて0になります。

  最後に$B_0 + B_3 = -(A_(1 1) + A_(2 2)) slash 2$と選ぶと、$A'_(1 1) = -A'_(2 2) = (A_(1 1) - A_(2 2)) slash 2$になります。残るのは、$A'_(1 1) = -A'_(2 2)$と$A'_(1 2) = A'_(2 1)$の2~つの数だけです。このとき、トレースは0なので$overline(h) = h = 0$で、$overline(h)_(mu nu) = h_(mu nu)$です。
]

#definition(title: [定義　重力波])[
  物質のない場所で、アインシュタイン方程式を満たして光の速さで伝わる時空のゆがみの波を、#strong[重力波]（gravitational wave）と呼びます。

  $z$の向きに進む重力波は、座標をうまく選ぶと（TTゲージ）、0でない成分が
  $ h_(x x) = -h_(y y) = h_+ (t - z), quad h_(x y) = h_(y x) = h_times (t - z) $
  だけになります。$h_+$と$h_times$を、重力波の2~つの偏り（偏光）と呼びます。
]

#readeq[
  - #strong[意味]：TTは、横波（transverse）でトレースが0（traceless）という意味です。0でない成分は、進む向き$z$に垂直な$x$、$y$の成分だけです。
  - #strong[成分の数]：対称な$A_(mu nu)$の10~個から、ローレンツゲージで4~つ、残ったゲージの自由で4~つ減って、2~つです。電磁波の偏光も2~つでした。
  - #strong[単位]：$h_+$、$h_times$は単位のない数で、ステップ5で見るように、その半分が長さの変わる割合です。以下、$h_+$や$h_times$の大きさをまとめて$h$と書きます（TTゲージで0になるトレースの$h$とは別）。
  - #strong[確かめ]：$t - z$だけの関数なので、どんな形の波も、形を変えずに速さ1で$z$の向きに進みます。
]

#part[重力波が通ると]

#step(4, [自由な粒子は、座標の上で止まっている])[
  はじめ止まっていた粒子（$u^mu = (1, 0, 0, 0)$）の測地線方程式は、$upright(d) u^i slash upright(d) tau = -Gamma^i_(0 0)$です。#box[第5節]の1~次のクリストッフェル記号では
  $ Gamma^i_(0 0) = 1 / 2 (2 partial_0 h_(i 0) - partial_i h_(0 0)) = 0 $
  です（TTゲージでは$h_(0 mu) = 0$）。粒子は、波が通っても同じ座標$x^i$にいつづけます。TTゲージの座標は、自由な粒子に目盛りを貼りつけた座標です。
]

#step(5, [粒子の間の距離は変わる])[
  $z = 0$の面で、原点と$(L_0, 0, 0)$にいる2~つの粒子の距離を、同じ時刻$t$で測ります。$x$の向きの線にそって$g_(x x) = 1 + h_+$なので
  $ L = integral_0^(L_0) sqrt(1 + h_+) dif x = L_0 sqrt(1 + h_+) approx L_0 (1 + h_+ / 2) $
  です。$h_+$は$x$によらないので根号を積分の外に出し、平方根を1~次まで展開しました。$y$方向では$g_(y y)=1-h_+$と符号が逆になり、距離は$L_0 (1-h_+ slash 2)$です。$z$方向の距離は変わりません。
]

#theorem(title: [定理　重力波による距離の変化])[
  $z$の向きに進む重力波が通るとき、$x y$面の中で、$x$#sym.wj;軸から角$theta$の向きに$L_0$離れた2~つの自由な粒子の距離は
  $ (Delta L) / L_0 = 1 / 2 (h_+ cos 2 theta + h_times sin 2 theta) $
  の割合で変わります。確認問題6.2の小問1でこの式を導きます。
]

#zu("6.1", fig61, [$z$の向き（紙面の手前向き）に進む重力波で、$x y$面の粒子の輪が変形するようす（変形を大げさに描いた）。#h(1.2pt)$+$の偏り（青）は$x$と$y$の向きに、$times$の偏り（橙）は45° 回した向きに、交互にのび縮みする。])

#step(6, [輪の変形と、潮汐力])[
  半径$r_0$の輪の上の粒子$(r_0 cos theta, r_0 sin theta)$は、#h(1.2pt)$+$の偏りでは$x$の向きに$1 + h_+ slash 2$~倍、$y$の向きに$1 - h_+ slash 2$~倍にのび縮みして見え、輪は楕円になります（図6.1）。

  $h_+$が振動すると、楕円は縦長と横長を交互にくり返します。$times$の偏りは、同じ変形を45° 回したものです。

  距離で測った粒子の間隔$xi^i = x^i + (1 slash 2) h_(i j) x^j$（$x^i$は座標の差。ゲージ変換の$xi$とは別）を時間で2~回微分すると、$h$の1~次で$upright(d)^2 xi^i slash upright(d) t^2 = (1 slash 2) dot.double(h)_(i j) xi^j$です（図6.2）。

  思い出そうの潮汐力の式とくらべると$R^i""_(0 j 0) = -(1 slash 2) dot.double(h)_(i j)$で、真空でも曲率は0ではありません。重力波は、伝わっていく潮汐力です。
]

#zu("6.2", fig62, [ある瞬間に、輪の中心の粒子から見て、まわりの粒子が受ける相対的な加速度（$dot.double(h) > 0$のとき）。#h(1.2pt)$+$の偏り（左）は$x$の向きにのばし$y$の向きに縮め、$times$の偏り（右）はそれを45° 回した形。])

#example("read-8",split:false,title: [地上で測る距離の変化])[
  2015~年に初めてとらえられた重力波（ブラックホールどうしの合体）は、地球に届いたとき、いちばん大きいところで$h approx 1.0 times 10^(-21)$でした。長さ4.0~kmの2#sym.wj;点の距離の変化は
  $ Delta L = h / 2 L_0 = 1.0 times 10^(-21) / 2 times 4.0 times 10^3 approx 2.0 times 10^(-18) "m" $
  です。陽子の半径は$8.4 times 10^(-16)$~mなので、その約400分の1です。波に垂直な向きなら、地球と太陽の距離（$1.5 times 10^11$~m）でも、変化は$7.5 times 10^(-11)$~mで、原子1~つ分ほどです。
]

#misread[
  「TTゲージでは粒子の座標が変わらないので、重力波が通っても粒子の間の距離は変わらない」は誤りです。

  座標は時空の点の番地で、距離は計量で測ります。座標が同じでも$g_(x x) = 1 + h_+$が変わるので、距離は$h_+ slash 2$の割合で変わります（ステップ5）。

  輪の中心の粒子から見れば、まわりの粒子は潮汐力と同じ相対的な加速度で動きます（ステップ6）。どちらの見方でも、測れる距離の変化は同じです。
]

#summary[真空の重力波は光の速さで伝わる横波で、偏りは$h_+$と$h_times$の2~つです。\ 通るとき、垂直な面の中の距離が$h slash 2$の割合でのび縮みします。]

#exercise("E6-0", [伸び縮みしない向き],kind:[例題])[
$z$#sym.wj;方向に進む重力波の2つの偏りが、ある瞬間に$h_+=h_times=h>0$となりました。波長に比べて十分短い線を$x y$面に置きます。

両端が自由に動くとき、長さの変化が1~次で消える向きを、$x$#sym.wj;軸からの角度で求めてください。角度は0~度以上180~度未満とします。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  重力波の解を確かめます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　どんな定数$A_(mu nu)$でも、$h_(mu nu) = A_(mu nu) cos(omega (t - z))$が$square h_(mu nu) = 0$を満たすことを示しなさい。],
    [(2)　TTゲージの形（$h_(x x) = -h_(y y) = h_+$、$h_(x y) = h_times$、ほかは0）で、トレースが0であることと、#h(1.2pt)$partial^mu h_(mu nu) = 0$を確かめなさい。],
    [(3)　ステップ3の波で、振幅が$A_(0 0) = A_(3 3) = -A_(0 3) = a$（ほかは0）のとき、$B_nu$を求めて、$A'_(mu nu)$がすべて0になることを示しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  距離の変化を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x$#sym.wj;軸から角$theta$の向きの線で$g_(i j) dif x^i dif x^j$を書き、定理の式を導きなさい（$h$の1~次）。],
    [(2)　$times$の偏りで、距離がいちばんのびる向きと、いちばん縮む向きを答え、$h_times > 0$の瞬間の輪の形を描きなさい。],
    [(3)　ステップ6の$upright(d)^2 xi^i slash upright(d) t^2 = (1 slash 2) dot.double(h)_(i j) xi^j$を、#h(1.2pt)$+$の偏りで、座標の差が$(L_0, 0)$の2~つの粒子について確かめなさい（距離で測った間隔は$xi^x = L_0 (1 + h_+ slash 2)$、$xi^y = 0$）。],
  )
]

#exercise("s6.3", [6.3])[
  大きさを見積もります（$c = 3.0 times 10^8$~#box[m/s]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$h = 1.0 times 10^(-21)$の重力波が地球と月を結ぶ線に垂直に進むとき、地球と月の距離（$3.84 times 10^8$~m）は最大でいくら変わりますか。],
    [(2)　振動数100~Hzの重力波の波長を求めなさい。],
    [(3)　（2）の波長とくらべて、長さ4~kmの検出器の中で$h$を一定とみてよい理由を説明しなさい。],
  )
]

#deepdive[
  重力波も、電磁波と同じようにエネルギーを運びます。エネルギーは$h$の2~次の量で、単位面積を単位時間に通るエネルギー（エネルギーの流れ）は、SIで$(c^3 slash (16 pi G)) chevron.l dot(h)_+^2 + dot(h)_times^2 chevron.r$です（$chevron.l dots.c chevron.r$は時間の平均）。

  #box[第7節]では、これを使って、回る連星が失うエネルギーを求めます。重力波の速さが光の速さに等しいことは、2017~年の中性子星の合体で、重力波とガンマ線がほぼ同時（1.7~秒差）に届いたことで、$10^(-15)$程度の精度で確かめられました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平面波の解を書き、重力波が光の速さで伝わる横波であることを示せる], [ステップ1、定義（重力波）、式を読む、確認問題6.1(1)]),
  ([残ったゲージの自由を使い、重力波を2~つの偏りで表せる], [ステップ2・3、定義（重力波）、確認問題6.1(2)(3)]),
  ([距離の変化$Delta L slash L = h slash 2$を計算し、粒子の輪の変形を描ける], [ステップ4〜6、定理（重力波による距離の変化）、図6.1、図6.2、#study-ref("read-8")[解説例「地上で測る距離の変化」]、よくある誤解、確認問題6.2・6.3]),
)

#nextsec([第7節　重力波の放射と検出])[
  重力波は、何から、どのくらいの強さで出るのでしょうか。線形化した方程式を電磁気の遅延ポテンシャルと同じ方法で解き、回る連星から出る重力波と、それをとらえる干渉計を調べます。
]
]
