#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：平面の上で、x と y の向きに同じ角振動数で振動する質点の軌道。
// 複素振幅の組 (A_x, A_y) が (1, 1)、(1, i)、(1, −i) のとき、x = Re(A_x e^{−iωt})、y = Re(A_y e^{−iωt})
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let panel(ox, ax, ay, txt) = {
    // ax、ay は (実部, 虚部)
    let pos(t) = {
      let c = calc.cos(t)
      let s = calc.sin(t)
      // Re[(a + i b)(cos t − i sin t)] = a cos t + b sin t
      (ox + R * (ax.at(0) * c + ax.at(1) * s), R * (ay.at(0) * c + ay.at(1) * s))
    }
    arr((ox - 1.3, 0), (ox + 1.4, 0), color: c.sub, w: 0.5pt)
    arr((ox, -1.3), (ox, 1.4), color: c.sub, w: 0.5pt)
    content((ox + 1.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    let n = 72
    line(..range(n + 1).map(k => pos(2 * calc.pi * k / n)), stroke: (paint: c.blue, thickness: 1.1pt))
    // 動く向き（t = 0 から少し進んだところ）
    let p0 = pos(0.0)
    circle(p0, radius: 0.06, fill: c.red, stroke: none)
    // 直線の往復の枠では、矢印を線から少し離し、少し長く描く（線に重なると見えにくい）
    let off = if ax == ay { (0.14, -0.14) } else { (0, 0) }
    let (t0, t1) = if ax == ay { (0.35, 0.95) } else { (0.3, 0.62) }
    let sh(p) = (p.at(0) + off.at(0), p.at(1) + off.at(1))
    arr(sh(pos(t0)), sh(pos(t1)), color: c.red, w: 1.1pt, s: 0.6)
    content((ox, -1.45), anchor: "north", lab(size: 8.5pt)[#txt])
  }
  panel(0, (1, 0), (1, 0), [$(A_x, A_y) = (1, 1)$])
  panel(3.4, (1, 0), (0, 1), [$(1, ii)$])
  panel(6.8, (1, 0), (0, -1), [$(1, -ii)$])
})

#opener(no: 9, title: [複素ベクトルとユニタリ行列], subtitle: [成分が複素数のベクトルの、大きさと直交])

#goals(time: [80〜100分],
  [成分が複素数のベクトルでは、ふつうの内積で大きさが決まらない理由を説明し、#strong[エルミート内積]を計算できる],
  [行列の#strong[エルミート共役]を求め、エルミート内積の中で行列を移しかえる式を使える],
  [#strong[ユニタリ行列]を判定し、それがベクトルの大きさを変えないことを説明できる],
)

#prereq[第7節（内積空間、正規直交基底、成分は内積で求まる）、第8節（基底変換、直交行列）、第2節（転置）、第3節（ベクトル空間）、第5節（行列式）、第2巻第6節（共役、絶対値）、第3巻第7節（振動の複素表示）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻第7節では、振動を $x(t) = op("Re") [A upright(e)^(-ii omega t)]$ と書き、振幅と位相のずれを、1つの複素数 $A$（複素振幅）にまとめました。

いくつもの量がいっしょに振動するときは、複素振幅が何個も並び、成分が複素数のベクトルになります。

2つの向きに振動する質点の軌道も、光の偏光も、量子力学の状態も、このような複素ベクトルで表されます。

ところが、成分が複素数になると、第7節の内積をそのまま使うことはできません。この節では、複素ベクトルのための内積（エルミート内積）を作り、直交行列にあたる「大きさを変えない行列」（ユニタリ行列）を調べます。

#recall(src: [第7節、第8節、第2巻第6節、第3巻第7節])[
  - 共役と絶対値（第2巻第6節）：$z = x + ii y$ の共役は $overline(z) = x - ii y$ です。絶対値の2乗は $|z|^2 = x^2 + y^2 = overline(z) z$ で、積の共役は、共役の積です。
  - 振動の複素表示（第3巻第7節）：振動を $x(t) = op("Re") [A upright(e)^(-ii omega t)]$ と書くと、複素振幅 $A$ の絶対値が振幅、偏角が位相の遅れを表します。
  - 内積空間（第7節）：内積は、入れかえ・足し算と数倍・正であることの3つの決まりを満たし、$|bold(x)| = sqrt(chevron.l bold(x)\, bold(x) chevron.r)$ が大きさです。正規直交基底では、成分は $c_i = chevron.l bold(e)_i, bold(x) chevron.r$ です。
  - 直交行列（第8節）：$Q^upright(T) Q = I$ を満たす行列で、内積と大きさを変えません。
]

#part[エルミート内積]

#step(1, [成分が複素数のベクトル])[
  $n$ 個の複素数の組 $bold(z) = (z_1, dots, z_n)$ の全体を $CC^n$ と書きます。和は成分ごとに、数倍は複素数をかけて決めます。

  第3節の8つの決まりは、数倍に使う数を複素数にしても、そのまま成り立ちます。このように、複素数で数倍するベクトル空間を、複素ベクトル空間（complex vector space）と呼びます。

  たとえば、平面の上で、$x$ の向きと $y$ の向きに、同じ角振動数 $omega$ で振動する質点を考えます。2つの向きの振動を、複素振幅の組 $(A_x, A_y)$ で
  $ x(t) = op("Re") [A_x upright(e)^(-ii omega t)], quad y(t) = op("Re") [A_y upright(e)^(-ii omega t)] $
  と書きます。$(A_x, A_y) = (1, 1)$ なら2つの振動はそろっていて、質点は直線の上を往復します。$(1, ii)$ なら、$y(t) = op("Re") [ii upright(e)^(-ii omega t)] = sin omega t$ で、$y$ の振動が $x$ より $1 \/ 4$ 周期おくれ、質点は円を反時計回りに回ります（図9.1）。複素振幅の位相のずれが、軌道の形を決めています。
]

#zu("9.1", fig91, [$x$ と $y$ の向きに同じ角振動数で振動する質点の軌道（青）。複素振幅の組が $(1, 1)$ なら直線の上の往復、$(1, ii)$ なら反時計回りの円、$(1, -ii)$ なら時計回りの円。赤の点は $t = 0$ の位置、赤の矢印は動く向き。])

#step(2, [ふつうの内積では、大きさが決まらない])[
  第7節の内積を、そのまま複素ベクトルに使うとどうなるかを調べます。$bold(z) = (1, ii)$ では
  $ z_1 z_1 + z_2 z_2 = 1 + ii^2 = 1 - 1 = 0 $
  で、零ベクトルでないのに「大きさの2乗」が0になってしまいます。$(ii, 0)$ なら $-1$ で、負になります。

  1つの複素数では、$|z|^2$ は $z z$ ではなく $overline(z) z$ でした。そこで、片方の成分の共役をとって
  $ overline(z_1) z_1 + overline(z_2) z_2 = |z_1|^2 + |z_2|^2 $
  とすれば、いつも0以上の実数になり、0になるのは零ベクトルのときだけです。$(1, ii)$ では $1 + 1 = 2$ です。
]

#definition(title: [定義　エルミート内積])[
  $CC^n$ の2つのベクトル $bold(z)$、$bold(w)$ について
  $ chevron.l bold(z), bold(w) chevron.r = overline(z_1) w_1 + overline(z_2) w_2 + dots.c + overline(z_n) w_n $
  を、#strong[エルミート内積]（Hermitian inner product）と呼びます。

  $|bold(z)| = sqrt(chevron.l bold(z)\, bold(z) chevron.r)$ を $bold(z)$ の大きさとし、$chevron.l bold(z), bold(w) chevron.r = 0$ のとき、$bold(z)$ と $bold(w)$ は直交するといいます。
]

