#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "fieldlines.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：一様な電場 E0（右向き。図では z 軸を右向きに描く）の中の導体球（半径 0.55）。
// 電場の流線（橙）は、一様な場＋双極子の場（ステップ3の解）をたどったもの。
// 等ポテンシャル線（青の破線）は (r − R³/r²)|cosθ| = 0.25, 0.5, 0.75, 1.0 と、真ん中の平面（φ = 0）。
#let fig81 = cetz.canvas(length: 1.6cm, {
  import cetz.draw: *
  let R = 0.55
  let (bx, by) = (1.6, 1.1)
  let f = sphere-field(R)
  let inside(p) = p.at(0) * p.at(0) + p.at(1) * p.at(1) < (R + 0.005) * (R + 0.005)
  // 等ポテンシャル線
  for k in (0.25, 0.5, 0.75, 1.0) {
    for sgn in (1, -1) {
      let pts = ()
      for i in range(121) {
        let t = -88deg + 176deg * i / 120
        let ct = calc.cos(t)
        let target = k / ct
        let lo = R
        let hi = R + target + 0.01
        for j in range(40) {
          let mid = (lo + hi) / 2
          if mid - R * R * R / (mid * mid) < target { lo = mid } else { hi = mid }
        }
        let rr = (lo + hi) / 2
        let px = sgn * rr * ct
        let py = rr * calc.sin(t)
        if calc.abs(px) <= bx and calc.abs(py) <= by { pts.push((px, py)) }
      }
      if pts.len() > 1 { line(..pts, stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed")) }
    }
  }
  line((0, R), (0, by), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed"))
  line((0, -R), (0, -by), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed"))
  // z 軸
  line((-bx, 0), (bx + 0.12, 0), stroke: (paint: c.sub, thickness: 0.4pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((bx + 0.14, 0), anchor: "west", lab[$z$])
  // 電場の流線
  for y0 in (-0.95, -0.7, -0.45, -0.25, -0.09, 0.09, 0.25, 0.45, 0.7, 0.95) {
    let pts = trace-f(f, (-bx, y0), h: 0.012, n: 600, bx: bx + 0.01, by: by, stopf: inside)
    fline(pts, at: 0.3)
    if not leaves(pts, bx, by) {
      let pts2 = trace-f(f, (bx, y0), h: 0.012, n: 600, bx: bx + 0.01, by: by, stopf: inside, sgn: -1)
      fline(pts2.rev(), at: 0.7)
    }
  }
  circle((0, 0), radius: R, fill: luma(232), stroke: (paint: c.ink, thickness: 0.8pt))
  for a in (135deg, 160deg, 180deg, 200deg, 225deg) {
    content((0.45 * calc.cos(a), 0.45 * calc.sin(a)), anchor: "center", text(size: 8pt, fill: c.blue)[$-$])
  }
  for a in (-45deg, -20deg, 0deg, 20deg, 45deg) {
    content((0.45 * calc.cos(a), 0.45 * calc.sin(a)), anchor: "center", text(size: 8pt, fill: c.red)[$+$])
  }
  // θ と R
  let t1 = 62deg
  line((0, 0), (R * calc.cos(t1), R * calc.sin(t1)), stroke: (paint: c.ink, thickness: 0.5pt))
  arc((0, 0), start: 0deg, stop: t1, radius: 0.17, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.25 * calc.cos(28deg), 0.25 * calc.sin(28deg)), anchor: "center", lab(size: 8pt)[$theta$])
  content((0.3 * calc.cos(t1) - 0.07, 0.3 * calc.sin(t1) + 0.02), anchor: "east", lab(size: 8pt)[$R$])
  // E0 の向き
  arr((-1.55, 1.25), (-0.95, 1.25), color: c.orange, w: 0.9pt)
  content((-0.9, 1.25), anchor: "west", lab(fill: c.orange)[$bold(E)_0$])
})

#opener(no: 8, title: [一様電場の中の導体球], subtitle: [ラプラス方程式の解を組み合わせて、境界の条件を満たす])

#goals(time: [70〜90分],
  [#strong[一様電場中の導体球]の問題を境界値問題として述べ、球座標のラプラス方程式の解を組み合わせて、ポテンシャルを求められる],
  [表面の面電荷密度 $3 epsilon_0 E_0 cos theta$ と、球に生じる双極子モーメント $4 pi epsilon_0 R^3 E_0$ を導き、極（球の上で $theta = 0$ と $pi$ の点）で電場が $3 E_0$ になることを説明できる],
  [同じ結果を、遠くの2つの電荷と、その像の組（鏡像法）の極限として説明できる],
)

#prereq[第1節（導体の表面の電場、全電荷を決めた場合の一意性）、第5節（接地した導体球の像）、第6節（極大・極小がないこと）、第17巻第10節（双極子のポテンシャル）、第16巻第5・6節（球座標の勾配、球座標のラプラシアン）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

一様な電場の中に金属の球を置くと、球の表面に電荷が現れ、まわりの電場が曲がります。第1節の図1.1(a) は、そのようすを描いたものでした。この節では、そのポテンシャルを正確に求めます。

この問題では、像を探す代わりに、ラプラス方程式の簡単な解を2つ組み合わせて、境界の条件を満たします。

球の形をした境界の問題を解く、いちばん基本の例です。結果からは、導体の表面には、電場が外の電場より強くなる場所があること（球では極で3倍）がわかります。

高い電圧の装置で、放電が始まる場所を見積もるときの考え方です。

#recall(src: [第1・5・6節、第16巻第5・6節、第17巻第10節])[
  - 球座標の勾配とラプラシアン（第16巻第5・6節）：$f$ が方位角によらないときは、次の式です。$theta$ は $z$ 軸からの角です。
    $ nabla f = (partial f) / (partial r) hat(bold(r)) + 1 / r (partial f) / (partial theta) hat(bold(theta)), quad nabla^2 f = 1 / r^2 (partial) / (partial r) (r^2 (partial f) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial f) / (partial theta)) $
  - 双極子のポテンシャル（第17巻第10節）：原点にある双極子モーメント $p bold(e)_z$ のポテンシャルは $p cos theta \/ (4 pi epsilon_0 r^2)$ です。
  - 導体の表面（第1節）：表面のすぐ外の電場は面に垂直で、面電荷密度は $sigma = epsilon_0 bold(E) dot hat(bold(n))$ です（$hat(bold(n))$ は外向き）。
  - 接地した導体球の像（第5節）：中心から距離 $a$ の電荷 $q$ に対して、中心から $q$ の向きに距離 $R^2 \/ a$ の点に、像 $-q R \/ a$ を置きます。
  - 極大も極小もない（第6節）：電荷のない領域では、ラプラス方程式の解のいちばん大きい値といちばん小さい値は、境界の上でとります。
]

#part[境界値問題を立てる]

#step(1, [条件を書き出す])[
  遠くの電荷が、$z$ の向きの一様な電場 $E_0 bold(e)_z$ をつくっているとします。球がないときのポテンシャルは $-E_0 z = -E_0 r cos theta$ です（$-nabla (-E_0 z) = E_0 bold(e)_z$）。

  ポテンシャルの基準は、原点で0になるようにとりました。

  ここに、半径 $R$ の導体球を、中心を原点に合わせて置き、球のポテンシャルを0にします（接地）。球の外の領域で、ポテンシャル $phi$ が満たす条件は次の3つです。
  - 球の外には電荷がないので、ラプラス方程式 $nabla^2 phi = 0$
  - 球の表面（$r = R$）で、$phi = 0$
  - 遠く（$r -> infinity$）では、球の影響が消えて、$phi$ と $-E_0 r cos theta$ の差が0に近づく
]

