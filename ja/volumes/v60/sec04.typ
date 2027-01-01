#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：E = E ŷ、B = B ẑ（紙面の手前向き）の中で、静止から動き出すイオン（赤）と電子（青）の道すじ。
// イオン：x = v(t − sin t)、y = v(1 − cos t)（ω_i = 1 とした）。電子：角振動数を 4 倍にして描いた（実際は 1836 倍）。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  // イオン
  line(..range(0, 241).map(k => { let t = k * 3.0 * 2 * calc.pi / 240; ((t - calc.sin(t)) * s, (1 - calc.cos(t)) * s) }), stroke: (paint: c.red, thickness: 1pt))
  // 電子（ω_e = 4 ω_i）
  line(..range(0, 481).map(k => { let t = k * 3.0 * 2 * calc.pi / 480; let w = 4; ((t - calc.sin(w * t) / w) * s, -(1 - calc.cos(w * t)) / w * s) }), stroke: (paint: c.blue, thickness: 0.9pt))
  // 軸と場
  line((-0.3, 0), (3.0 * 2 * calc.pi * s + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-0.6, -0.5), (-0.6, 0.6), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((-0.68, 0.6), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(E)$])
  circle((-0.6, -0.85), radius: 0.12, stroke: (paint: c.green, thickness: 0.8pt))
  circle((-0.6, -0.85), radius: 0.025, fill: c.green, stroke: none)
  content((-0.78, -0.85), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(B)$（手前向き）])
  // ドリフトの向き
  line((3.3, 1.25), (4.6, 1.25), stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((4.65, 1.25), anchor: "west", lab(size: 8pt)[$bold(v)_"E" = bold(E) times bold(B) slash B^2$])
  content((1.0 * 2 * calc.pi * s, 0.95), anchor: "south", lab(size: 8pt, fill: c.red)[イオン])
  content((2.15 * 2 * calc.pi * s, -0.32), anchor: "north", lab(size: 8pt, fill: c.blue)[電子])
})

// 図4.2：磁気ミラー。両端のコイルの近くで磁力線が集まり（B が大きい）、中央で広がる（B が小さい）。
// 磁力線 y = k / √(1 + 3 (x/L)²)（B(x) = B0 (1 + 3 (x/L)²)、ミラー比 4）。粒子は磁力線に巻きつきながら往復する。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 3.0
  for k in (0.45, 0.9, 1.35) {
    for sg in (1, -1) {
      line(..range(0, 61).map(j => { let x = -L + 2 * L * j / 60; (x, sg * k / calc.sqrt(1 + 3 * calc.pow(x / L, 2))) }), stroke: (paint: c.sub, thickness: 0.6pt))
    }
  }
  for xc in (-L, L) {
    rect((xc - 0.15, 0.95), (xc + 0.15, 1.25), fill: c.orange, stroke: none)
    rect((xc - 0.15, -1.25), (xc + 0.15, -0.95), fill: c.orange, stroke: none)
  }
  content((L, 1.32), anchor: "south", lab(size: 8pt, fill: c.orange)[コイル])
  // 粒子の道すじ（模式）：半径は 1/√B に比例して両端で小さくなる
  line(..range(0, 241).map(j => { let x = -0.72 * L + 1.44 * L * j / 240; (x, 0.18 / calc.sqrt(1 + 3 * calc.pow(x / L, 2)) * calc.sin(13 * calc.pi * j / 240)) }), stroke: (paint: c.red, thickness: 0.9pt))
  content((0, -1.5), anchor: "north", lab(size: 8pt, fill: c.ink)[中央：$B = B_0$（小さい）])
  content((-L, -1.32), anchor: "north", lab(size: 8pt, fill: c.ink)[$B_"max"$])
  content((L, -1.32), anchor: "north", lab(size: 8pt, fill: c.ink)[$B_"max"$])
})

#opener(no: 4, title: [荷電粒子のドリフト], subtitle: [磁力線を回る粒子は、力に垂直な向きへ流れていく])

