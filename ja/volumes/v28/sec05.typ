#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：加速度aで動く点電荷のまわりの放射の向きの分布（aを含む平面の断面）。
// 青い曲線は向きごとの強さ（∝ sin²Θ、Θ はaからの角）を原点からの距離で表したもの。
// aの向き（点線）には出ず、aに垂直な向きで最も強い。速度v（灰色の矢印）の向きにはよらない。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.55
  let al = 60 * calc.pi / 180
  let ua = (calc.cos(al), calc.sin(al))
  let un = (-calc.sin(al), calc.cos(al))
  let lobe(sg) = range(0, 181).map(i => {
    let t = i * calc.pi / 180
    let rr = S * calc.pow(calc.sin(t), 2)
    let pa = rr * calc.cos(t)
    let pn = sg * rr * calc.sin(t)
    (pa * ua.at(0) + pn * un.at(0), pa * ua.at(1) + pn * un.at(1))
  })
  line(..lobe(1), close: true, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line(..lobe(-1), close: true, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((-1.9 * ua.at(0), -1.9 * ua.at(1)), (1.9 * ua.at(0), 1.9 * ua.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((1.95 * ua.at(0), 1.95 * ua.at(1)), anchor: "south-west", lab(size: 8pt, fill: c.sub)[ここには出ない])
  arr((0, 0), (0.85 * ua.at(0), 0.85 * ua.at(1)), color: c.orange, w: 1.3pt)
  content((0.85 * ua.at(0) + 0.08, 0.85 * ua.at(1) - 0.05), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(a)$])
  arr((0, 0), (1.45, 0), color: c.sub, w: 1pt)
  content((1.5, -0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[$bold(v)$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((1.45 * un.at(0) - 0.1, 1.45 * un.at(1) + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[最も強い])
})

// 図5.2：古典的な水素原子で、電子の軌道の半径が時間とともに小さくなるようす。
// r/a₀ = (1 − t/t₀)^{1/3}。初めはゆっくり、最後に急に0になる。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 2.2
  xy-axes(x0: 0, x1: 1.08, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.5, 1), xl: [$t \/ t_0$], yl: [$r \/ a_0$])
  fplot(x => calc.pow(1 - x, 1 / 3), 0, 1, sx: sx, sy: sy, n: 240, stroke: 1.2pt + c.blue)
})

#opener(no: 5, title: [ラーモアの公式], subtitle: [加速する電荷は、必ず放射する])

#goals(time: [80〜100分],
  [ゆっくり動く点電荷のベクトルポテンシャルから、遠くの磁場と電場を、加速度で書ける],
  [#strong[ラーモアの公式] $P = q^2 a^2 \/ (6 pi epsilon_0 c^3)$を導き、放射の向きが加速度で決まることを説明できる],
  [古典的な水素原子が放射でつぶれるまでの時間を見積もり、古典物理だけでは原子が安定しないことを説明できる],
)

#prereq[第1〜4節、第21巻第2節（アンペール-マクスウェルの法則）、第4巻第3節（ベクトル三重積）、第4巻第4節（等速円運動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2〜4節では、2つの球のあいだを電流が行き来する双極子を考えました。では、電子が1つ、加速しながら動いているときはどうでしょうか。

原子の中の電子、加速器の電子、雷の中の電子など、放射のもとは多くの場合、動く1つ1つの電荷です。

この節では、ゆっくり動く1つの点電荷が出す放射を、加速度だけで書き表します。

#recall(src: [第1〜4節、第21巻第2節、第4巻第3節、第4巻第4節])[
  - 遅延ポテンシャル（第1節）：$bold(A) = (mu_0 \/ 4 pi) integral bold(J)(bold(r)', t - abs(bold(r) - bold(r)') \/ c) \/ abs(bold(r) - bold(r)') dif V'$です。
  - 放射場（第3節）：双極子モーメント$bold(p)$の放射場は、遅れた時刻$t_"r" = t - r \/ c$の$dot.double(bold(p))$で
    $ bold(E) = mu_0 / (4 pi r) (hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))), quad bold(B) = 1 / c hat(bold(r)) times bold(E) $
  - 放射電力（第4節）：全体では$P = mu_0 dot.double(p)^2 \/ (6 pi c)$です。向きごとには、$dot.double(bold(p))$からの角を$theta$として$upright(d) P \/ upright(d) Omega = mu_0 dot.double(p)^2 sin^2 theta \/ (16 pi^2 c)$です。
  - アンペール-マクスウェルの法則（第21巻第2節）：$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$です。電流のないところでは、$mu_0 epsilon_0 = 1 \/ c^2$から$partial bold(E) \/ partial t = c^2 op("rot") bold(B)$です。
  - ベクトル三重積（第4巻第3節）：$bold(X) times (bold(Y) times bold(Z)) = bold(Y)(bold(X) dot bold(Z)) - bold(Z)(bold(X) dot bold(Y))$です。
  - 等速円運動（第4巻第4節）：半径$r$、速さ$v$の等速円運動の加速度は、中心を向き、大きさ$v^2 \/ r$です。
]

