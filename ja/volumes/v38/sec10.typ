#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：自由な粒子のガウス型の波束の確率密度 |ψ|² = exp(−(x − vt)²/(2σ_t²))/(√(2π)σ_t)、σ_t = σ√(1 + (t/t₀)²)、t₀ = 2mσ²/ℏ。
// σ = 1、v = ℏk₀/m = 4（σ/t₀ を単位）として、t = 0（青）、t₀（緑）、2t₀（橙）、3t₀（紫）。中心は群速度で進み、幅は √(1 + (t/t₀)²)倍になる。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.52
  let sy = 6.0
  line((-4.5 * sx, 0), (21 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((21.1 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((-4.5 * sx, 0), (-4.5 * sx, 0.47 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((-4.5 * sx, 0.48 * sy), anchor: "south", lab(size: 8pt)[$|psi|^2$])
  for (k, col) in ((0, c.blue), (1, c.green), (2, c.orange), (3, c.purple)) {
    let st = calc.sqrt(1 + k * k)
    let x0 = 4 * k
    fplot(x => calc.exp(-calc.pow(x - x0, 2) / (2 * st * st)) / (calc.sqrt(2 * calc.pi) * st), -4.3, 20.5, sx: sx, sy: sy, n: 300, stroke: 1.2pt + col)
    let tl = if k == 0 { [$t = 0$] } else if k == 1 { [$t = t_0$] } else { [$t = #k t_0$] }
    content((x0 * sx, (1 / (calc.sqrt(2 * calc.pi) * st)) * sy + 0.12), anchor: "south", lab(size: 8pt, fill: col, tl))
    line((x0 * sx, 0), (x0 * sx, -0.08), stroke: 0.5pt + c.sub)
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((4 * sx, -0.12), anchor: "north", lab(size: 8pt)[$v t_0$])
  content((8 * sx, -0.12), anchor: "north", lab(size: 8pt)[$2 v t_0$])
  content((12 * sx, -0.12), anchor: "north", lab(size: 8pt)[$3 v t_0$])
})

#opener(no: 10, title: [運動量表示と波束], subtitle: [運動量の確率を読み、波束が広がるようすを計算する])

#goals(time: [80〜100分],
  [波動関数をフーリエ変換した#strong[運動量表示]を作り、運動量の確率と期待値を計算できる],
  [自由な粒子のガウス型の波束が、群速度で進みながら幅を広げること（#strong[波束の広がり]）を導き、広がる時間を見積もれる],
  [#strong[エーレンフェストの定理]を導き、期待値が古典的な運動方程式に従う条件を説明できる],
)

#prereq[第10巻第5〜7・10節（フーリエ変換、ガウス関数の変換、パーセバルの等式）、第26巻第3節（拡散方程式の解）、第3・#box[9節]（群速度、演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第9節で、運動量の期待値は演算子$hat(p) = -ii ℏ partial slash partial x$で計算できることを見ました。けれども、期待値だけでは、運動量がどの値にどんな確率で分かれるかは分かりません。

この節では、波動関数を運動量の決まった平面波（第3節）に分ける見方をフーリエ変換で正確にし、運動量の確率の分布を作ります。

そして、自由な粒子の波束の進み方と広がり方を計算し、期待値が古典的な運動方程式に従うことを確かめて、この巻をしめくくります。

#recall(src: [第10巻第5〜7・10節、第26巻第3節、第3・#box[9節]])[
  - フーリエ変換（第10巻第5・#box[6節]）：変換は$tilde(f)(k) = integral f(x) ee^(-ii k x) dif x$、逆変換は$f = integral tilde(f) ee^(ii k x) dif k slash (2 pi)$です。$f'$は$ii k tilde(f)$に、$x f$は$ii upright(d) tilde(f) slash upright(d) k$に、$ee^(ii k_0 x) f$は$tilde(f)(k - k_0)$に変換されます。
  - ガウス関数とパーセバルの等式（第10巻第7・#box[10節]）：$a > 0$のとき、$ee^(-a x^2)$の変換は$sqrt(pi slash a) ee^(-k^2 slash (4 a))$です。時間の$integral |f|^2 dif t = integral |tilde(f)|^2 dif omega slash (2 pi)$と同じ計算で、空間の2~つの関数でも$integral f^* g dif x = integral tilde(f)^* tilde(g) dif k slash (2 pi)$です。
  - 拡散方程式の解（第26巻第3節）：波数$k$の成分が$ee^(-D k^2 t)$~倍になり、$ee^(-x^2 slash (2 s_0^2))$は$(s_0 slash s) ee^(-x^2 slash (2 s^2))$（$s^2 = s_0^2 + 2 D t$）に広がりました。
  - 群速度と演算子（第3・#box[9節]）：自由な粒子では$omega = ℏ k^2 slash (2 m)$、$v_"g" = ℏ k slash m$です。また、$chevron.l p chevron.r = integral psi^* (-ii ℏ psi') dif x = m upright(d) chevron.l x chevron.r slash upright(d) t$でした。
]

#part[運動量の分布]

#step(1, [波動関数を平面波に分ける])[
  ある時刻の波動関数$psi(x)$をフーリエ変換して$tilde(psi)(k) = integral psi(x) ee^(-ii k x) dif x$を作ると、逆変換は
  $ psi(x) = integral_(-infinity)^infinity tilde(psi)(k) ee^(ii k x) (dif k) / (2 pi) $
  です。$psi$は、運動量$ℏ k$の平面波$ee^(ii k x)$を、重み$tilde(psi)(k)$で重ね合わせたものです。
]

#step(2, [運動量の確率])[
  パーセバルの等式から、規格化された$psi$では
  $ integral_(-infinity)^infinity |tilde(psi)(k)|^2 (dif k) / (2 pi) = integral_(-infinity)^infinity |psi(x)|^2 dif x = 1 $
  です。そこで、$|tilde(psi)(k)|^2 dif k slash (2 pi)$を、運動量が$ℏ k$と$ℏ (k + dif k)$のあいだに見つかる確率と読みます。この読み方は、第9節の演算子と合っています。

  $-ii ℏ psi'$の変換は$-ii ℏ (ii k) tilde(psi) = ℏ k tilde(psi)$なので、2~つの関数のパーセバルの等式から
  $ chevron.l p chevron.r = integral psi^* (-ii ℏ psi') dif x = integral_(-infinity)^infinity ℏ k |tilde(psi)(k)|^2 (dif k) / (2 pi) $
  で、運動量の値$ℏ k$を、この確率で平均したものになっています。
]

#definition(title: [定義　運動量表示])[
  波動関数$psi(x)$のフーリエ変換
  $ tilde(psi)(k) = integral_(-infinity)^infinity psi(x) ee^(-ii k x) dif x $
  を、波動関数の#strong[運動量表示]（momentum representation）と呼びます。

  粒子の運動量が$ℏ k$と$ℏ (k + dif k)$のあいだに見つかる確率を、$|tilde(psi)(k)|^2 dif k slash (2 pi)$と読みます。
]

#readeq[
  - #strong[目盛りと単位]：$p = ℏ k$の確率密度$|tilde(psi)|^2 slash (2 pi ℏ)$は、単位が運動量の逆数です。
  - #strong[演算子]：運動量表示では、$hat(p)$は$ℏ k$をかけること、$hat(x)$は$ii upright(d) slash upright(d) k$をほどこすことになります（$x f$の変換が$ii upright(d) tilde(f) slash upright(d) k$だから）。$x$で書いたときとは、かけ算と微分の役が入れかわっています。
  - #strong[幅]：$psi$が$x$で狭いほど、$tilde(psi)$は$k$で広くなります（第10巻の幅の反比例関係）。位置を狭く決めると、運動量は広く分かれます。
]

#part[波束が広がる]

#step(3, [自由な粒子では、運動量の分布は変わらない])[
  自由な粒子では、平面波$ee^(ii k x)$はそれぞれ$ee^(ii (k x - omega(k) t))$と進むので、時刻$t$の波動関数は
  $ psi(x, t) = integral_(-infinity)^infinity tilde(psi)(k) ee^(-ii ℏ k^2 t slash (2 m)) ee^(ii k x) (dif k) / (2 pi) $
  です。運動量表示は$tilde(psi)(k) ee^(-ii ℏ k^2 t slash (2 m))$で、絶対値は変わりません。力がはたらかないので、運動量の分布は時間がたっても同じです。

  一方、各成分の位相の回り方が$k$によって違うので、位置の分布は変わっていきます。
]

#step(4, [拡散方程式と同じ計算])[
  波数ごとに$ee^(-ii ℏ k^2 t slash (2 m))$~倍になるのは、拡散方程式の$ee^(-D k^2 t)$で、$D$を虚数$ii ℏ slash (2 m)$にしたものです（第4節）。

  初めの形を$psi(x, 0) = A ee^(-x^2 slash (4 sigma^2))$とします。$s_0^2 = 2 sigma^2$とおけば、拡散方程式の解と同じ計算で
  $ psi(x, t) = A s_0 / s ee^(-x^2 slash (2 s^2)), quad s^2 = 2 sigma^2 + (ii ℏ t) / m $
  です。ガウス関数の変換の式は、$a$が実部が正の複素数でも、平方根を実部が正のほうにとれば成り立つことが知られているので、$s^2$が複素数でもこの形のままで正しいのです。

  確率密度に必要な$op("Re")(1 slash s^2)$を計算すると、$tau = ℏ t slash (2 m)$として
  $ op("Re") 1 / (2 sigma^2 + 2 ii tau) = sigma^2 / (2 (sigma^4 + tau^2)) $
  です。したがって$|psi|^2 prop ee^(-x^2 slash (2 sigma_t^2))$、$sigma_t^2 = (sigma^4 + tau^2) slash sigma^2$です。初めの形に$ee^(ii k_0 x)$をかけた波束では、$k = k_0 + q$とおくと、位相$ℏ k^2 t slash (2 m)$のうち$q$に比例する項$v t q$（$v = ℏ k_0 slash m$）は形を$v t$ずらすだけなので、幅は同じ式で広がります。
]

#definition(title: [定義　波束の広がり])[
  自由な粒子の波動関数で、位置の広がりが時間とともに大きくなることを、#strong[波束の広がり]（spreading of a wave packet）と呼びます。

  初めの位置の標準偏差が$sigma$のガウス型の波束では
  $ sigma_t = sigma sqrt(1 + (t / t_0)^2), quad t_0 = (2 m sigma^2) / ℏ $
  です。波数$k_0$のまわりに集まった波束（初めの形に$ee^(ii k_0 x)$をかけたもの）では、中心が群速度$ℏ k_0 slash m$で進み、幅は同じ式で広がります（図10.1）。
]

#zu("10.1", fig101, [自由な粒子のガウス型の波束の確率密度。中心は群速度$v = ℏ k_0 slash m$で進み、幅は$sqrt(1 + (t slash t_0)^2)$~倍に広がって、山が低くなる。面積は1のまま。])

#step(5, [広がりの読み方])[
  $t << t_0$では、幅はほとんど変わりません。$t >> t_0$では$sigma_t approx ℏ t slash (2 m sigma) = sigma_p t slash m$で、運動量の広がり$sigma_p = ℏ slash (2 sigma)$（第9節の確認問題9.1）をもつ粒子が、速さのばらつき$sigma_p slash m$で散らばるのと同じです。狭く閉じこめた波束ほど、速く広がります。
]

#example("read-10",split:false,title: [電子とちりの波束])[
  幅$sigma = 0.10$~nmの電子の波束では
  $ t_0 = (2 m sigma^2) / ℏ = (2 times 9.11 times 10^(-31) times (1.0 times 10^(-10))^2) / (1.055 times 10^(-34)) "s" approx 1.7 times 10^(-16) "s" $
  で、一瞬で広がり始め、1.0~ns後の幅は$ℏ t slash (2 m sigma) approx 0.58$~mmにもなります。一方、質量$1.0 times 10^(-15)$~kgのちりを$sigma = 1.0$~µmに閉じこめると、$t_0 approx 1.9 times 10^7$~s（約7~か月）で、ほとんど広がりません。
]

