#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.2：L_zの固有関数e^{imφ} の実部cos mφ を、φ = 0〜2π で描いたもの。m = 1（青）、m = 2（橙）は
// 1周でもとの値にもどる。m = 1/2（灰色の破線）は2π で −1になり、もとの値1にもどらない。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.75
  let sy = 1.0
  let tp = 2 * calc.pi
  line((0, 0), (tp * sx + 0.4, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.3), (0, 1.4), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((tp * sx + 0.45, 0), anchor: "west", lab(size: 8pt)[$phi$])
  for (t, l, dx, an) in ((calc.pi, [$pi$], -0.05, "north-east"), (tp, [$2 pi$], 0.05, "north-west")) {
    line((t * sx, 0), (t * sx, -0.08), stroke: 0.6pt + c.sub)
    content((t * sx + dx, -0.1), anchor: an, lab(size: 8pt)[#l])
  }
  for v in (1, -1) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.6pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
  }
  line((tp * sx, -1.25), (tp * sx, 1.25), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  fplot(p => calc.cos(p), 0, tp, sx: sx, sy: sy, n: 100, stroke: 1.0pt + c.blue)
  fplot(p => calc.cos(2 * p), 0, tp, sx: sx, sy: sy, n: 140, stroke: 1.0pt + c.orange)
  fplot(p => calc.cos(p / 2), 0, tp, sx: sx, sy: sy, n: 100, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  content((calc.pi * sx, -1.12), anchor: "north", lab(size: 8pt, fill: c.blue)[$m = 1$])
  content((1.5 * calc.pi * sx, -1.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$m = 2$])
  content((tp * sx + 0.1, -1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m = 1 slash 2$（1~周で$-1$）])
})

// 図2.1：角運動量の交換関係の覚え方。L_x → L_y → L_z → L_xの順に回る向きで、
// [前, 後] = iℏ × 残り。逆向きにとると符号が変わる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.1
  let pos = ((0, r), (r * calc.cos(-30deg), r * calc.sin(-30deg)), (r * calc.cos(210deg), r * calc.sin(210deg)))
  let names = ([$hat(L)_x$], [$hat(L)_y$], [$hat(L)_z$])
  for i in range(3) {
    let a = pos.at(i)
    let b = pos.at(calc.rem(i + 1, 3))
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    let s = 0.4 / d
    line((a.at(0) + dx * s, a.at(1) + dy * s), (b.at(0) - dx * s, b.at(1) - dy * s), stroke: 0.8pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.5))
  }
  for i in range(3) {
    circle(pos.at(i), radius: 0.34, fill: c.blue-l, stroke: 0.6pt + c.blue)
    content(pos.at(i), lab(size: 8pt)[#names.at(i)])
  }
  content((2.1, 0.45), anchor: "west", lab(size: 8pt)[$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$])
  content((2.1, 0.0), anchor: "west", lab(size: 8pt)[$[hat(L)_y, hat(L)_z] = ii ℏ hat(L)_x$])
  content((2.1, -0.45), anchor: "west", lab(size: 8pt)[$[hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y$])
  content((2.1, -0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[矢印と逆の順では符号が変わる])
})

#opener(no: 2, title: [角運動量演算子], subtitle: [$bold(r) times bold(p)$を演算子にすると、3~つの成分はたがいに交換しない])

#goals(time: [70〜90分],
  [#strong[角運動量演算子]の各成分を書き、エルミート性を確かめて観測量として扱える理由を説明できる],
  [正準交換関係から#strong[角運動量の交換関係]を導き、ポアソン括弧との対応を説明できる],
  [$hat(L)^2$がどの成分とも交換することを示し、$hat(L)_z = -ii ℏ partial slash partial phi$と、その固有値が$ℏ$の整数倍になることを説明できる],
)

#prereq[第40巻第7節（正準交換関係、同時固有状態、一般の不確定性関係）、第40巻第1節・第4節（観測量、エルミート共役）、第5巻第4節（角運動量）、第14巻第9節（角運動量のポアソン括弧）、第5巻第7節（球座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水素原子の電子が受ける力は、原子核の向きを向く中心力なので、古典力学では角運動量が保存されます（第14巻第9節）。

量子力学で原子を調べるにも、角運動量が鍵になります。この節では、角運動量$bold(r) times bold(p)$を演算子にします。

運動量の3~つの成分はたがいに交換しましたが、角運動量の3~つの成分は交換しません。そのため、3~つの成分を同時には決められず、角運動量では、大きさと1~つの成分で状態を区別します。

#recall(src: [第5巻第4節・第7節、第14巻第9節、第40巻第1節・第4節・第7節])[
  - 角運動量（第5巻第4節）：$bold(L) = bold(r) times bold(p)$で、成分は$L_x = y p_z - z p_y$、$L_y = z p_x - x p_z$、$L_z = x p_y - y p_x$です。
  - 角運動量のポアソン括弧（第14巻第9節）：${L_x, L_y} = L_z$で、$x arrow.r y arrow.r z arrow.r x$と名前を回すと${L_y, L_z} = L_x$、${L_z, L_x} = L_y$です。
  - 正準交換関係（第40巻第7節）：$[hat(x)_i, hat(p)_j] = ii ℏ delta_(i j)$、位置どうし・運動量どうしは交換します。積の規則$[hat(A), hat(B) hat(C)] = [hat(A), hat(B)] hat(C) + hat(B) [hat(A), hat(C)]$と$[hat(A) hat(B), hat(C)] = hat(A) [hat(B), hat(C)] + [hat(A), hat(C)] hat(B)$が使えます。
  - 観測量とエルミート共役（第40巻第1節・第4節）：観測量は、エルミートな演算子（$hat(A)^dagger = hat(A)$）で表します。$(hat(A) hat(B))^dagger = hat(B)^dagger hat(A)^dagger$、$(hat(A) - hat(B))^dagger = hat(A)^dagger - hat(B)^dagger$です。
  - 同時固有状態と不確定性（第40巻第7節）：交換する観測量には、共通の固有状態の完全な組があります。一般には$sigma_A sigma_B >= abs(chevron.l [hat(A), hat(B)] chevron.r) slash 2$です。
]

#part[角運動量を演算子にする]

#step(1, [成分を演算子にする])[
  古典の$L_z = x p_y - y p_x$の$x$、$p_y$などを演算子にかえると、$hat(x) hat(p)_y - hat(y) hat(p)_x$です。それぞれの項の位置と運動量は向きがちがうので交換し、かける順番を気にする必要はありません。

  エルミート共役をとると、$(hat(x) hat(p)_y)^dagger = hat(p)_y hat(x) = hat(x) hat(p)_y$なので、どの項もエルミートです。角運動量の成分は、観測量です。
]

#definition(title: [定義　角運動量演算子])[
  位置と運動量の演算子から作った
  $ hat(L)_x = hat(y) hat(p)_z - hat(z) hat(p)_y, quad hat(L)_y = hat(z) hat(p)_x - hat(x) hat(p)_z, quad hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x $
  を、まとめて#strong[角運動量演算子]（angular momentum operator）と呼び、$hat(bold(L)) = hat(bold(r)) times hat(bold(p))$と書きます。

  大きさの2~乗は$hat(L)^2 = hat(L)_x^2 + hat(L)_y^2 + hat(L)_z^2$です。
]

#readeq[
  - #strong[記号]：この巻では、太字にハットをつけた$hat(bold(L))$などは、成分が演算子のベクトルを表します。単位ベクトル（第5巻）ではありません。
  - #strong[位置表示]：$hat(p)_x = -ii ℏ partial slash partial x$などを入れると、$hat(L)_z = -ii ℏ (x partial slash partial y - y partial slash partial x)$です。
  - #strong[単位]：$ℏ$の単位J·sは角運動量の単位と同じで、角運動量は$ℏ$を単位に測ります。
  - #strong[確かめ]：$r$だけの関数$f(r)$では、連鎖律で$partial f slash partial x = f'(r) x slash r$、$partial f slash partial y = f'(r) y slash r$なので
  $ hat(L)_z f = -ii ℏ (x y - y x) (f'(r)) / r = 0 $
  です。球対称な状態の角運動量は0です。
]

#part[角運動量の交換関係]

#step(2, [$hat(L)_x$と$hat(L)_y$の交換子])[
  $hat(L)_x = hat(A) - hat(B)$、$hat(L)_y = hat(C) - hat(D)$（$hat(A) = hat(y) hat(p)_z$、$hat(B) = hat(z) hat(p)_y$、$hat(C) = hat(z) hat(p)_x$、$hat(D) = hat(x) hat(p)_z$）と分けると
  $ [hat(L)_x, hat(L)_y] = [hat(A), hat(C)] - [hat(A), hat(D)] - [hat(B), hat(C)] + [hat(B), hat(D)] $
  です。交換しないのは、$hat(z)$と$hat(p)_z$が出会う組だけです。$[hat(A), hat(D)]$と$[hat(B), hat(C)]$には$hat(z)$と$hat(p)_z$の組がないので0です。残りは、交換する部分を外に出して
  $ [hat(A), hat(C)] = hat(y) hat(p)_x [hat(p)_z, hat(z)] = -ii ℏ hat(y) hat(p)_x, quad [hat(B), hat(D)] = hat(x) hat(p)_y [hat(z), hat(p)_z] = ii ℏ hat(x) hat(p)_y $
  です。合わせると、$[hat(L)_x, hat(L)_y] = ii ℏ (hat(x) hat(p)_y - hat(y) hat(p)_x) = ii ℏ hat(L)_z$です。
]