#part[1つの電荷が出す放射]

#step(1, [ゆっくり動く点電荷のベクトルポテンシャル])[
  電荷$q$が、原点の近くを位置$bold(r)_q (t)$、速度$bold(v) = dot(bold(r))_q$で動いているとします。電流密度は電荷のいる点だけで0でなく、その体積積分は$integral bold(J) dif V' = q bold(v)$です。

  遠くの点（$r >> abs(bold(r)_q)$）では、第2節のステップ3と同じように、分母の距離を$r$に、遅れた時刻を$t_"r" = t - r \/ c$に置きかえて
  $ bold(A) approx mu_0 / (4 pi r) q bold(v)(t_"r") = mu_0 / (4 pi r) dot(bold(p))(t_"r"), quad bold(p) = q bold(r)_q $
  です。$bold(p) = q bold(r)_q$は、電荷の原点のまわりの双極子モーメントです。遅れた時刻の置きかえでは、電荷の位置による遅れの違い（$abs(bold(r)_q) \/ c$程度）のあいだに、電荷の位置も速度もほとんど変わらないとしました。

  運動が変わるのにかかる時間$abs(bold(r)_q) \/ v$がこれよりずっと長いこと、つまり$v << c$が条件です（正確な扱いは第9節）。
]

#block(breakable:false)[
#step(2, [遠くの磁場])[
  $bold(A)$の$x$成分を$g(r, t) = mu_0 dot(p)_x (t - r \/ c) \/ (4 pi r)$と書くと、$g$は$r$を通してだけ位置による関数で、その勾配は$(partial g \/ partial r) hat(bold(r))$です。

  遠くの領域では、$r$の微分が$1 \/ r$にかかる項は$1 \/ r^2$で小さく、遅れた時刻$t - r \/ c$にかかる項だけが残ります。

  つまり$partial g \/ partial r approx -(1 \/ c) partial g \/ partial t$です。一定のベクトル$bold(u)$と関数$g$について、回転の定義から$op("rot")(g bold(u)) = (op("grad") g) times bold(u)$なので、3つの成分を足して
  $ bold(B) = op("rot") bold(A) approx -1 / c hat(bold(r)) times (partial bold(A)) / (partial t) = -1 / c hat(bold(r)) times mu_0 / (4 pi r) dot.double(bold(p)) = mu_0 / (4 pi r c) dot.double(bold(p)) times hat(bold(r)) $
  です。遠くの領域では、$op("rot")$を$-(1 \/ c) hat(bold(r)) times partial \/ partial t$に置きかえればよいわけです。ここでも$dot.double(bold(p)) = q bold(a)$は遅れた時刻の値です。
]
]

#step(3, [遠くの電場])[
  電荷から離れた点では$partial bold(E) \/ partial t = c^2 op("rot") bold(B)$です。ステップ2と同じように、遠くの領域では$op("rot")$を$-(1 \/ c) hat(bold(r)) times partial \/ partial t$に置きかえられます（$bold(B)$の式の$hat(bold(r))$を微分した項も$1 \/ r^2$で小さいからです）。したがって
  $ (partial bold(E)) / (partial t) = -c hat(bold(r)) times (partial bold(B)) / (partial t) $
  です。時間で積分すると、時間によらない部分（クーロンの電場で、$1 \/ r^2$で小さくなる）を除いて$bold(E) = -c hat(bold(r)) times bold(B)$です。ベクトル三重積で
  $ bold(E) = -mu_0 / (4 pi r) hat(bold(r)) times (dot.double(bold(p)) times hat(bold(r))) = mu_0 / (4 pi r) (hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))) $
  となり、第3節の双極子放射と同じ形です。
]