#step(2, [このときも、解はただ1つ])[
  遠くで $phi$ が0に近づかないので、第5節ステップ1の条件（無限遠で0）とは違います。2つの解の差 $u$ を考えると、$u$ はラプラス方程式を満たし、球の上で0、遠くで0に近づきます。

  半径の大きな球面と導体球のあいだの領域で、第6節の性質から、$u$ のいちばん大きい値といちばん小さい値は境界の上でとります。

  大きな球面を遠くにとるほど、その上の $u$ は0に近づくので、$u$ はどこでも0です。条件を満たす解を1つ見つければ、それが答えです。
]

#part[ラプラス方程式の解を組み合わせる]

#step(3, [$cos theta$ に比例する解を探す])[
  境界の条件はどちらも $cos theta$ に比例しているので、$phi = g(r) cos theta$ の形の解を探します。ラプラシアンの角の部分は
  $ 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta times (-sin theta)) g = 1 / (r^2 sin theta) (-2 sin theta cos theta) g = -(2 g) / r^2 cos theta $
  なので
  $ nabla^2 phi = (1 / r^2 dif / (dif r) (r^2 (dif g) / (dif r)) - (2 g) / r^2) cos theta $
  です。$g = r^n$ を入れると、かっこの中は $(n (n + 1) - 2) r^(n - 2)$ なので、$n (n + 1) = 2$、つまり $n = 1$ か $n = -2$ のとき解になります。2つを組み合わせた
  $ phi = (A r + B / r^2) cos theta $
  も解です（$A$、$B$ は定数）。$A r cos theta = A z$ は一様な電場のポテンシャル、$B cos theta \/ r^2$ は原点の双極子のポテンシャルの形です。
]

