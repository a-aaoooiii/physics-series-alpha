#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：xの向きに速さV（β = 0.6）で動く点電荷のまわりの、ある時刻の等ポテンシャル線（電荷とともに動く楕円）。
// φ ∝ γ/√(γ²(x − Vt)² + y²)。同じ値の、止まった電荷の円（灰色の破線、半径rr/γ）とx軸の上で接し、横へ γ 倍広がる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let g = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.6, 0), (2.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.1), (0, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x - V t$])
  content((0, 2.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for rr in (0.7, 1.3, 1.9) {
    circle((0, 0), radius: rr / g * s, stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    // 等ポテンシャル線 γ²X² + y² = rr²（X = x − Vt）：Xの向きの半径rr/γ、yの向きの半径rrの楕円
    let rho = rr / g
    curve(q => (rho * calc.cos(q) * s, g * rho * calc.sin(q) * s), 0, 2 * calc.pi, n: 120, stroke: 1.2pt + c.blue)
  }
  circle((0, 0), radius: 0.08, fill: c.orange, stroke: none)
  arr((-2.9, 2.3), (-2.2, 2.3), color: c.orange, w: 1.2pt)
  content((-2.15, 2.3), anchor: "west", lab(size: 8pt, fill: c.orange)[電荷の速度$V$])
})

#opener(no: 2, title: [4元ポテンシャル], subtitle: [スカラーポテンシャルとベクトルポテンシャルも、\ 1つの4元ベクトル])

#goals(time: [80〜100分],
  [2つのポテンシャルを#strong[4元ポテンシャル] $A^mu = (phi \/ c, bold(A))$にまとめ、ローレンツゲージの条件を$partial_mu A^mu = 0$と書ける],
  [#strong[ダランベール演算子] $square = partial_mu partial^mu$がどの慣性系でも同じ形であることを示し、ポテンシャルの方程式を$square A^mu = -mu_0 J^mu$とまとめられる],
  [4元ポテンシャルのローレンツ変換で、一定の速度で動く点電荷のポテンシャルを求められる],
)

#prereq[第1節（4元電流、4元勾配）、第21巻第6・7節（ポテンシャル、ゲージ変換、ローレンツゲージ）、第30巻第1節（4元ベクトル、添字の上げ下げ）]

#part[なぜこれが必要？]

第21巻では、電場と磁場を、スカラーポテンシャル$phi$とベクトルポテンシャル$bold(A)$で表しました。

ローレンツゲージを選ぶと、$phi$と$bold(A)$はどちらも、電荷と電流を源とする同じ形の波動方程式に従いました。

第1節で作った4元電流を方程式の右辺に置くには、左辺のポテンシャルをどんな順序で並べ、どこに光速$c$を入れればよいでしょうか。

並べ方が決まれば、静止した電荷のポテンシャルをローレンツ変換して、動く電荷のポテンシャルを求められます。

#recall(src: [第1節、第21巻第6・7節、第30巻第1節])[
  - 4元電流と4元勾配（第1節）：$J^mu = (c rho, bold(J))$、$partial_mu = ((1 \/ c) partial \/ partial t, nabla)$で、$partial_mu$は下つき添字の量として変わります。連続の式は$partial_mu J^mu = 0$です。
  - ポテンシャル（第21巻第6節）：$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$です。
  - ゲージ変換とローレンツゲージ（第21巻第7節）：関数$chi$で$bold(A) -> bold(A) + nabla chi$、$phi -> phi - partial chi \/ partial t$と変えても、電場と磁場は変わりません。ローレンツゲージ$op("div") bold(A) + (1 \/ c^2) partial phi \/ partial t = 0$を選ぶと
    $ nabla^2 phi - 1 / c^2 (partial^2 phi) / (partial t^2) = -rho / epsilon_0, quad nabla^2 bold(A) - 1 / c^2 (partial^2 bold(A)) / (partial t^2) = -mu_0 bold(J) $
    です（$mu_0 epsilon_0 = 1 \/ c^2$）。
  - 上つき・下つき添字（第30巻第1節）：$A^mu$と$B_mu$を組んだ$A^mu B_mu$は、どの慣性系でも同じ値です。
]

#part[ダランベール演算子]

#step(1, [不変な2階の微分])[
  4元勾配$partial_mu$の添字を上げた$partial^mu = eta^(mu nu) partial_nu = (-(1 \/ c) partial \/ partial t, nabla)$と、$partial_mu$を組むと
  $ partial_mu partial^mu = -1 / c^2 (partial^2) / (partial t^2) + (partial^2) / (partial x^2) + (partial^2) / (partial y^2) + (partial^2) / (partial z^2) = class("normal", nabla)^2 - 1 / c^2 (partial^2) / (partial t^2) $
  です。上と下の添字について和を取ると、2つの変換が打ち消し合います。第29巻第3節で見た波動方程式の形が変わらない理由もここにあります。
]