#step(4, [放射電力])[
  遠くの場が双極子放射と同じ形なので、第4節の結果に$dot.double(bold(p)) = q bold(a)$を入れれば
  $ (upright(d) P) / (upright(d) Omega) = (mu_0 q^2 a^2) / (16 pi^2 c) sin^2 Theta, quad P = (mu_0 q^2 a^2) / (6 pi c) $
  です。$Theta$は、観測する向き$hat(bold(r))$と加速度$bold(a)$のあいだの角です（図5.1）。
]

#definition(title: [定義　ラーモアの公式])[
  速さが光よりずっと遅い点電荷$q$が、加速度$bold(a)$で動いているとき、その電荷が放射する電力は
  $ P = (q^2 a^2) / (6 pi epsilon_0 c^3) = (mu_0 q^2 a^2) / (6 pi c) $
  です。これを#strong[ラーモアの公式]（Larmor formula）と呼びます。$a$は遅れた時刻$t - r \/ c$の値です。
]

#readeq[
  - #strong[意味]：放射の強さは、加速度の2乗で決まり、速さにはよりません。一定の速度で動く電荷（$bold(a) = bold(0)$）は放射しません。逆に、加速する1つの電荷は、必ず放射します（いくつもの電荷がいっしょに動くときは、たがいの放射が打ち消し合うこともあります）。
  - #strong[符号]：$q$も$a$も2乗で入るので、$P$は電荷の正負によらず0以上です。
  - #strong[確かめ]：$x = x_0 cos omega t$で振動する電荷では$a = -omega^2 x_0 cos omega t$で、$cos^2$の時間平均$1 \/ 2$から$chevron.l P chevron.r = q^2 omega^4 x_0^2 \/ (12 pi epsilon_0 c^3)$です。第4節の$mu_0 p_0^2 omega^4 \/ (12 pi c)$に$p_0 = q x_0$を入れたものと同じです（$mu_0 = 1 \/ (epsilon_0 c^2)$）。
  - #strong[単位]：$q^2 a^2 \/ (epsilon_0 c^3)$は$"C"^2 ("m/s"^2)^2 \/ (("C"^2 \/ ("N·m"^2)) ("m/s")^3) = "N·m/s" = "W"$です。
]

#zu("5.1", fig51, [加速度$bold(a)$で動く点電荷の、放射の向きの分布（$bold(a)$を含む平面の断面）。加速度の向き（点線）には出ず、加速度に垂直な向きで最も強くなる。速度$bold(v)$の向きにはよらない（$v << c$のとき）。])

#part[古典的な原子の寿命]

