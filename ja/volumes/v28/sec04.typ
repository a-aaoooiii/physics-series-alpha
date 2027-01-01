#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：単位立体角あたりの放射電力dP/dΩ ∝ sin²θ（青）と、帯の立体角の重みsinθ をかけたdP/dθ ∝ sin³θ（橙の破線）。
// 60° < θ < 120° の帯に入る割合11/16は、sin³θ の曲線の下の面積の割合（塗りつぶし）。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 2.2
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (), yt: (0.5, 1), xl: [$theta$], yl: [])
  let a0 = calc.pi / 3
  let a1 = 2 * calc.pi / 3
  let pts = ((a0 * sx, 0),) + range(0, 41).map(i => {
    let t = a0 + (a1 - a0) * i / 40
    (t * sx, calc.pow(calc.sin(t), 3) * sy)
  }) + ((a1 * sx, 0),)
  line(..pts, close: true, fill: c.orange-l, stroke: none)
  fplot(tv => calc.pow(calc.sin(tv), 2), 0, calc.pi, sx: sx, sy: sy, n: 100, stroke: 1.2pt + c.blue)
  fplot(tv => calc.pow(calc.sin(tv), 3), 0, calc.pi, sx: sx, sy: sy, n: 100, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((0.62 * sx, 0.62 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$sin^2 theta$])
  content((calc.pi / 2 * sx, 0.4 * sy), anchor: "center", lab(size: 8pt, fill: c.orange)[$sin^3 theta$])
  content((-0.06, -0.06), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  for (v, lb) in ((calc.pi / 3, [$60 degree$]), (calc.pi / 2, [$90 degree$]), (2 * calc.pi / 3, [$120 degree$]), (calc.pi, [$180 degree$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: 0.5pt + c.sub)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
})

#opener(no: 4, title: [放射電力], subtitle: [双極子モーメントの振れ幅が一定なら、放射電力は振動数の4乗に比例する])

#goals(time: [80〜100分],
  [双極子放射の場からポインティングベクトルを求め、向きごとの放射の強さが$sin^2 theta$に比例することを示せる],
  [球面全体で積分して#strong[放射電力] $P = mu_0 dot.double(p)^2 \/ (6 pi c)$を導き、時間平均$mu_0 p_0^2 omega^4 \/ (12 pi c)$を使える],
  [放射電力が距離によらないことと、振動数の4乗に比例することの意味を説明し、アンテナの数値を見積もれる],
)

#prereq[第3節（双極子放射の場）、第21巻第4節（ポインティングベクトル）、第3巻第10節（複素表示の時間平均）、第7巻第10節（立体角）、第23巻第4節（強度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

放送局の送信機は、アンテナに電力を送りこみ、その電力が電磁波として空間に出ていきます。どれだけの電力が、どの向きに出ていくのかは、アンテナの設計にも、原子が光を出す速さにも、空の色にも関わります。

この節では、第3節の放射場から、双極子が出す電力を計算します。

#recall(src: [第3節、第21巻第4節、第3巻第10節、第7巻第10節、第23巻第4節])[
  - 双極子放射（第3節）：遠くの領域の場は、$dot.double(p)$を遅れた時刻$t - r \/ c$の値として、次の式です。
    $ bold(E) = (mu_0 dot.double(p) sin theta) / (4 pi r) hat(bold(theta)), quad bold(B) = (mu_0 dot.double(p) sin theta) / (4 pi r c) hat(bold(phi)) $
  - ポインティングベクトル（第21巻第4節）：$bold(S) = bold(E) times bold(B) \/ mu_0$は、単位時間に単位面積を通るエネルギーの流れです。
  - 複素表示の時間平均（第3巻第10節）：$x = op("Re")[A dot ee^(-ii omega t)]$、$y = op("Re")[B dot ee^(-ii omega t)]$なら、$chevron.l x y chevron.r = (1 \/ 2) op("Re")[A overline(B)]$です。とくに$chevron.l cos^2 omega t chevron.r = 1 \/ 2$です。
  - 立体角（第7巻第10節）：半径$r$の球面の面積要素は$r^2 dif Omega$、$dif Omega = sin theta dif theta dif phi$で、全体は$4 pi$です。
  - 強度（第23巻第4節）：$I = chevron.l abs(bold(S)) chevron.r$で、振幅$E_0$の直線偏光では$c epsilon_0 E_0^2 \/ 2$です。
]

#part[エネルギーの流れ]

#step(1, [ポインティングベクトル])[
  $hat(bold(theta)) times hat(bold(phi)) = hat(bold(r))$なので
  $ bold(S) = 1 / mu_0 bold(E) times bold(B) = 1 / mu_0 (mu_0 dot.double(p) sin theta) / (4 pi r) (mu_0 dot.double(p) sin theta) / (4 pi r c) hat(bold(r)) = (mu_0 dot.double(p)^2 sin^2 theta) / (16 pi^2 c r^2) hat(bold(r)) $
  です。エネルギーは、外へ（$hat(bold(r))$の向きに）流れます。
]