#readeq[
  - #strong[意味]：左のベクトルの成分だけ共役をとって、成分ごとにかけて足します。成分がすべて実数なら、第7節のふつうの内積と同じです。
  - #strong[入れかえ]：入れかえると共役になります。$chevron.l bold(w), bold(z) chevron.r = overline(chevron.l bold(z)\, bold(w) chevron.r)$ です（各項 $overline(w_k) z_k$ が $overline(z_k) w_k$ の共役だからです）。
  - #strong[数倍]：右のベクトルの数倍はそのまま外に出ます（$chevron.l bold(z), c bold(w) chevron.r = c chevron.l bold(z), bold(w) chevron.r$）が、左のベクトルの数倍は、共役になって出ます（$chevron.l c bold(z), bold(w) chevron.r = overline(c) chevron.l bold(z), bold(w) chevron.r$）。
  - #strong[注意]：このシリーズでは、量子力学の習慣に合わせて、左のベクトルの共役をとります。右のベクトルの共役をとる本もあります。
]

#example("read-18",title: [円を回る2つの動き方は直交する])[
  図9.1の2つの円運動の複素振幅 $bold(z) = (1, ii)$ と $bold(w) = (1, -ii)$ のエルミート内積は
  $ chevron.l bold(z), bold(w) chevron.r = overline(1) dot 1 + overline(ii) dot (-ii) = 1 + (-ii)(-ii) = 1 + ii^2 = 0 $
  で、直交します。どちらも大きさの2乗は $1 + 1 = 2$ なので、$sqrt(2)$ で割った
  $ bold(e)_+ = 1 / sqrt(2) (1, ii), quad bold(e)_- = 1 / sqrt(2) (1, -ii) $
  は、$CC^2$ の正規直交基底です。第7節と同じように、成分は $c_i = chevron.l bold(e)_i, bold(z) chevron.r$ で求まります。$x$ の向きだけの往復 $(1, 0)$ では
  $ c_+ = chevron.l bold(e)_+, (1, 0) chevron.r = 1 / sqrt(2), quad c_- = chevron.l bold(e)_-, (1, 0) chevron.r = 1 / sqrt(2) $
  です。確かめると、$(bold(e)_+ + bold(e)_-) \/ sqrt(2) = ((1, ii) + (1, -ii)) \/ 2 = (1, 0)$ です。直線の上の往復は、反時計回りと時計回りの円運動を、同じ割合で重ね合わせたものです。
]