#part[期待値の運動]

#step(6, [運動量の期待値の変わり方])[
  ポテンシャル$V(x)$の中で、$chevron.l p chevron.r$を時刻で微分します。シュレディンガー方程式$partial psi slash partial t = hat(H) psi slash (ii ℏ)$とその共役$partial psi^* slash partial t = -hat(H) psi^* slash (ii ℏ)$（$V$は実数）を使うと
  $ (dif chevron.l p chevron.r) / (dif t) = integral ((hat(H) psi^*) psi' - psi^* (hat(H) psi)') dif x $
  です。ポテンシャルの項は、積の微分で
  $ V psi^* psi' - psi^* (V psi)' = -V' |psi|^2 $
  になります。運動エネルギーの項は
  $ -ℏ^2 / (2 m) ((psi^*)'' psi' - psi^* psi''') = -ℏ^2 / (2 m) (dif) / (dif x) ((psi^*)' psi' - psi^* psi'') $
  で、遠くで0になる波動関数では、積分すると0です。したがって
  $ (dif chevron.l p chevron.r) / (dif t) = integral psi^* (-(dif V) / (dif x)) psi dif x = chevron.l F chevron.r $
  です（$F = -upright(d) V slash upright(d) x$は力）。無限井戸では、壁で$psi = 0$でも$psi' != 0$なので、運動エネルギーの項の積分が残り、壁の力として$chevron.l p chevron.r$を変えます（図9.2）。
]