#definition(title: [定義　ダランベール演算子])[
  $ square = partial_mu partial^mu = class("normal", nabla)^2 - 1 / c^2 (partial^2) / (partial t^2) $
  を、#strong[ダランベール演算子]（d'Alembert operator）と呼びます。どの慣性系でも同じ形です。
]

#part[4元ポテンシャル]

#step(2, [ポテンシャルを並べる])[
  $A^mu = (phi \/ c, A_x, A_y, A_z)$と並べます。4元勾配と組むと
  $ partial_mu A^mu = 1 / c (partial (phi \/ c)) / (partial t) + op("div") bold(A) = op("div") bold(A) + 1 / c^2 (partial phi) / (partial t) $
  なので、ローレンツゲージの条件は$partial_mu A^mu = 0$と書けます。思い出そうの2つの方程式の1つ目$square phi = -rho \/ epsilon_0$を$c$で割り、$rho \/ epsilon_0 = mu_0 c (c rho)$を使って$square (phi \/ c) = -mu_0 (c rho)$と書き直すと
  $ square A^mu = -mu_0 J^mu $
  の1つの式にまとまります。$J^mu$は4元ベクトルで、$square$はどの慣性系でも同じ形なので、この方程式はどの慣性系でも同じ形です。

  源$J^mu$から遅れて伝わる解（第28巻第1節の遅延ポテンシャル）を選ぶと、$A^mu$は4元ベクトルになります。
]

#definition(title: [定義　4元ポテンシャル])[
  スカラーポテンシャル$phi$とベクトルポテンシャル$bold(A)$を並べた
  $ A^mu = (phi / c, thin A_x, thin A_y, thin A_z) $
  を、#strong[4元ポテンシャル]（four-potential）と呼びます。ローレンツゲージ$partial_mu A^mu = 0$では、$square A^mu = -mu_0 J^mu$を満たします。
]

#readeq[
  - #strong[ゲージ変換]：$A^mu -> A^mu + partial^mu chi$と書けます（成分は確認問題2.1）。
  - #strong[確かめ]：時間によらない場では$square$が$nabla^2$になり、$square A^mu = -mu_0 J^mu$は$nabla^2 phi = -rho \/ epsilon_0$と$nabla^2 bold(A) = -mu_0 bold(J)$に戻ります。
  - #strong[単位]：$phi \/ c$の単位はV·s/mで、$bold(A)$の単位T·mと同じです。$c$で割るのは、4つの成分の単位をそろえるためです。
]

#part[動く点電荷のポテンシャル]

#step(3, [止まった電荷から変換する])[
  点電荷$q$が、Sの$x$軸の上を速さ$V$で動き、時刻$t = 0$に原点を通るとします。電荷と一緒に動くS′では、電荷は原点に止まっているので
  $ A'^mu = (q / (4 pi epsilon_0 c r'), 0, 0, 0), quad r' = sqrt(x'^2 + y'^2 + z'^2) $
  です。逆向きのローレンツ変換（$beta$を$-beta$にする）でSに戻すと
  $ A^0 = gamma A'^0, quad A^1 = gamma beta A'^0, quad A^2 = A^3 = 0 $
  です。$x' = gamma (x - V t)$、$y' = y$、$z' = z$で$r'$をSの座標に直すと
  $ phi = (gamma q) / (4 pi epsilon_0 sqrt(gamma^2 (x - V t)^2 + y^2 + z^2)), quad bold(A) = bold(V) / c^2 phi $
  です（$bold(V) = (V, 0, 0)$）。
]

#example("read-3",split:false,title: [動く電荷のまわりのポテンシャル])[
  $q = 1.0 times 10^(-9)$~Cの電荷が、$beta = 0.60$（$gamma = 1.25$）で動いています。電荷が原点を通る瞬間の、運動の向きに1.0~m前の点と、運動に垂直に1.0~m離れた点のポテンシャルを求めます。

  $q \/ (4 pi epsilon_0) = 9.0$~V·mです。
  $ phi(1.0 "m", 0, 0) = (1.25 times 9.0) / (1.25 times 1.0) "V" = 9.0 "V", quad phi(0, 1.0 "m", 0) = (1.25 times 9.0) / 1.0 "V" approx 11 "V" $
  です。電荷の現在位置から同じ距離で比べると、進行方向の電位は静止時と同じで、真横では$gamma$倍です。等電位面は進行方向に縮んだ回転楕円体になります。
]