#goals(time: [80〜100分],
  [一様な電場と磁場の中の運動を、サイクロトロン運動とその中心の動きに分け、#strong[E×Bドリフト]の速度$bold(E) times bold(B) slash B^2$を導ける],
  [一般の力によるドリフトの速度を求め、重力などによるドリフトの向きが電荷の符号で変わり、電流が流れることを説明できる],
  [回る粒子の磁気モーメントが断熱不変量になることをファラデーの法則から示し、#strong[磁気ミラー]で粒子がはね返される条件を求められる],
)

#prereq[#box[第19巻第2節]（ローレンツ力、サイクロトロン運動）、#box[第14巻第8節]（断熱不変量）、#box[第20巻第2節]（ファラデーの電磁誘導の法則）、#box[第21巻第3節]（マクスウェル方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

プラズマには、しばしば磁場がかかっています。太陽のコロナ、地球のまわりの宇宙空間、核融合の装置は、どれも磁場がプラズマのふるまいを決めています。

一様な磁場の中の荷電粒子は、磁力線のまわりを回るサイクロトロン運動をしました。そこに電場や、磁場の強さの変化が加わると、回る中心が、磁場にも力にも垂直な向きへ、ゆっくり流れていきます（ドリフト）。

また、磁力線が集まって磁場が強くなるところでは、粒子がはね返されます。この節では、1~つの粒子のこうした運動を調べ、磁場の中にプラズマを閉じこめるしくみの基本を見ます。

#recall(src: [#box[第19巻第2節]、#box[第14巻第8節]、#box[第20巻第2節]、#box[第21巻第3節]])[
  - ローレンツ力とサイクロトロン運動（#box[第19巻第2節]）：電荷$q$の粒子は力$bold(F) = q (bold(E) + bold(v) times bold(B))$を受けます。磁場の力は速度に垂直なので仕事をしません。一様な磁場$B$の中では、磁場に垂直な速さ$v_perp$で半径$r = m v_perp slash (abs(q) B)$、角振動数$omega_"c" = abs(q) B slash m$の円運動をします。
  - 断熱不変量（#box[第14巻第8節]）：パラメータを運動の周期にくらべてゆっくり変えたとき、ほとんど変わらずに保たれる量を断熱不変量と呼びました。1~自由度の周期運動では、作用変数が断熱不変量です。
  - ファラデーの電磁誘導の法則（#box[第20巻第2節]）：閉じた道に沿った電場の線積分（起電力）は、道を通る磁束$Phi$の減る割合に等しく、#h(1.2pt)$integral.cont bold(E) dot dif bold(r) = -upright(d) Phi slash upright(d) t$です。
  - マクスウェル方程式（#box[第21巻第3節]）：$nabla dot bold(B) = 0$で、閉じた面を通る磁束はいつも0です。
]

#part[電場と磁場の中のドリフト]

#step(1, [回る向きと半径])[
  磁場を$z$の向きにとります（$bold(B) = B bold(e)_z$）。$q > 0$の粒子の運動方程式$m dif bold(v) slash upright(d) t = q bold(v) times bold(B)$の$x$・$y$#sym.wj;成分は、$dot(v)_x = omega_"c" v_y$、$dot(v)_y = -omega_"c" v_x$です。

  $bold(v) = (v, 0)$では加速度が$-y$の向きなので、正の粒子は、磁場が手前を向くように見て時計回りに回ります。

  負の粒子は反時計回りです。どちらの場合も、回る粒子がつくる電流の輪は、外の磁場を弱める向きの磁場をつくります。

  大きさの目安として、1~Tの磁場の中で1~keVの運動エネルギーをもつ粒子の半径は、陽子で約4.6~mm、電子で約0.11~mmです。
]

#step(2, [電場を加える])[
  磁場に垂直な一様な電場$bold(E)$を加えます。運動方程式は$m dif bold(v) slash upright(d) t = q (bold(E) + bold(v) times bold(B))$です。速度を、一定の速度$bold(v)_"E"$と残り$bold(u)$に分けて$bold(v) = bold(v)_"E" + bold(u)$とおき、$bold(v)_"E"$を
  $ bold(E) + bold(v)_"E" times bold(B) = bold(0) $
  となるように選びます。そうすると、残りは$m dif bold(u) slash upright(d) t = q bold(u) times bold(B)$に従い、ふつうのサイクロトロン運動をします。$bold(v)_"E" = bold(E) times bold(B) slash B^2$とおくと、ベクトルの公式$(bold(a) times bold(b)) times bold(c) = bold(b) (bold(a) dot bold(c)) - bold(a) (bold(b) dot bold(c))$と$bold(E) dot bold(B) = 0$から
  $ bold(v)_"E" times bold(B) = ((bold(E) times bold(B)) times bold(B)) / B^2 = (bold(B) (bold(E) dot bold(B)) - bold(E) B^2) / B^2 = -bold(E) $
  で、条件を満たします。粒子は回りながら、その回る中心が、速度$bold(v)_"E"$で一定の向きに動いていきます（図4.1）。
]

#zu("4.1", fig41, [電場（上向き）と磁場（紙面の手前向き）の中で、静止から動き出すイオンと電子。どちらも右へ流れる。わかりやすくするため、電子の回る角振動数はイオンの4~倍に描いた（実際は約1800~倍で、半径はずっと小さい）。])