#definition(title: [定義　角運動量の交換関係])[
  角運動量演算子の成分のあいだの関係
  $ [hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z, quad [hat(L)_y, hat(L)_z] = ii ℏ hat(L)_x, quad [hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y $
  を、#strong[角運動量の交換関係]（angular momentum commutation relations）と呼びます。
]

#readeq[
  - #strong[覚え方]：$x arrow.r y arrow.r z arrow.r x$の順に並べた2~つの交換子が、残りの成分の$ii ℏ$~倍です。逆の順では符号が変わります（図2.1）。2~つめ以降は、ステップ2の計算で名前を順に回したものです。
  - #strong[古典との対応]：交換子を$ii ℏ$で割ったものが、ポアソン括弧にあたります。$[hat(x), hat(p)] slash (ii ℏ) = 1$と${x, p} = 1$のように、$[hat(L)_x, hat(L)_y] slash (ii ℏ) = hat(L)_z$は${L_x, L_y} = L_z$に対応します。
  - #strong[意味]：右辺が0でないので、角運動量の2~つの成分は、ふつうは同時に決まりません（ステップ3）。
]

#zu("2.1", fig21, [角運動量の交換関係の覚え方。$hat(L)_x arrow.r hat(L)_y arrow.r hat(L)_z arrow.r hat(L)_x$の向きに並べた2~つの交換子が、残りの成分の$ii ℏ$~倍。])