#theorem(title: [定理　エーレンフェストの定理])[
  ポテンシャルエネルギー$V(x)$の中の粒子の、位置と運動量の期待値は
  $ m (dif chevron.l x chevron.r) / (dif t) = chevron.l p chevron.r, quad (dif chevron.l p chevron.r) / (dif t) = lr(chevron.l -(dif V) / (dif x) chevron.r) $
  を満たします。これを#strong[エーレンフェストの定理]（Ehrenfest's theorem）と呼びます。
]

#readeq[
  - #strong[古典との関係]：形はニュートンの運動方程式ですが、右辺は「力の期待値」$chevron.l F(x) chevron.r$で、「期待値の場所の力」$F(chevron.l x chevron.r)$とは一般に違います。
  - #strong[一致するとき]：力が$x$の1次式（一定の力やばねの力）なら$chevron.l F(x) chevron.r = F(chevron.l x chevron.r)$で、$chevron.l x chevron.r$は古典的な粒子と正確に同じ運動をします（確認問題10.3）。
  - #strong[近似として]：波束の幅が、力が変わる距離よりずっと狭ければ、$chevron.l F chevron.r approx F(chevron.l x chevron.r)$で、波束の中心は古典的な軌道に沿って動きます。
]

#stuck[
  #qa(
    [自由な粒子の波束は、いつまでも広がり続けるのですか。],
    [自由な粒子では、いちばん狭い時刻をすぎると、そうです。$sigma_t$は$t$の正負で同じなので、ガウス型の波束も$t < 0$では狭まってきたところです。第8節の無限井戸に閉じこめると、再生の時間に初めの形に戻ります。],
  )
]