#definition(title: [定義　E×Bドリフト])[
  一様で時間によらず、たがいに垂直な電場$bold(E)$と磁場$bold(B)$の中で、荷電粒子の回る中心が、両方に垂直な向きに速度
  $ bold(v)_"E" = (bold(E) times bold(B)) / B^2 $
  で動くことを、#strong[E×Bドリフト]（E cross B drift）と呼びます。速度は、粒子の電荷にも質量にもよりません。
]

#readeq[
  - #strong[意味]：電場の力の向きに動くあいだは粒子が速くなって大きく回り、逆向きに動くあいだは遅くなって小さく回ります。その差で、回る中心が横へずれていきます。
  - #strong[符号]：電子は力の向きも回る向きも逆なので、2~つの逆が打ち消し合い、イオンと同じ向きに流れます（図4.1）。だからE×Bドリフトでは電流が流れず、プラズマ全体が流れます。
  - #strong[単位]：$E slash B$は$("V/m") slash "T" med = ("N/C") slash ("N" slash ("C" dot "m/s")) = "m/s"$です。
  - #strong[確かめ]：$bold(v)_"E"$で動く座標系から見ると、粒子にはたらく電場は$bold(E) + bold(v)_"E" times bold(B) = bold(0)$で消え、磁場だけの中の円運動に戻ります。
]

#example("read-4",split:false,title: [E×Bドリフトの大きさ])[
  $E = 1.0$~#box[kV/m]、$B = 0.10$~Tのとき、$v_"E" = E slash B = 1.0 times 10^3 slash 0.10$~#box[m/s] $= 1.0 times 10^4$~#box[m/s]です。静止から動き出した粒子は、$bold(u)$の大きさがはじめ$v_"E"$なので、半径$m v_"E" slash (abs(q) B)$で回ります。

  陽子では$1.673 times 10^(-27) times 1.0 times 10^4 slash (1.602 times 10^(-19) times 0.10)$~m $approx 1.0$~mm、電子では約$5.7 times 10^(-7)$~mです。
]

#step(3, [一般の力によるドリフト])[
  ステップ2の$q bold(E)$を、一様で一定な力$bold(F)$にかえても、同じ計算ができます。$bold(E)$を$bold(F) slash q$に置きかえて
  $ bold(v)_"F" = (bold(F) times bold(B)) / (q B^2) $
  です。$bold(F) = q bold(E)$ならE×Bドリフトに戻りますが、重力$bold(F) = m bold(g)$のように電荷によらない力では、ドリフトの速度が$q$の符号で逆向きになり、質量にも比例します。イオンと電子が逆向きに流れるので、電流が流れます。
]

#stuck[
  - Q：力$bold(F)$を加えたのに、粒子は力の向きではなく、力に垂直な向きへ流れるのですか。
  - A：はい。回る中心は、力の向きには平均として進みません。力の向きに進むと、磁場の力が速度を曲げて、横向きの動きに変えてしまうからです。ステップ2のように、力と$bold(v)_"F" times bold(B)$の磁場の力がつり合う速度$bold(v)_"F"$で、中心が動くと考えると、力に垂直な向きになることがわかります。ただし、磁場に平行な力の成分は、ふつうの運動方程式どおりに、磁場の向きの速さを変えます。
]

#part[磁気モーメントと磁気ミラー]

#step(4, [回る粒子の磁気モーメント])[
  回る粒子は、小さな電流の輪です。電流は$abs(q)$を周期$2 pi slash omega_"c"$でわった$I = abs(q) omega_"c" slash (2 pi)$、輪の面積は$pi r^2$なので、磁気モーメントの大きさ（電流と面積の積）は
  $ mu = I pi r^2 = (abs(q) omega_"c") / (2 pi) pi ((m v_perp) / (abs(q) B))^2 = (m v_perp^2) / (2 B) = W_perp / B $
  です（$omega_"c" = abs(q) B slash m$を入れました）。ここで$W_perp = m v_perp^2 slash 2$は、磁場に垂直な運動のエネルギーです。ステップ1のとおり、向きは磁場と逆です。
]