#zu("2.1", fig21, [$x$の向きに$beta = 0.6$で動く点電荷（橙）のまわりの、ある時刻の等ポテンシャル線（青）。同じ値の、止まった電荷の円（灰色の破線）と比べると、運動の向きでは同じ位置を通り、横へ$gamma$~倍広がる。運動の向きに$gamma$倍つぶれた楕円で、電荷と一緒に動いていく。])

#stuck[
  #qa(
    [ステップ3で、なぜ「逆向き」のローレンツ変換を使うのですか。],
    [S′はSに対して$+x$の向きに動いています。S′の量からSの量を求めるには、S′から見てSは$-x$の向きに動いているので、$beta$を$-beta$にした変換を使います。],
  )
  #qa(
    [第28巻第9節のリエナール-ヴィーヒェルトのポテンシャルとは、どうつながりますか。],
    [同じものです。一定の速度で動く電荷では、遅れた時刻での位置と速度を使う第28巻の式を、いまの時刻の位置で書き直すと、ステップ3の式になります（第6節で確かめます）。],
  )
]

#misread[
  「動く電荷のポテンシャルは、電荷が遅れて見える分だけ、後ろにずれた円の形になる」は誤りです。

  一定の速度の電荷のポテンシャルは、いまの位置を中心とした、運動の向きにつぶれた楕円の形です。

  遅れた位置のずれを、第28巻第9節のポテンシャルにかかる係数がちょうど打ち消して、いまの位置が中心になります。
]

#summary[ポテンシャルは4元ポテンシャル$A^mu = (phi \/ c, bold(A))$にまとまります。\ ローレンツゲージでは$square A^mu = -mu_0 J^mu$で、どの慣性系でも同じ形です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  ゲージ変換を4元ポテンシャルで書きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$A'^mu = A^mu + partial^mu chi$の時間成分と空間成分を書き、第21巻のゲージ変換と同じであることを確かめなさい。],
    [(2)　$A^mu$がローレンツゲージの条件を満たすとき、$A'^mu$も満たすための、$chi$の条件を求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  真空の中で、$A^mu = (0, 0, A_0 cos(k z - omega t), 0)$とします（$A_0$、$k$、$omega$は正の定数）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ローレンツゲージの条件と、$square A^mu = 0$を満たすための$omega$と$k$の関係を求めなさい。],
    [(2)　電場と磁場を求め、波の進む向きと、電場が振動する向きを答えなさい。],
  )
]

#exercise("s2.3", [2.3])[
  原点を通って$+x$向きに等速で進む点電荷（$q \/ (4 pi epsilon_0) = 9.0$~V·m、$beta = 0.60$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電荷が原点を通る瞬間の、点$(0, 1.0 "m", 0)$でのベクトルポテンシャルを求めなさい（$c = 3.0 times 10^8$~m/s）。],
    [(2)　ステップ3の$phi$が、$beta -> 0$で静止した点電荷のクーロンポテンシャルに戻ることを確かめなさい。],
  )
]

#deepdive[
  ステップ2の終わりでは、$A^mu$が4元ベクトルとして変わるように、遅れて伝わる解を選びました。遅延ポテンシャルは、源の4元電流を、光円錐の上で足し合わせたもので、この足し合わせ方は、どの慣性系でも同じです（第29巻第5節「時空図」の光円錐）。

  そのため、どの慣性系で計算しても、同じ4元ベクトルの成分になります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([4元ポテンシャルを作り、ローレンツゲージを$partial_mu A^mu = 0$と書ける], [ステップ2、定義（4元ポテンシャル）、式を読む、確認問題2.1、第21巻第7節]),
  ([ダランベール演算子を定義し、$square A^mu = -mu_0 J^mu$とまとめられる], [ステップ1・2、定義（ダランベール演算子）、確認問題2.2、第21巻第6節]),
  ([動く点電荷のポテンシャルを、ローレンツ変換で求められる], [ステップ3、#study-ref("read-3")[解説例「動く電荷のまわりのポテンシャル」]、図2.1、手が止まりやすいところ、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　電磁場テンソル])[
  4元ポテンシャルを微分すると、電場と磁場が、4行4列の1つの反対称なテンソルの成分としてまとまります。
]
]