#step(3, [2~つの成分は同時に決まらない])[
  一般の不確定性関係を$hat(L)_x$と$hat(L)_y$に使うと
  $ sigma_(L_x) sigma_(L_y) >= 1 / 2 abs(chevron.l [hat(L)_x, hat(L)_y] chevron.r) = ℏ / 2 abs(chevron.l L_z chevron.r) $
  です。$chevron.l L_z chevron.r != 0$なら、$L_x$と$L_y$の両方の広がりを0にはできません。2~つの成分の値がどちらも決まった状態は、ふつうはありません（例外は、3~つの成分がすべて0の状態です。確認問題2.3）。
]

#step(4, [$hat(L)^2$はどの成分とも交換する])[
  積の規則で
  $ [hat(L)_x^2, hat(L)_z] = hat(L)_x [hat(L)_x, hat(L)_z] + [hat(L)_x, hat(L)_z] hat(L)_x $
  です。$y$についても同じ形です。交換関係$[hat(L)_x, hat(L)_z] = -ii ℏ hat(L)_y$と$[hat(L)_y, hat(L)_z] = ii ℏ hat(L)_x$を使うと
  $ [hat(L)_x^2, hat(L)_z] = -ii ℏ (hat(L)_x hat(L)_y + hat(L)_y hat(L)_x), quad [hat(L)_y^2, hat(L)_z] = ii ℏ (hat(L)_y hat(L)_x + hat(L)_x hat(L)_y) $
  で、足すと0です。$[hat(L)_z^2, hat(L)_z] = 0$なので、$[hat(L)^2, hat(L)_z] = 0$です。名前を回すと、$hat(L)_x$、$hat(L)_y$とも交換します。
]