#misread[
  「波束が広がるのは、粒子そのものがふくらむからだ」は誤りです。広がるのは位置の確率の分布で、測れば粒子はいつも1~つの点で見つかります。
]

#summary[運動量の確率は$|tilde(psi)(k)|^2 dif k slash (2 pi)$で、自由な粒子の波束は進みながら広がります。\ 期待値はエーレンフェストの定理に従います。]

#exercise("E10-0", [幅の違う波束が同じ幅になるとき],kind:[例題])[
質量$m$が等しい自由粒子を別々に用意しました。初めの波動関数は$ee^(-x^2 slash (4 s^2))$に比例し、位置の標準偏差$s$は一方が$a$、他方が$2 a$です。

両者の標準偏差が等しくなる正の時刻と、そのときの標準偏差を求めてください。$a>0$です。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  $sigma$、$k_0$を正の定数として、$psi = (2 pi sigma^2)^(-1 slash 4) ee^(-x^2 slash (4 sigma^2)) ee^(ii k_0 x)$の運動量表示を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$tilde(psi)(k) = (8 pi sigma^2)^(1 slash 4) ee^(-sigma^2 (k - k_0)^2)$を示しなさい。],
    [(2)　$integral |tilde(psi)|^2 dif k slash (2 pi) = 1$を確かめ、$k$の期待値と標準偏差を求めなさい。],
    [(3)　運動量の標準偏差を求め、確認問題9.1(3)の結果と一致することを確かめなさい。],
  )
]