#example("read-8",split:true,title: [水素原子は、古典物理ではつぶれる])[
  陽子（静止しているとします）のまわりを、電子（電荷$-e$、質量$m$）が半径$r$の円軌道で回るとします。

  #strong[軌道のエネルギーと加速度]　クーロン力が向心力なので$m v^2 \/ r = e^2 \/ (4 pi epsilon_0 r^2)$です。運動エネルギーは$m v^2 \/ 2 = e^2 \/ (8 pi epsilon_0 r)$、ポテンシャルエネルギーは$-e^2 \/ (4 pi epsilon_0 r)$なので、力学的エネルギーと加速度は
  $ E = -e^2 / (8 pi epsilon_0 r), quad a = v^2 / r = e^2 / (4 pi epsilon_0 m r^2) $
  です。

  #block(breakable:false)[
  #strong[放射電力]　高校物理のボーア模型の半径$a_0 = 5.3 times 10^(-11)$~mを$r$に入れると、ラーモアの公式から
  $ a approx 9.0 times 10^22 space "m/s"^2, quad v = sqrt(a r) approx 2.2 times 10^6 "m/s", quad P = (e^2 a^2) / (6 pi epsilon_0 c^3) approx 4.6 times 10^(-8) "W" $
  です。この半径では$v \/ c < 0.01$なので、ラーモアの公式を使えます。$abs(E) approx 2.2 times 10^(-18)$~Jをこの電力で割ると、$abs(E) \/ P approx 5 times 10^(-11)$~sです。
  ]

  #strong[半径の変わり方]　1周の時間$2 pi r \/ v approx 1.5 times 10^(-16)$~sのあいだに失うエネルギーは$abs(E)$の$3 times 10^(-6)$倍ほどなので、軌道はいつもほぼ円で、半径$r$がゆっくり小さくなると考えます。$upright(d) E \/ upright(d) t = -P$で、$upright(d) E \/ upright(d) t = (e^2 \/ (8 pi epsilon_0 r^2)) upright(d) r \/ upright(d) t$なので
  $ (upright(d) r) / (upright(d) t) = -(8 pi epsilon_0 r^2) / e^2 times e^2 / (6 pi epsilon_0 c^3) (e^2 / (4 pi epsilon_0 m r^2))^2 = -4 / 3 (r_e^2 c) / r^2, quad r_e = e^2 / (4 pi epsilon_0 m c^2) $
  です。長さ$r_e approx 2.82 times 10^(-15)$~mを#strong[古典電子半径]（classical electron radius）と呼びます。

  電子の電荷と質量、光の速さと$epsilon_0$だけで作れる長さで、第6節・第8節でも使います。

  #strong[つぶれるまでの時間]　$r^2 dif r = -(4 \/ 3) r_e^2 c dif t$を、$r = a_0$（$t = 0$）から$r = 0$（$t = t_0$）まで積分すると、$-a_0^3 \/ 3 = -(4 \/ 3) r_e^2 c t_0$なので
  $ t_0 = a_0^3 / (4 r_e^2 c) = (5.3 times 10^(-11))^3 / (4 times (2.82 times 10^(-15))^2 times 3.0 times 10^8) "s" approx 1.6 times 10^(-11) "s" $
  です。半径は$r = a_0 (1 - t \/ t_0)^(1 \/ 3)$で小さくなります（図5.2）。

  この近似を半径0まで延長すると、水素原子は約$10^(-11)$~sでつぶれます。半径が小さくなると速さが増し、最後まで同じ近似は使えません。実際の水素原子が安定な理由は、量子力学で説明できます。
]

#zu("5.2", fig52, [古典的な水素原子での、電子の軌道の半径の変わり方$r \/ a_0 = (1 - t \/ t_0)^(1 \/ 3)$。初めはゆっくり、最後は急に0になる。])

#stuck[
  #qa(
    [電荷が1つしかないのに、双極子の式を使ってよいのですか。],
    [はい。速さが光の速さより十分小さければ使えます。遠くの場を、$1 \/ r$で小さくなる部分と、もっと速く小さくなる部分に分けて考えます。全電荷$q$が作るクーロンの電場は時間によらず$1 \/ r^2$で小さくなるので、無限に遠い球面を通る電力を求めるとき、この項は残りません。$1 \/ r$の部分は、ステップ1〜3のとおり、原点のまわりの双極子モーメント$bold(p) = q bold(r)_q$の2階微分だけで決まります。],
  )
  #qa(
    [原点の選び方で$bold(p) = q bold(r)_q$が変わるのに、結果は変わらないのですか。],
    [放射は変わりません。原点をずらすと$bold(p)$には一定のベクトルが足されるだけで、$dot.double(bold(p)) = q bold(a)$は変わりません。放射は$dot.double(bold(p))$だけで決まるので、結果は原点によりません。],
  )
]

#misread[
  「速く動く電荷ほど、強く放射する」は誤りです（$v << c$の範囲で）。ラーモアの公式に入るのは加速度で、速さではありません。

  どれほど速くても、一定の速度で動く電荷は放射しません。ゆっくり動いていても、急に向きを変えたり止まったりする電荷は強く放射します。
]