#step(4, [境界の条件で係数を決める])[
  遠くでは $B \/ r^2$ の項は消えるので、$phi -> -E_0 r cos theta$ から $A = -E_0$ です。球の表面では、どの $theta$ でも
  $ (-E_0 R + B / R^2) cos theta = 0 $
  なので、$B = E_0 R^3$ です。ステップ2から、これがただ1つの解です。
]

#theorem(title: [一様電場中の導体球])[
  一様な電場 $E_0 bold(e)_z$ の中に置いた、半径 $R$ の接地した導体球（中心は原点）の外のポテンシャルは
  $ phi = -E_0 (r - R^3 / r^2) cos theta quad (r >= R) $
  です。球の中では $phi = 0$ です。
]

#zu("8.1", fig81, [一様な電場 $bold(E)_0$ の中の導体球（$z$ 軸を右向きに描いた）。電場の流線（橙）は、球の表面に垂直に出入りする。等ポテンシャル線（青の破線）は、球の近くでは球面に沿うように曲がる。右側（$theta < 90 degree$）の表面に正、左側に負の電荷が現れる。])

#part[表面の電荷と、生じる双極子]

#step(5, [表面の電場と電荷])[
  球座標の勾配から、電場の成分は
  $ E_r = -(partial phi) / (partial r) = E_0 (1 + (2 R^3) / r^3) cos theta, quad E_theta = -1 / r (partial phi) / (partial theta) = -E_0 (1 - R^3 / r^3) sin theta $
  です。表面（$r = R$）では $E_theta = 0$ で、電場は面に垂直です。$E_r = 3 E_0 cos theta$ なので、面電荷密度は
  $ sigma = epsilon_0 E_r (R) = 3 epsilon_0 E_0 cos theta $
  です。電場の向かう側（$theta < pi \/ 2$）が正、反対側が負です（図8.1）。表面の電場は、極（$theta = 0, pi$）でいちばん強く、大きさは $3 E_0$ で、外の電場の3倍です。
]

#step(6, [球の外の電場は、一様な場と双極子の場の和])[
  ポテンシャルの第2項 $E_0 R^3 cos theta \/ r^2$ は、原点にある双極子 $p bold(e)_z$ のポテンシャル $p cos theta \/ (4 pi epsilon_0 r^2)$ と同じ形で
  $ p = 4 pi epsilon_0 R^3 E_0 $
  です。球の表面に現れた電荷は、球の外に、中心に置いた双極子とまったく同じ電場をつくります。この双極子モーメントは、外の電場 $E_0$ に比例し、球の体積に比例します。
]