#step(2, [向きごとの強さ])[
  半径$r$の球面の、立体角$dif Omega$の部分の面積は$r^2 dif Omega$なので、そこを通る仕事率は$abs(bold(S)) r^2 dif Omega$です。単位立体角あたりにすると
  $ (dif P) / (dif Omega) = abs(bold(S)) r^2 = (mu_0 dot.double(p)^2) / (16 pi^2 c) sin^2 theta $
  で、$r$によりません。向きの分布は$sin^2 theta$で、軸の向きには0、軸に垂直な向きでいちばん大きくなります（図4.1）。
]

#block(breakable:false)[
#step(3, [球面全体で足す])[
  $phi$の積分は$2 pi$です。$theta$の積分は、$u = cos theta$とおくと
  $ integral sin^2 theta dif Omega = 2 pi integral_0^pi sin^3 theta dif theta = 2 pi integral_(-1)^1 (1 - u^2) dif u = 2 pi times 4 / 3 = (8 pi) / 3 $
  です。したがって
  $ P = (mu_0 dot.double(p)^2) / (16 pi^2 c) times (8 pi) / 3 = (mu_0 dot.double(p)^2) / (6 pi c) $
  です。$dot.double(p)$は遅れた時刻$t - r \/ c$の値なので、時刻$t$に半径$r$の球面を通る電力は、時刻$t - r \/ c$に双極子が出した電力です。
]
]

#definition(title: [定義　放射電力])[
  源を囲む大きな球面を、単位時間に外へ通りぬけるエネルギーを、#strong[放射電力]（radiated power）と呼びます。振動双極子では
  $ P = (mu_0 dot.double(p)^2) / (6 pi c) $
  です。$p = p_0 cos omega t$なら、$dot.double(p)^2 = omega^4 p_0^2 cos^2 omega t_"r"$の時間平均は$omega^4 p_0^2 \/ 2$なので、時間平均は$chevron.l P chevron.r = mu_0 p_0^2 omega^4 \/ (12 pi c)$です。
]

#readeq[
  - #strong[意味]：放射電力は、双極子モーメントの2階微分の2乗に比例します。振れ幅が同じなら、振動数が2倍になると電力は$2^4 = 16$倍です。
  - #strong[符号]：$bold(S)$は$dot.double(p)$の符号によらず外向きで、$P$は負になりません。
  - #strong[確かめ]：$P$は半径$r$によりません。強さ（単位面積あたり）は$1 \/ r^2$で減っても、面積が$r^2$で増えるので、エネルギーは途中で失われずに運ばれます。
  - #strong[単位]：$mu_0 dot.double(p)^2 \/ c$は#box[(H/m)(C·m/s²)²/(m/s)] = H·C²/s³ = H·A²/s = Wです（H·A/s~=~V、V·A = W）。
]

#zu("4.1", fig41, [向きの分布$sin^2 theta$（青、$theta$は軸からの角）と、帯の立体角の重み$sin theta$をかけた$sin^3 theta$（橙の破線）。帯の電力は橙の曲線の下の面積に比例し、色の部分（$60 degree < theta < 120 degree$）が全体の$11 \/ 16$（確認問題4.1）。])

#example("read-7",split:false,title: [短いアンテナが出す電力])[
  第2節の確認問題2.3のアンテナ（長さ0.50~m、電流の振れ幅2.0~A、10~MHz）では、$p_0 = I_0 d \/ omega$です。これを入れると
  $ chevron.l P chevron.r = (mu_0 p_0^2 omega^4) / (12 pi c) = (mu_0 I_0^2 d^2 omega^2) / (12 pi c) = (4 pi times 10^(-7) times 2.0^2 times 0.50^2 times (2 pi times 10^7)^2) / (12 pi times 3.0 times 10^8) "W" approx 0.44 "W" $
  です。電流の振れ幅を決めると、電力は$omega^2$（振動数の2乗）に比例します。同じ電流なら、短いアンテナほど、低い振動数ほど、放射は弱くなります。
]