#step(5, [磁気モーメントは断熱不変量])[
  磁場の強さ$B$を、1~回まわる時間にくらべてゆっくり大きくします。いま粒子が回っている半径$r$の円を通る磁束$pi r^2 B$が、$B$とともにふえるので、ファラデーの法則から、円に沿って起電力$pi r^2 dif B slash upright(d) t$が生まれます。

  電流の輪は外の磁場を弱める向きに回っているので、ふえる磁束を打ち消す向きの起電力は、粒子を回る向きに押して速くします。

  1~回まわるごとに粒子が受けとる仕事は$abs(q) pi r^2 dif B slash upright(d) t$で、1~回の時間$2 pi m slash (abs(q) B)$でわると
  $ (dif W_perp) / (dif t) = (abs(q) pi r^2 (dif B slash upright(d) t)) / (2 pi m slash (abs(q) B)) = (q^2 B r^2) / (2 m) (dif B) / (dif t) = W_perp / B (dif B) / (dif t) $
  です（$r^2 = 2 m W_perp slash (q^2 B^2)$を入れました）。よって
  $ (dif) / (dif t) (W_perp / B) = 1 / B (dif W_perp) / (dif t) - W_perp / B^2 (dif B) / (dif t) = 0 $
  で、$mu = W_perp slash B$は変わりません。磁場がゆっくり変わるとき、磁気モーメントは、#box[第14巻]の意味での断熱不変量です（回る運動の作用変数は$2 pi m mu slash abs(q)$です。ここでは導きません）。
]

#step(6, [磁場の強いところへ進む粒子])[
  磁場が$z$の向きに強くなっていく場所を、粒子が磁力線に沿って進むとします。回る中心を通る磁力線を軸にとり、軸から外へ向かう磁場の成分を$B_r$とします。

  半径$r$で粒子が回る円を底面とし、高さ$Delta z$の円柱を考えます。$nabla dot bold(B) = 0$なので、側面から出る磁束$B_r times 2 pi r Delta z$と上下の磁束の差$(dif B slash upright(d) z) Delta z times pi r^2$の和は0です。したがって
  $ B_r = -r / 2 (dif B) / (dif z) $
  です。磁力線が集まるところでは、磁場は軸に向かう成分をもちます。回る粒子の速度（円に沿う向き、大きさ$v_perp$）とこの$B_r$のつくるローレンツ力の$z$#sym.wj;成分を、1~回まわる平均で求めると
  $ F_z = -(abs(q) v_perp r) / 2 (dif B) / (dif z) = -mu (dif B) / (dif z) $
  です（#h(1.2pt)$abs(q) B r = m v_perp$を使いました）。粒子は、磁場の強いほうから押しもどされます。磁場の力は仕事をしないので、全体の運動エネルギーは一定で、磁場に平行な運動のエネルギーを$W_parallel$とすると
  $ W_parallel + mu B = W = "一定" $
  です。粒子から見ると、磁場は時間とともにゆっくり強くなるので、ステップ5と同じく$mu$は変わりません。

  $B$が大きくなるほど$W_parallel$は小さくなり、$mu B = W$になるところで、粒子ははね返されます。
]

#definition(title: [定義　磁気ミラー])[
  磁力線に沿って磁場が強くなるところで、回る粒子が、磁気モーメントの保存とエネルギーの保存によってはね返されることを、#strong[磁気ミラー]（magnetic mirror）と呼びます。

  両端の磁場を強くした配置（図4.2）では、粒子は（ステップ7の条件を満たせば）2~つのミラーのあいだを往復して閉じこめられます。
]

#zu("4.2", fig42, [磁気ミラー。両端のコイルの近くで磁力線が集まり、磁場が強い。粒子は磁力線に巻きつきながら進み、磁場の強いところではね返されて往復する。半径は$1 slash sqrt(B)$に比例して、両端で小さくなる。])

#step(7, [逃げる粒子の向き（ロスコーン）])[
  磁場がいちばん弱い中央（$B = B_0$）で、速さ$v$の粒子の速度が磁場となす角$theta$を、ピッチ角（pitch angle）と呼びます。

  $v_perp = v sin theta$なので、$mu = m v^2 sin^2 theta slash (2 B_0)$、$W = m v^2 slash 2$です。粒子がはね返されるには、両端の磁場$B_"max"$までに$mu B = W$となる点がなければならないので
  $ (m v^2 sin^2 theta) / (2 B_0) B_"max" >= (m v^2) / 2, quad "つまり" quad sin^2 theta >= B_0 / B_"max" $
  です。$sin^2 theta < B_0 slash B_"max"$の、磁場の向きに近い速度をもつ粒子は、はね返されずに逃げます。この向きの円錐を、ロスコーン（loss cone）と呼びます。

  $B_"max" slash B_0$をミラー比（mirror ratio）と呼び、ミラー比が4なら$sin theta < 1 slash 2$、つまり$theta < 30 degree$の粒子が逃げます。

  速度の向きが一様にちらばっている粒子では、両向きの2~つの円錐（ふちの角$theta = 30 degree$）の立体角$2 times 2 pi (1 - cos theta)$を全体の$4 pi$でわった、$1 - cos theta$の割合（約13%）が逃げます。
]