#part[エルミート共役]

#step(3, [行列を、内積の反対側へ移す])[
  実数の行列では、$bold(x) dot (A bold(y)) = (A^upright(T) bold(x)) dot bold(y)$ が成り立ちます（$bold(x)^upright(T) A bold(y) = (A^upright(T) bold(x))^upright(T) bold(y)$ だからです）。複素数の行列では、転置に加えて、成分の共役をとる必要があります。

  $chevron.l bold(z), A bold(w) chevron.r$ を成分で書いて、和の順番を入れかえ、行列が左にかかる形に直すと
  $ chevron.l bold(z), A bold(w) chevron.r = sum_i overline(z_i) sum_j a_(i j) w_j = sum_j (sum_i a_(i j) overline(z_i)) w_j = sum_j overline((sum_i overline(a_(i j)) z_i)) w_j $
  です。最後の式のかっこの中は、$(j, i)$ 成分が $overline(a_(i j))$ の行列を $bold(z)$ にかけたものの、$j$ 番目の成分です。
]

#definition(title: [定義　エルミート共役])[
  行列 $A$ を転置し、すべての成分の共役をとった行列を、$A$ の#strong[エルミート共役]（Hermitian conjugate）と呼び、$A^dagger$ と書きます（「$A$ ダガー」と読みます）。

  $(A^dagger)_(i j) = overline(a_(j i))$ で、どんなベクトル $bold(z)$、$bold(w)$ についても
  $ chevron.l bold(z), A bold(w) chevron.r = chevron.l A^dagger bold(z), bold(w) chevron.r $
  が成り立ちます。
]

#readeq[
  - #strong[意味]：エルミート内積の中で、右のベクトルにかかる行列を、左のベクトルへ移すと、エルミート共役になります。
  - #strong[確かめ]：成分がすべて実数なら、$A^dagger = A^upright(T)$ で、第8節までの転置と同じです。
  - #strong[ベクトルでは]：$bold(z)$ を縦に並べたもの（$n$ 行1列の行列）のエルミート共役 $bold(z)^dagger$ は、共役をとって横に並べたもので、$chevron.l bold(z), bold(w) chevron.r = bold(z)^dagger bold(w)$ と書けます。
  - #strong[積]：$(A B)^dagger = B^dagger A^dagger$ です。転置の積と同じく、順番が逆になります。
]

#part[ユニタリ行列]