#exercise("s10.2", [10.2])[
  ガウス型の波束の広がりを見積もります（$ℏ = 1.055 times 10^(-34)$~J·s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電子（$m = 9.11 times 10^(-31)$~kg）を$sigma = 1.0$~nmに閉じこめた波束で、$t_0$と、$t = 10 t_0$での幅を求めなさい。],
    [(2)　陽子（$m = 1.67 times 10^(-27)$~kg）を同じ$sigma$に閉じこめると、$t_0$は電子の何#sym.wj;倍ですか。],
    [(3)　(1)の電子の幅が1.0~µmになるまでの時間を、$t >> t_0$の形$sigma_t approx sigma_p t slash m$から求め、その時間が$t_0$よりずっと長いことを確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  質量$m$の粒子にエーレンフェストの定理を使います。3つのポテンシャルを別々に考えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$V = m omega^2 x^2 slash 2$では、$chevron.l x chevron.r$が$upright(d)^2 chevron.l x chevron.r slash upright(d) t^2 = -omega^2 chevron.l x chevron.r$を満たすことを示しなさい。],
    [(2)　$V = m g x$（一定の力）では、$chevron.l x chevron.r$がどんな運動をするかを答えなさい。],
    [(3)　$V = lambda x^4$（$lambda > 0$）で、確率密度が$x = a$、$-a$の2つの山に集中し、各山の幅を無視できるとき（順に確率$3 slash 4$、$1 slash 4$）、$chevron.l x^3 chevron.r$と$chevron.l x chevron.r^3$をくらべ、$chevron.l x chevron.r$が古典的な運動からずれる理由を説明しなさい。],
  )
]

#deepdive[
  運動量の確率の読み方は第40巻第2節「測定」で約束にまとめ、運動量表示の一般の扱いは第40巻第6節「位置表示と運動量表示」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動量表示を作り、運動量の確率と期待値を計算できる], [ステップ1・2、定義（運動量表示）、式を読む、確認問題10.1]),
  ([ガウス型の波束の広がりを導き、広がる時間を見積もれる], [ステップ3〜5、定義（波束の広がり）、図10.1、#study-ref("read-10")[解説例「電子とちりの波束」]、手が止まりやすいところ、よくある誤解、確認問題10.2]),
  ([エーレンフェストの定理を導き、古典的な運動と一致する条件を説明できる], [ステップ6、定理（エーレンフェストの定理）、式を読む、確認問題10.3]),
)

#nextsec([第39巻　量子力学Ⅱ])[
  1~次元の典型的なポテンシャルで方程式を解き切り、量子的な反射、トンネル効果、零点エネルギーを確かめて、不確定性関係を導きます。
]
]