#readeq[
  - #strong[意味]：導体球は、外の電場の向きに、大きさ $4 pi epsilon_0 R^3 E_0$ の双極子になります。電場が球の表面に垂直に入るように、まわりの電場が曲がります。
  - #strong[符号]：$bold(p)$ は $bold(E)_0$ と同じ向きです。電場の向かう側の表面が正になるからです。
  - #strong[単位]：$epsilon_0 R^3 E_0$ は $"C"^2"/(N" dot "m"^2")" times "m"^3 times "N/C" = "C" dot "m"$ で、双極子モーメントの単位です。
  - #strong[確かめ]：$R$ を0に近づけると、第2項は消えて、球がないときの $-E_0 r cos theta$ に戻ります。
  - #strong[確かめ]：表面の電荷の合計は、$cos theta$ が正の側と負の側で打ち消し合って0です（確認問題8.2）。全電荷が0なので、接地しない電荷0の導体球でも、第1節のステップ6と同じく、2つの解の差を考えます。遠くでは一様な電場の分が差し引かれます（この節のステップ2）。そこで一意性が使え、同じ解になります（球は等ポテンシャルで全電荷0）。
]

#example("read-19",title: [放電が始まる電場の目安])[
  1気圧の乾いた空気が放電を起こす電場の目安は、およそ $3 times 10^6$~V/m です。一様な電場 $E_0$ の中の金属球では、表面の電場がいちばん強いのは極で、$3 E_0$ です。極の電場が目安に達するのは
  $ E_0 = (3 times 10^6) / 3 = 1 times 10^6 "V/m" $
  のときで、球がないときの $1 \/ 3$ の電場です。極の電場が $3 E_0$ になることは、球の大きさによりません（実際に放電が始まる電場は、球の大きさや空気の状態にもよるので、ここで求めたのは目安です）。

  電場の中に置いた導体は、表面の一部で電場を強めるので、放電のきっかけになりやすいのです。
]

#part[鏡像法で見る]

#step(7, [遠くの2つの電荷と、その像])[
  一様な電場を、遠くの2つの電荷でつくります。点 $(0, 0, -D)$ に $+Q$、点 $(0, 0, D)$ に $-Q$ を置くと、原点の近くの電場は、どちらの電荷からも $+z$ の向きで、大きさの合計は $2 Q \/ (4 pi epsilon_0 D^2)$ です。

  $D$ を大きくしながら $Q = 2 pi epsilon_0 D^2 E_0$ とすると、原点の近くでは、一様な電場 $E_0 bold(e)_z$ に近づきます。

  第5節の像を使うと、$+Q$ の像は、点 $(0, 0, -R^2 \/ D)$ の $-Q R \/ D$ です。$-Q$ の像は、点 $(0, 0, R^2 \/ D)$ の $+Q R \/ D$ です。2つの像は、大きさ $Q R \/ D$ の正と負の電荷が距離 $2 R^2 \/ D$ だけ離れた組なので、双極子モーメントは $-z$ の側の負の像から $+z$ の側の正の像へ向かい、大きさは
  $ (Q R) / D times (2 R^2) / D = (2 Q R^3) / D^2 = 4 pi epsilon_0 R^3 E_0 $
  です。$D -> infinity$ では、2つの像の距離は0に近づき、中心の点の双極子になります。ステップ6と同じ双極子です。像の電荷の合計は0で、球の全電荷も0です。
]

#misread[
  「導体を置くと、まわりの電場は弱まる」は誤りです。表面のすぐ外の電場は、極では $3 E_0$ と外の電場より強く、赤道（$theta = pi \/ 2$）では0です。

  流線が極のまわりに集まるからです。強まるか弱まるかは、場所によります。
]

#stuck[
  #qa(
    [ステップ3で、$cos theta$ に比例する形だけを探してよいのはなぜですか。もっと複雑な形の解はないのですか。],
    [探し方は、見当をつけたものです。けれども、見つけた解は3つの条件をすべて満たしていて、ステップ2から、条件を満たす解はただ1つです。だから、ほかの形の解を調べる必要はありません。見当がはずれて条件を満たせなければ、別の形を試すことになります。球座標で、もっと一般の形を系統的に探す方法もあります（下の深追い注意）。],
  )
]