#stuck[
  #qa(
    [時間平均で、なぜ$1 \/ 2$が出るのですか。],
    [$cos^2 omega t = (1 + cos 2 omega t) \/ 2$で、$cos 2 omega t$の1周期の平均は0だからです。第3巻第10節の式で$A = B = 1$としたものと同じです。],
  )
  #qa(
    [「振動数の4乗に比例」と「2乗に比例」は、どちらが正しいのですか。],
    [どちらも正しく、何を一定に保つかで変わります。双極子モーメントの振れ幅$p_0$が一定なら放射電力は$omega^4$に比例します。長さ$d$と電流の振れ幅$I_0 = omega p_0 \/ d$が一定なら、$p_0$が$omega$に反比例するので、電力は$omega^2$に比例します。],
  )
]

#misread[
  「放射電力は、源から離れるほど小さくなる」は誤りです。小さくなるのは単位面積あたりの強さ$abs(bold(S))$で、$1 \/ r^2$に比例します。

  源を囲む球面全体を通る電力$P$は、半径によりません。遠くの受信機が受けとる電力が小さいのは、エネルギーが広い面に分かれるからで、失われるからではありません。
]

#summary[双極子放射では$upright(d) P \/ upright(d) Omega = mu_0 dot.double(p)^2 sin^2 theta \/ (16 pi^2 c)$、全体で$P = mu_0 dot.double(p)^2 \/ (6 pi c)$です。\ 時間平均は$mu_0 p_0^2 omega^4 \/ (12 pi c)$で、距離によらず、振動数の4乗に比例します。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  双極子放射の電力のうち、軸に垂直な面から$plus.minus 30 degree$の帯（$60 degree < theta < 120 degree$）に出る割合を求めなさい。
]

#exercise("s4.2", [4.2])[
  双極子とみなせるアンテナが、時間平均で1.0~kWの電力を放射しています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$upright(d) chevron.l P chevron.r \/ upright(d) Omega = (3 chevron.l P chevron.r \/ (8 pi)) sin^2 theta$を示しなさい。],
    [(2)　軸に垂直な向きに10~km離れた点の強度$chevron.l abs(bold(S)) chevron.r$と、電場の振れ幅を求めなさい（第23巻の$I = c epsilon_0 E_0^2 \/ 2$を使いなさい）。],
    [(3)　双極子モーメントの振れ幅を変えずに振動数を2倍にすると、放射電力と、(2)の向きに20~km離れた点の$chevron.l abs(bold(S)) chevron.r$は、いくらになりますか。],
  )
]

#exercise("s4.3", [4.3])[
  $p = op("Re")[tilde(p) dot ee^(-ii omega t)]$の双極子で、放射場の複素振幅を$tilde(bold(E))$、$tilde(bold(B))$と書きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$tilde(bold(E))$と$tilde(bold(B))$を書きなさい（$dot.double(p)$の複素振幅は$-omega^2 tilde(p)$、遅れは$ee^(ii k r)$です）。],
    [(2)　$chevron.l bold(S) chevron.r = (1 \/ (2 mu_0)) op("Re")[tilde(bold(E)) times overline(tilde(bold(B)))]$を計算し、ステップ1の式を時間平均したものと一致することを確かめなさい。],
  )
]

#deepdive[
  ステップ3の積分で、$1 \/ r^2$や$1 \/ r^3$の項を省けるのは、球面の半径を大きくすると、それらの項が運ぶ電力が0に近づくからです。近くの領域の場もすべて残してポインティングベクトルを球面で積分しても、時間平均の正味の電力は同じ$mu_0 p_0^2 omega^4 \/ (12 pi c)$になることが知られています。

  近くの場は、エネルギーを行ったり来たりさせるだけで、平均すると外へ運びません。電荷がほぼ光の速さで動くと、放射は進む向きに強く集まります。

  これは相対論の効果で、第9節の、速さによらないポテンシャルから出てきます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([放射場からポインティングベクトルと向きごとの強さ$sin^2 theta$を求められる], [ステップ1・2、図4.1、確認問題4.1・4.2]),
  ([球面で積分して放射電力とその時間平均を導ける], [ステップ3、定義、手が止まりやすいところ、確認問題4.3]),
  ([放射電力が距離によらないこと、振動数の4乗に比例することを説明し、数値を見積もれる], [式を読む、#study-ref("read-7")[解説例「短いアンテナが出す電力」]、よくある誤解、確認問題4.2]),
)

#nextsec([第5節　ラーモアの公式])[
  振動双極子の結果を、加速度で動く1つの点電荷に当てはめます。加速する電荷は、必ず放射します。
]
]