#step(4, [大きさを変えない行列])[
  直交行列 $Q^upright(T) Q = I$ にあたるものを、複素ベクトルで考えます。$U^dagger U = I$ を満たす行列 $U$ は、エルミート共役の定義から
  $ chevron.l U bold(z), U bold(w) chevron.r = chevron.l U^dagger U bold(z), bold(w) chevron.r = chevron.l bold(z), bold(w) chevron.r $
  を満たし、エルミート内積と大きさを変えません。$U^dagger U$ の $(i, j)$ 成分は、$U$ の $i$ 列目と $j$ 列目のエルミート内積なので、$U^dagger U = I$ は、$U$ の列が正規直交基底であることと同じです。
]

#definition(title: [定義　ユニタリ行列])[
  $U^dagger U = I$ を満たす $n$ 行 $n$ 列の複素数の行列 $U$ を、#strong[ユニタリ行列]（unitary matrix）と呼びます。

  $U^(-1) = U^dagger$ で、$U U^dagger = I$ も成り立ちます（第6節ステップ4）。成分がすべて実数のユニタリ行列は、直交行列です。
]

#readeq[
  - #strong[意味]：ユニタリ行列は、エルミート内積とベクトルの大きさを変えない線形変換です。正規直交基底どうしの取りかえは、ユニタリ行列で表されます。
  - #strong[行列式]：転置しても行列式は変わらず（第5節）、行列式は成分の積を足し引きしたものなので、成分の共役をとると行列式も共役になります。これと積の行列式の式（第5節）から
    $ |det U|^2 = overline(det U) det U = det U^dagger det U = det(U^dagger U) = det I = 1 $
    で、$|det U| = 1$ です。直交行列の $det Q = plus.minus 1$ を広げたものです。
  - #strong[確かめ]：1行1列のユニタリ行列は、$overline(u) u = |u|^2 = 1$ を満たす複素数 $u = upright(e)^(ii theta)$ です。複素振幅に $upright(e)^(ii theta)$ をかけると、位相だけがずれて、振幅（絶対値）は変わりません。
]

#example("read-19",title: [基底を取りかえる行列は、ユニタリ行列])[
  #study-ref("read-18")[解説例「円を回る2つの動き方は直交する」]の正規直交基底 $bold(e)_+$、$bold(e)_-$ を列に並べた
  $ U = 1 / sqrt(2) mat(1, 1; ii, -ii) $
  がユニタリ行列であることを確かめます。エルミート共役は、転置して共役をとった
  $ U^dagger = 1 / sqrt(2) mat(1, -ii; 1, ii) $
  で、積は
  $ U^dagger U = 1 / 2 mat(1 + (-ii) ii, 1 + (-ii)(-ii); 1 + ii dot ii, 1 + ii (-ii)) = 1 / 2 mat(2, 0; 0, 2) = I $
  です。第8節と同じように、新しい成分は $bold(z)' = U^dagger bold(z)$ で、$bold(z) = (1, 0)$ なら $bold(z)' = (1, 1) \/ sqrt(2)$ と、#study-ref("read-18")[解説例「円を回る2つの動き方は直交する」]の答えに一致します。
]

#misread[
  「エルミート内積も、入れかえても同じ値になる」は誤りです。入れかえると、共役になります。たとえば $bold(z) = (1, 0)$、$bold(w) = (ii, 0)$ では、$chevron.l bold(z), bold(w) chevron.r = 1 dot ii = ii$ ですが、$chevron.l bold(w), bold(z) chevron.r = overline(ii) dot 1 = -ii$ です。

  値が実数になる $chevron.l bold(z), bold(z) chevron.r$ や、0かどうか（直交するかどうか）は、入れかえても変わりません。
]

#stuck[
  #qa(
    [正規直交基底での成分を取り出すとき、$chevron.l bold(e)_i, bold(z) chevron.r$ と $chevron.l bold(z), bold(e)_i chevron.r$ のどちらを使いますか。],
    [$chevron.l bold(e)_i, bold(z) chevron.r$ です。$bold(z) = sum_j c_j bold(e)_j$ を右に入れると、右の数倍はそのまま外に出るので、$sum_j c_j chevron.l bold(e)_i, bold(e)_j chevron.r = c_i$ になります。$chevron.l bold(z), bold(e)_i chevron.r$ では、係数が共役になって出てくるので、$overline(c_i)$ になってしまいます。],
  )
]

#summary[複素ベクトルの内積は左の成分の共役をとり、大きさの2乗は $sum |z_k|^2$ です。ユニタリ行列（$U^dagger U = I$）は、ベクトルの大きさを変えません。]