#summary[一様電場の中の導体球の外のポテンシャルは $-E_0 (r - R^3 \/ r^2) cos theta$ です。\ 面電荷密度は $3 epsilon_0 E_0 cos theta$ で、双極子 $4 pi epsilon_0 R^3 E_0$ の電場をつくります。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  全電荷0で半径 1.0 cm の孤立した金属球を、大きさ $2.0 times 10^5$~V/m の一様な電場の中に置きます。数値には $epsilon_0=8.85 times 10^(-12)$~F/m を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　表面の面電荷密度の、いちばん大きい値を求めなさい。],
    [(2)　球に生じる双極子モーメントの大きさを求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  原点を中心とする半径 $R$ の導体球を接地します。$theta$ は正の $z$ 軸からの角です。$E_0>0$ とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　面電荷密度 $sigma = 3 epsilon_0 E_0 cos theta$ を球面で積分して、全電荷が0であることと、双極子モーメント $bold(p) = integral.surf sigma bold(r) dif S$ が $4 pi epsilon_0 R^3 E_0 bold(e)_z$ になることを確かめなさい。],
    [(2)　$z=-D,D$ に順に電荷 $+Q,-Q$ を置きます（$D>R$、$Q=2pi epsilon_0 D^2 E_0$）。像は $z=-R^2\/D,R^2\/D$ にあり、電荷は順に $-Q R\/D,+Q R\/D$ です。像の組の双極子モーメントは $D$ によりません。それでも $D -> infinity$ の極限をとるのはなぜですか。理由を2つ答えなさい。],
  )
]

#exercise("s8.3", [8.3])[
  原点を中心とする半径 $R$、全電荷0の導体球を、一様な電場 $E_0 bold(e)_z$ に置きます。正の $z$ 軸から角 $theta$ の点で、面電荷密度は $sigma=3epsilon_0 E_0 cos theta$ です。表面には、第4節の面積あたりの力 $sigma^2 \/ (2 epsilon_0)$ が外向きにはたらきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球全体にはたらく力の合計が0であることを、対称性から説明しなさい。],
    [(2)　$z > 0$ の側の半球にはたらく力の合計を求めなさい。],
  )
]

#pagebreak(weak:true)
#exercise("s8.4", [8.4])[
  接地した導体の平らな板（平面 $z = 0$）に、中心が原点で半径 $R$ の半球のでっぱりがあり、遠くで $phi+E_0 z$ は0に近づきます（$E_0>0$）。$theta$ は正の $z$ 軸からの角です。$z>0$、$r>R$ で
  $ phi=-E_0 (r-R^3/r^2)cos theta $
  が解になる理由を説明し、でっぱりの頂上の電場の大きさを求めなさい。
]

#deepdive[
  ステップ3では $cos theta$ に比例する解を探しましたが、角による変わり方がもっと複雑な問題も、球座標で同じように解けます。

  方位角によらない一般の解は、ルジャンドル多項式を使った級数で書け、第26巻第9節「軸対称な静電場」で扱います。

  第22巻で誘電体を学ぶと、導体の代わりに誘電体の球を置いた問題も、同じ形の解で扱えます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([一様電場中の導体球を境界値問題として述べ、ラプラス方程式の解を組み合わせてポテンシャルを求められる], [ステップ1〜4、定理、図8.1、手が止まりやすいところ、確認問題8.4]),
  ([表面の電荷と生じる双極子を導き、極で電場が $3 E_0$ になることを説明できる], [ステップ5・6、式を読む、#study-ref("read-19")[解説例「放電が始まる電場の目安」]、よくある誤解、確認問題8.1・8.2・8.3]),
  ([同じ結果を、遠くの2つの電荷と像の組の極限として説明できる], [ステップ7、確認問題8.2]),
)

#nextsec([第19巻　静磁場])[
  この巻では、導体を入れて、電場の問題を境界の条件を満たすポテンシャルを探す問題として解きました。

  解の一意性をもとに、鏡像法、平均値の性質と緩和法、ラプラス方程式の解を組み合わせる方法を学びました。電場のエネルギーと多重極展開も扱いました。

  第19巻では、動く電荷（電流）がつくる磁場を、静電場と同じ2つの問い「湧き出しはあるか」「渦はあるか」で調べます。
]
]