#theorem(title: [角運動量の大きさと成分])[
  $hat(L)^2$は、角運動量のどの成分とも交換します。とくに、$hat(L)^2$と$hat(L)_z$には同時固有状態の完全な組があり、角運動量については、状態を「大きさ」と「$z$成分」の2~つの値で区別できます。
]

#part[$z$成分を球座標で書く]

#step(5, [$hat(L)_z$は方位角の微分])[
  球座標$x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$で、$r$と$theta$を止めて$phi$で微分すると、連鎖律から
  $ partial / (partial phi) = (partial x) / (partial phi) partial / (partial x) + (partial y) / (partial phi) partial / (partial y) + (partial z) / (partial phi) partial / (partial z) = -y partial / (partial x) + x partial / (partial y) $
  です（$partial z slash partial phi = 0$）。右辺は、$hat(L)_z$の位置表示のかっこの中と同じなので
  $ hat(L)_z = -ii ℏ partial / (partial phi) $
  です。$hat(L)_z$は、$z$軸のまわりの角度で微分する演算子です。
]

#step(6, [$z$成分の固有値は$ℏ$の整数倍])[
  $hat(L)_z Phi = lambda Phi$を$phi$の関数$Phi$で解くと、$-ii ℏ Phi' = lambda Phi$から$Phi = ee^(ii lambda phi slash ℏ)$です。$phi$と$phi + 2 pi$は同じ点なので、波動関数は1~周してもとの値にもどる必要があります。

  $ee^(2 pi ii lambda slash ℏ) = 1$から、$lambda = m ℏ$（$m$は整数）です。$L_z$を測ると、$0$、$plus.minus ℏ$、$plus.minus 2 ℏ$、…のどれかが出ます（図2.2）。
]

#example("read-2",split:false,title: [$(x + ii y) f(r)$の角運動量])[
  $r$だけの関数$f(r)$をかけた$psi = (x + ii y) f(r)$を考えます。$x + ii y = r sin theta ee^(ii phi)$なので、$psi = r sin theta f(r) ee^(ii phi)$で、$phi$によるのは$ee^(ii phi)$だけです。
  $ hat(L)_z psi = -ii ℏ partial / (partial phi) (r sin theta f(r) ee^(ii phi)) = ℏ psi $
  で、$L_z$の値が$ℏ$に決まった状態です。一方、$x f(r) = r sin theta f(r) (ee^(ii phi) + ee^(-ii phi)) slash 2$は、$m = 1$と$m = -1$の固有関数を同じ重みで重ね合わせたものです。

  $L_z$を測ると、$ℏ$と$-ℏ$がそれぞれ確率$1 slash 2$で出て、$chevron.l L_z chevron.r = 0$、$chevron.l L_z^2 chevron.r = ℏ^2$です。
]

#zu("2.2", fig22, [$hat(L)_z$の固有関数$ee^(ii m phi)$の実部$cos m phi$。$m = 1 slash 2$だけが、1~周でもとにもどらない。])

#stuck[
  #qa(
    [運動量の成分はたがいに交換するのに、角運動量の成分はなぜ交換しないのですか。],
    [$hat(L)_x$には$hat(z)$と$hat(p)_y$、$hat(L)_y$には$hat(p)_z$と$hat(x)$が入っていて、$hat(z)$と$hat(p)_z$が出会うからです（ステップ2）。回転で言えば、$x$軸のまわりと$y$軸のまわりに回す順番を入れかえると、結果がちがうことに対応しています（第10節）。],
  )
]