#exercise("E9-0", [複素数のどちらを共役にするか],kind:[例題])[
$bold(u)=(1,ii)$、$bold(v)=(ii,2)$ とします。左側を複素共役にする約束で、$chevron.l bold(u),bold(v) chevron.r$ と $chevron.l bold(v),bold(u) chevron.r$ を求め、2つの関係を説明しましょう。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  $bold(z) = (1 + ii, 2)$、$bold(w) = (ii, 1 - ii)$ について、$chevron.l bold(z), bold(w) chevron.r$、$chevron.l bold(w), bold(z) chevron.r$、$|bold(z)|^2$、$|bold(w)|^2$ を求めなさい。また、$chevron.l bold(w), bold(z) chevron.r = overline(chevron.l bold(z)\, bold(w) chevron.r)$ を確かめなさい。
]

#exercise("s9.2", [9.2])[
  次の行列 $A$ のエルミート共役 $A^dagger$ を求めなさい。また、$bold(z) = (1, ii)$、$bold(w) = (1, 1)$ について、$chevron.l bold(z), A bold(w) chevron.r = chevron.l A^dagger bold(z), bold(w) chevron.r$ を確かめなさい。
  $ A = mat(1, ii; 2 - ii, 3 ii) $
]

#exercise("s9.3", [9.3])[
  光を半分ずつ2つの道に分ける鏡（ハーフミラー）では、2つの道を進む光の複素振幅の組 $(a, b)$ が、次の行列 $U$ をかけたものに変わります。光の強さは、複素振幅の絶対値の2乗に比例します。
  $ U = 1 / sqrt(2) mat(1, ii; ii, 1) $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$U$ がユニタリ行列であることを確かめなさい。],
    [(2)　1つ目の道だけから光が入る $(a, b) = (1, 0)$ のとき、出てくる2つの道の強さの比を求め、強さの和が変わらないことを確かめなさい。],
    [(3)　2つの道の光を同じハーフミラーにもう1回通すと、$(1, 0)$ はどうなりますか。],
  )
]

#exercise("s9.4", [9.4])[
  ステップ1の質点で、複素振幅の組が $(A_x, A_y) = (1, -ii)$（単位は m）のとき、$x(t)$ と $y(t)$ を求め、質点が半径 1 m の円を時計回りに回ることを示しなさい。

  また、この組を $bold(z)$ として、$chevron.l bold(z), bold(z) chevron.r$ と $A_x A_x + A_y A_y$ を計算し、大きさの2乗に使えるのはどちらかを、理由をつけて答えなさい。
]

#deepdive[
  光の偏光は、電場の $x$ 成分と $y$ 成分の複素振幅の組で表され、#study-ref("read-18")[解説例「円を回る2つの動き方は直交する」]の $bold(e)_+$、$bold(e)_-$ は円偏光にあたります（第23巻第3節「偏光」）。

  量子力学では、状態を複素ベクトルで表し、エルミート内積の絶対値の2乗が確率を与え、時間の進みはユニタリ行列で表されます（第40巻第8節「時間発展の描像」）。

  確認問題9.3 のハーフミラーのようなユニタリ行列は、第62巻第2節「量子ゲート」で、量子ビットを操作する「ゲート」として使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ふつうの内積で大きさが決まらない理由を説明し、エルミート内積を計算できる], [ステップ1・2、図9.1、エルミート内積の定義、式を読む、#study-ref("read-18")[解説例「円を回る2つの動き方は直交する」]、よくある誤解、手が止まりやすいところ、確認問題9.1・9.4]),
  ([行列のエルミート共役を求め、エルミート内積の中で行列を移しかえる式を使える], [ステップ3、エルミート共役の定義、式を読む、確認問題9.2]),
  ([ユニタリ行列を判定し、それがベクトルの大きさを変えないことを説明できる], [ステップ4、ユニタリ行列の定義、式を読む、#study-ref("read-19")[解説例「基底を取りかえる行列は、ユニタリ行列」]、確認問題9.3]),
)

#nextsec([第10節　関数のベクトル空間])[
  この節では、成分が複素数のベクトルに内積を入れました。最後の節では、関数そのものをベクトルと見て、積分で内積を作ります。

  $sin$ や $cos$ の関数がたがいに直交することを確かめます。第10巻のフーリエ解析では、この直交性を使って波を成分に分けます。
]
]