#misread[
  「磁気ミラーでは、磁場が粒子を押しかえす仕事をするので、粒子のエネルギーが減ってはね返る」というのは誤りです。

  磁場の力は速度に垂直で、仕事をしません。粒子の速さはいつも同じで、磁場の向きの運動のエネルギーが、回る運動のエネルギーに移っていくだけです。

  はね返る点では、すべてのエネルギーが回る運動になっています。
]

#summary[回る中心は$bold(E) times bold(B) slash B^2$、一般の力では$bold(F) times bold(B) slash (q B^2)$で流れます。\ 磁気モーメント$W_perp slash B$は断熱不変量で、強い磁場で粒子ははね返されます。]

#exercise("E4-0", [粒子が引き返す磁場],kind:[例題])[
磁場が0.20~Tの地点で、陽子の運動エネルギーは磁場に垂直な成分が30~eV、平行な成分が90~eVです。

電場も衝突もなく、磁場は時間によらず、進むにつれて緩やかに強まります。磁場が0.60~Tの地点を通れますか。どの強さで引き返しますか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  互いに垂直な一様な電場$E = 1.0$~#box[kV/m]と磁場$B = 0.10$~Tの中で、陽子と電子の運動を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　静止から動き出した陽子の道すじ（図4.1）で、磁場に垂直な面の中の座標の時間変化$x = v_"E" (t - sin(omega_"c" t) slash omega_"c")$、$y = (v_"E" slash omega_"c") (1 - cos omega_"c" t)$が、運動方程式を満たすことを確かめなさい（$bold(E) = E bold(e)_y$、$bold(B) = B bold(e)_z$）。],
    [(2)　陽子と電子の、1~回まわるあいだに進む距離$2 pi v_"E" slash omega_"c"$を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  地球の赤道の上空で、磁場を北向きに$B = 3.0 times 10^(-5)$~Tとし、重力によるドリフトを調べます（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　陽子と電子のドリフトの速さを求めなさい。],
    [(2)　陽子と電子が流れる向き（東か西か）を答え、電流がどちら向きに流れるか説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  中央の磁場が$B_0 = 0.50$~T、両端が$B_"max" = 2.5$~Tの磁気ミラーを考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　中央でピッチ角$45 degree$の粒子は、磁場がいくらのところではね返されますか。],
    [(2)　時間によらない磁気ミラーの中を進む粒子について、$m thin dif v_parallel slash upright(d) t = -mu thin dif B slash upright(d) z$に$v_parallel$をかけ、エネルギーの保存を使って、$W_perp slash B$が変わらないことを示しなさい。],
    [(3)　速度の向きが一様にちらばっている粒子のうち、逃げる粒子の割合を求めなさい。],
  )
]

#deepdive[
  磁場の強さが、磁場に垂直な向きに変わるところでは、回る半径が場所によって変わるので、回る中心がやはり横へ流れます（勾配ドリフト）。

  力$-mu nabla B$をステップ3の$bold(F)$に入れると、速度は$mu bold(B) times nabla B slash (q B^2)$です。磁力線が曲がっているところでも、同じようなドリフトが起こります。

  地球のまわりでは、磁気ミラーで南北に往復しながら閉じこめられた粒子（放射線帯）が、これらのドリフトで東西にまわり、地球をとりまく電流になります。このシリーズでは、これ以上は扱いません。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([サイクロトロン運動とその中心の動きに分けて、E×Bドリフトの速度を導ける], [ステップ1・2、定義（E×Bドリフト）、図4.1、式を読む、#study-ref("read-4")[解説例「E×Bドリフトの大きさ」]、確認問題4.1]),
  ([一般の力によるドリフトの速度を求め、電荷の符号で向きが変わって電流が流れることを説明できる], [ステップ3、手が止まりやすいところ、確認問題4.2]),
  ([磁気モーメントが断熱不変量になることを示し、磁気ミラーではね返される条件とロスコーンを求められる], [ステップ4〜7、定義（磁気ミラー）、図4.2、よくある誤解、確認問題4.3]),
)

#nextsec([第5節　磁気流体力学とアルヴェン波])[
  ここまでは、1~つの粒子の運動を追いました。次の節では、プラズマ全体を、電気をよく通す1~つの流体とみなします。

  流体と磁場が一体になって動くこと（磁束の凍結）と、磁力線を弦のように伝わる波を導きます。
]
]