#misread[
  「$[hat(L)^2, hat(L)_z] = 0$なので、$hat(L)^2$の固有状態はどれも$hat(L)_z$の固有状態だ」は誤りです。交換することから言えるのは、両方の固有状態になっている組を選べることだけです。

  $hat(L)^2$の固有値が同じで$hat(L)_z$の固有値がちがう2~つの状態を重ね合わせると、$hat(L)^2$の固有状態のままですが、$hat(L)_z$の固有状態ではなくなります。
]

#summary[角運動量の成分は$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$などを満たし、同時には決まりません。\ $hat(L)^2$と$hat(L)_z$は交換し、$hat(L)_z = -ii ℏ partial slash partial phi$の固有値は$ℏ$の整数倍です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  角運動量と、位置・運動量の交換子を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(L)_y, hat(L)_z] = ii ℏ hat(L)_x$を、位置と運動量の正準交換関係から直接示しなさい。],
    [(2)　$[hat(L)_z, hat(x)] = ii ℏ hat(y)$、$[hat(L)_z, hat(y)] = -ii ℏ hat(x)$、$[hat(L)_z, hat(z)] = 0$を示し、ポアソン括弧${L_z, x}$、${L_z, y}$、${L_z, z}$とくらべなさい。],
    [(3)　(2)を使って$[hat(L)_z, hat(x)^2 + hat(y)^2 + hat(z)^2] = 0$を示し、$hat(L)_z$が$r$だけの関数と交換する理由を説明しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  $x y$平面の輪の上を動く粒子で、波動関数が方位角$phi$だけの関数$Phi(phi) = C cos^2 phi$だとします（$C > 0$は$integral_0^(2 pi) |Phi|^2 dif phi = 1$となるように選ぶ）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Phi$を$ee^(ii m phi)$の重ね合わせで書きなさい。],
    [(2)　$L_z$を測ったとき、出る値とその確率を求めなさい。],
    [(3)　$chevron.l L_z chevron.r$と$chevron.l L_z^2 chevron.r$を求め、$chevron.l L_z^2 chevron.r$を$-ℏ^2 integral Phi^* Phi'' dif phi$でも計算して一致を確かめなさい。],
    [(4)　1~周してもとの値にもどる関数$f$、$g$で、$integral_0^(2 pi) f^* (hat(L)_z g) dif phi = integral_0^(2 pi) (hat(L)_z f)^* g dif phi$を部分積分で示し、$hat(L)_z$がエルミートになることを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  同時固有状態と不確定性を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(L)^2, hat(L)_x] = 0$を、角運動量の交換関係から示しなさい。],
    [(2)　$hat(L)_z$の固有値が$m ℏ$の状態で、$chevron.l L_x chevron.r = chevron.l L_y chevron.r = 0$を示しなさい（$hat(L)_x = [hat(L)_y, hat(L)_z] slash (ii ℏ)$を使う）。],
    [(3)　ある状態が$hat(L)_x$と$hat(L)_y$の同時固有状態なら、その状態に$hat(L)_z$をかけると0になり、$hat(L)_x$、$hat(L)_y$の固有値も0になることを示しなさい。],
  )
]

#deepdive[
  交換関係の証明のどこで、角運動量を$bold(r) times bold(p)$と書いたでしょうか。

  第3節では、位置と運動量の式を使わず、交換関係とエルミート性から固有値を求めます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([角運動量演算子の成分を書き、エルミートになることを示せる], [ステップ1、定義（角運動量演算子）、式を読む、確認問題2.2]),
  ([角運動量の交換関係を導き、ポアソン括弧との対応を説明できる], [ステップ2・3、定義（角運動量の交換関係）、図2.1、手が止まりやすいところ、確認問題2.1・2.3]),
  ([$hat(L)^2$と成分の交換、$hat(L)_z = -ii ℏ partial slash partial phi$とその固有値を説明できる], [ステップ4〜6、定理、図2.2、#study-ref("read-2")[解説例「$(x + ii y) f(r)$の角運動量」]、よくある誤解、確認問題2.2・2.3]),
)

#nextsec([第3節　角運動量の固有値])[
  交換関係だけを使って、$hat(L)^2$と$hat(L)_z$の固有値をすべて求めます。第40巻の生成消滅演算子と同じ、はしごの方法を使います。
]
]