#summary[ゆっくり動く点電荷の放射場は、$bold(p) = q bold(r)_q$の双極子放射と同じです。\ 放射電力は$P = q^2 a^2 \/ (6 pi epsilon_0 c^3)$（ラーモアの公式）で、加速度の向きには出ません。]

#exercise("E5-0", [同じ速さに達する2つの加速],kind:[例題])[
真空中で電荷$q$の粒子を静止状態から$+x$向きに、速さ$v << c$まで加速します。一定の加速度で時間$T$をかける場合と、時間$3T$をかける場合で、放射するエネルギーはどちらが何倍大きいですか。

両方の値を$K=q^2 \/ (6 pi epsilon_0 c^3)$を使って求めてください。$c$は光の速さ、$epsilon_0$は真空の誘電率です。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  電荷$q>0$が光の速さより十分小さい速さで、$x y$平面で原点を中心とする等速円運動をしています。ある時刻に電荷は点$(R, 0, 0)$にあり、加速度は$-x$の向きです（遅れた時刻の値とします）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この時刻の放射が出ない向きを答えなさい。],
    [(2)　$+z$軸上の遠くの点で、電場の向きを求めなさい。],
    [(3)　電荷が1周するあいだに、(2)の電場の向きはどう変わりますか。$z$軸の向きに届く光の偏光（第23巻第3節）を答えなさい。],
    [(4)　古典的な水素原子の電子の軌道半径を$r=a_0 (1-t \/ t_0)^(1 \/ 3)$とします。半径が$a_0$の半分になるまでの時間は、つぶれるまでの時間$t_0$の何倍ですか。],
  )
]

#exercise("s5.2", [5.2])[
  大きさ$B$の一様な磁場の中で、電子（電荷$-e$、質量$m$）が、光よりずっと遅い速さでサイクロトロン運動（第19巻第2節：角振動数$omega_"c" = e B \/ m$の円運動）をしています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動エネルギー$K$が$upright(d) K \/ upright(d) t = -K \/ tau_"c"$にしたがうことを示し、$tau_"c" = 3 pi epsilon_0 m^3 c^3 \/ (e^4 B^2)$を導きなさい。],
    [(2)　$B = 1.0$~Tのとき、$tau_"c"$を求めなさい。],
    [(3)　陽子では$tau_"c"$は何倍になりますか（陽子の質量は電子の1836倍）。],
  )
]

#exercise("s5.3", [5.3])[
  電子が$x = x_0 cos omega t$で振動しています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1周期のあいだに放射するエネルギーを求めなさい。],
    [(2)　(1)を振動のエネルギー$m omega^2 x_0^2 \/ 2$で割ると$(8 pi^2 \/ 3)(r_e \/ lambda)$になることを示しなさい。$lambda = 2 pi c \/ omega$は放射の波長です。],
    [(3)　$lambda = 500$~nmのとき、(2)の値を求めなさい。],
  )
]

#deepdive[
  電荷の速さが光に近いときには、ラーモアの公式は使えません。相対論で直した式（リエナールの公式。このシリーズでは導きません）では、同じ加速度でも放射ははるかに強く、進む向きに集まります（第9節の深追い注意）。

  円形の加速器の電子が出す強い光（シンクロトロン放射）がこの例です。一定の速度で動く電荷が放射しないことは、電荷と一緒に動く慣性系では電荷が止まっていて、クーロンの電場しかないことと合っています（第31巻第6節「動く点電荷の場」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ゆっくり動く点電荷の遠くの場を、加速度で書ける], [ステップ1〜3、手が止まりやすいところ、確認問題5.1]),
  ([ラーモアの公式を導き、放射の向きが加速度で決まることを説明できる], [ステップ4、定義、式を読む、図5.1、よくある誤解、確認問題5.2・5.3]),
  ([古典的な水素原子がつぶれるまでの時間を見積もれる], [#study-ref("read-8")[解説例「水素原子は、古典物理ではつぶれる」]、図5.2、確認問題5.1(4)]),
)

#nextsec([第6節　散乱])[
  電磁波が電子に当たると、電子はゆすられて加速し、四方へ放射します。これが散乱です。空が青いわけも、ここから出てきます。
]
]
