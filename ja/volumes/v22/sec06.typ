#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：一様に磁化した物質の断面（磁化は紙面の裏から表）。原子の小さな電流の輪（橙、反時計回り）が並ぶ。
// となり合う輪の接する辺では電流が逆向きで打ち消し合い、外側の縁にだけ、反時計回りの電流（太い橙）が残る。
#let fig61 = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let n = 4
  let s = 0.62
  let x0 = -n * s / 2
  let y0 = -n * s / 2
  for i in range(n) {
    for j in range(n) {
      let cx = x0 + (i + 0.5) * s
      let cy = y0 + (j + 0.5) * s
      let h = s * 0.36
      line((cx - h, cy - h), (cx + h, cy - h), (cx + h, cy + h), (cx - h, cy + h), close: true, stroke: (paint: c.orange, thickness: 0.6pt))
      line((cx + h, cy - 0.05), (cx + h, cy + 0.05), stroke: (paint: c.orange, thickness: 0.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.25))
    }
  }
  let e = n * s / 2 + 0.12
  line((-e, -e), (e, -e), (e, e), (-e, e), close: true, stroke: (paint: c.orange, thickness: 1.6pt))
  line((e, -0.2), (e, 0.2), stroke: (paint: c.orange, thickness: 1.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line((-e, 0.2), (-e, -0.2), stroke: (paint: c.orange, thickness: 1.6pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((e + 0.15, 0.55), anchor: "west", lab(size: 8pt, fill: c.orange)[縁に残る電流])
  content((0, -e - 0.15), anchor: "north", lab(size: 8pt)[磁化 $bold(M)$ は紙面の裏から表])
})

#opener(no: 6, title: [磁化], subtitle: [原子の小さな電流の輪がそろうと、物質の表面と内部に電流が流れているのと同じになる])

#goals(time: [80〜100分],
  [原子の中の電子の運動が小さな電流の輪（磁気双極子）としてふるまうことを説明し、単位体積あたりの磁気モーメントとして#strong[磁化]を定義できる],
  [磁化した物質のベクトルポテンシャルを磁気双極子の重ね合わせで書き、内部と表面の#strong[磁化電流] $bold(J)_upright(b) = op("rot") bold(M)$、$bold(K)_upright(b) = bold(M) times hat(bold(n))$ を導ける],
  [一様に磁化した長い円柱の磁場を、磁化電流から求められる],
)

#prereq[第19巻第10節（磁気モーメント、磁気双極子のベクトルポテンシャル）、第19巻第8・9節（面電流密度、ソレノイドの磁場、ベクトルポテンシャル）、第16巻第7節（ベクトル解析の公式）、第15巻第4節（ガウスの定理）、第2節（分極電荷の導き方）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

鉄のくぎを磁石に近づけると、くぎ自身が磁石になります。物質を磁場の中に置くと、物質も磁場をつくるのです。

誘電体の中で原子が小さな電気双極子になったように、物質の中の原子は小さな電流の輪、つまり磁気双極子としてふるまい、磁場の中でその向きがそろいます。

この節では、第2節で分極電荷を導いたのと同じ方法で、そろった磁気双極子の集まりが、物質の表面と内部を流れる電流（磁化電流）と同じ磁場をつくることを示します。

#recall(src: [第15巻第4節、第16巻第7節、第19巻第8・9・10節、第2節])[
  - 磁気モーメント（第19巻第10節）：面積 $S$ の平らな輪を流れる電流 $I$ の磁気モーメントは、大きさ $I S$ で、電流の回る向きと右手の関係にある法線の向きのベクトル $bold(m)$ です。単位は $"A·m"^2$ です。遠くのベクトルポテンシャルは $(mu_0 \/ 4 pi) bold(m) times hat(bold(r)) \/ r^2$ です。
  - ベクトルポテンシャルと面電流（第19巻第8・9節）：電流密度 $bold(J)$ のベクトルポテンシャルは $(mu_0 \/ 4 pi) integral bold(J)(bold(r)') \/ abs(bold(r) - bold(r)') dif V'$、面電流密度 $bold(K)$（面の上を流れる、幅あたりの電流）なら、$bold(J) dif V'$ を $bold(K) dif S'$ に置きかえて $(mu_0 \/ 4 pi) integral bold(K) \/ abs(bold(r) - bold(r)') dif S'$ です。長いソレノイドで、長さあたりの電流が $K$ なら、中の磁場は $mu_0 K$、外は0です。
  - ベクトル解析の公式（第16巻第7節）：関数 $f$ とベクトル場 $bold(F)$、$bold(G)$ について、$op("rot") (f bold(F)) = nabla f times bold(F) + f op("rot") bold(F)$、$op("div") (bold(F) times bold(G)) = bold(G) dot op("rot") bold(F) - bold(F) dot op("rot") bold(G)$、$op("div") (op("rot") bold(F)) = 0$ です。
  - ガウスの定理（第15巻第4節）：立体 $V$ の表面 $partial V$ から出る $bold(F)$ の流束（$hat(bold(n))$ は外向きの単位法線）は、$V$ の中の $op("div") bold(F)$ の体積積分に等しくなります。
  - 分極電荷の導き方（第2節）：双極子のポテンシャルを足し合わせ、積の公式とガウスの定理で、表面と内部の電荷に書きかえました。
]

#part[原子の磁気モーメント]

#step(1, [電子の運動は電流の輪])[
  原子の中で、電子（電荷 $-e$、質量 $m_upright(e)$）が、半径 $r$ の円の上を速さ $v$ で回っているとします。

  1周の時間は $2 pi r \/ v$ なので、円を流れる電流の大きさは $e v \/ (2 pi r)$ で、向きは電子の運動と逆です。磁気モーメントの大きさは
  $ m = (e v) / (2 pi r) times pi r^2 = (e v r) / 2 = e / (2 m_upright(e)) times m_upright(e) v r $
  で、向きは電子の角運動量（大きさ $m_upright(e) v r$）の向きと逆です。原子は、電子の角運動量に比例した磁気モーメントをもちます。

  電子には、これとは別に、古典物理では説明できない磁気モーメントもあります（深追い注意）。
]

#readeq[
  - #strong[大きさ]：水素原子の電子の半径と速さを使うと、$m$ はおよそ $10^(-23)$~$"A·m"^2$ になります（確認問題6.1 で求めます）。これが、原子1個の磁気モーメントのおおよその目安です。
  - #strong[符号]：電子の電荷が負なので、磁気モーメントは角運動量と逆向きです。
]

#part[磁化と磁化電流]

#step(2, [たくさんの磁気モーメントを平均する])[
  第1節の分極と同じく、物質の中の点のまわりに、原子の間隔よりずっと大きく、磁場が変わる長さよりずっと小さな体積 $Delta V$ をとり、その中の原子の磁気モーメントを足して $Delta V$ で割ります。
]

#definition(title: [定義　磁化])[
  物質の中の点のまわりの小さな体積 $Delta V$ の中の、原子の磁気モーメントの和を $Delta V$ で割ったもの
  $ bold(M) = 1 / (Delta V) sum_(Delta V "の中") bold(m)_i $
  を、その点の#strong[磁化]（magnetization）と呼びます。単位は $"A·m"^2"/m"^3 = "A/m"$ です。
]

#step(3, [磁気双極子のベクトルポテンシャルを足す])[
  点 $bold(r)'$ のまわりの小さな体積 $dif V'$ の磁気モーメントは $bold(M)(bold(r)') dif V'$ です。そのベクトルポテンシャルを足し合わせると、$(bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3 = nabla' (1 \/ abs(bold(r) - bold(r)'))$ を使って
  $ bold(A)(bold(r)) = mu_0 / (4 pi) integral_V bold(M) times nabla' 1 / abs(bold(r) - bold(r)') dif V' $
  です。ベクトル解析の公式を、$f = 1 \/ abs(bold(r) - bold(r)')$、$bold(F) = bold(M)$ として $bold(r)'$ について使うと
  $ bold(M) times nabla' 1 / abs(bold(r) - bold(r)') = (op("rot")' bold(M)) / abs(bold(r) - bold(r)') - op("rot")' (bold(M) / abs(bold(r) - bold(r)')) $
  です（$bold(M) times nabla' f = -nabla' f times bold(M)$）。
]

#step(4, [回転の体積積分を表面の積分にする])[
  どんなベクトル場 $bold(G)$ でも、回転の体積積分は表面の積分に書けます。定数ベクトル $bold(c)$ をとると、ベクトル解析の公式から $op("div") (bold(G) times bold(c)) = bold(c) dot op("rot") bold(G)$ なので、ガウスの定理を使って
  $ bold(c) dot integral_V op("rot") bold(G) dif V = integral.surf thin (bold(G) times bold(c)) dot hat(bold(n)) dif S = bold(c) dot integral.surf hat(bold(n)) times bold(G) dif S $
  です（スカラー三重積の順序を入れかえました）。$bold(c)$ は何でもよいので
  $ integral_V op("rot") bold(G) dif V = integral.surf hat(bold(n)) times bold(G) dif S $
  です。$bold(G) = bold(M) \/ abs(bold(r) - bold(r)')$ として、ステップ3の第2項にこの式を使います。外積の順序を入れかえると $-hat(bold(n))' times bold(M) = bold(M) times hat(bold(n))'$ なので
  $ bold(A)(bold(r)) = mu_0 / (4 pi) integral_V (op("rot")' bold(M)) / abs(bold(r) - bold(r)') dif V' + mu_0 / (4 pi) integral.surf_(partial V) (bold(M) times hat(bold(n))') / abs(bold(r) - bold(r)') dif S' $
  となります（$hat(bold(n))'$ は物質の表面 $partial V$ の外向きの単位法線）。第1項は電流密度 $op("rot") bold(M)$ の、第2項は面電流密度 $bold(M) times hat(bold(n))$ のベクトルポテンシャルです。
]

#theorem(title: [磁化電流])[
  磁化 $bold(M)$ の物質は、内部の電流密度と、表面の面電流密度
  $ bold(J)_upright(b) = op("rot") bold(M), quad bold(K)_upright(b) = bold(M) times hat(bold(n)) $
  の電流と同じベクトルポテンシャル（したがって同じ磁場）をつくります。これらを#strong[磁化電流]（magnetization current）と呼びます。
]

#readeq[
  - #strong[意味]：原子の中の小さな電流の輪がそろうと、となり合う輪の電流は打ち消し合い、表面にだけ電流が残ります（図6.1）。磁化が場所によって変わると、打ち消し残りが内部にも現れます。
  - #strong[向き]：$bold(M)$ が $z$ の向きの円柱の側面では、外向きの法線 $bold(e)_s$ について $bold(M) times bold(e)_s = M bold(e)_phi$ で、電流は軸のまわりを、$bold(M)$ と右手の関係の向きに回ります。原子の電流の回る向きと同じです。
  - #strong[単位]：$op("rot") bold(M)$ は $"A/m"^2$（電流密度）、$bold(M) times hat(bold(n))$ は $"A/m"$（幅あたりの電流）です。
  - #strong[確かめ]：$op("div") bold(J)_upright(b) = op("div") (op("rot") bold(M)) = 0$ で、磁化電流は電荷をどこにもためません。
]

#zu("6.1", fig61, [一様に磁化した物質の断面。原子の電流の輪（橙）は、となりの輪と向かい合う辺では逆向きなので打ち消し合い、外側の縁にだけ電流が残る。])

#example("read-9",title: [一様に磁化した長い円柱])[
  半径 $a$ の長い円柱が、軸の向きの一様な磁化 $bold(M) = M bold(e)_z$ をもっています。$op("rot") bold(M) = bold(0)$ なので内部の磁化電流はなく、側面に $bold(K)_upright(b) = M bold(e)_phi$ の面電流が流れます。

  両端の面では $hat(bold(n)) = plus.minus bold(e)_z$ が $bold(M)$ と平行なので、面電流はありません。

  これは、長さあたりの電流が $M$ の長いソレノイドと同じです。したがって、円柱の中の磁場は一様で $mu_0 M$、外は0です。

  たとえば $M = 1.0 times 10^6$~A/m なら、中の磁場は $mu_0 M approx 1.26$~T です。
]

#misread[
  「磁化電流は本当の電流ではないので、磁場をつくらない」は誤りです。磁化電流は、原子の磁気モーメントがそろった結果として、表面や内部に残る電流で、ほかの電流とまったく同じように磁場をつくります。

  ふつうの電流と違うのは、原子に縛られていて導線で取り出せないことと、流れても熱が出ないことです。
]

#stuck[
  #qa(
    [ステップ4の $integral_V op("rot") bold(G) dif V = integral.surf hat(bold(n)) times bold(G) dif S$ は、どの巻にもない公式に見えます。],
    [ガウスの定理を、3つの成分ごとに使ったものです。たとえば $bold(c) = bold(e)_x$ ととると、左辺は $op("rot") bold(G)$ の $x$ 成分の体積積分、右辺は $hat(bold(n)) times bold(G)$ の $x$ 成分の面積分で、$op("div") (bold(G) times bold(e)_x) = (op("rot") bold(G))_x$ を体積積分して、ガウスの定理で面積分にしたものです。新しい法則ではなく、ガウスの定理の書きかえです。],
  )
]

#summary[単位体積あたりの磁気モーメントを、磁化 $bold(M)$ と呼びます。\ 磁化は、$bold(J)_upright(b) = op("rot") bold(M)$ と $bold(K)_upright(b) = bold(M) times hat(bold(n))$ の電流と同じ磁場をつくります。]

#exercise("E6-0", [磁石の上面と下面を流れる電流],kind:[例題])[
一様な磁化 $bold(M)=M bold(e)_x$（$M>0$）をもつ直方体を考えます。各辺は座標軸に平行です。上面と下面の外向きの法線はそれぞれ $+bold(e)_z$ と $-bold(e)_z$ です。

この2面の磁化電流の面密度を求め、残りの4面のうちどの面で電流が0になるか答えましょう。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  電気素量は $e approx 1.6 times 10^(-19)$~C、真空の透磁率は $mu_0 approx 4 pi times 10^(-7)$~T·m/A とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水素原子の電子が、半径 $0.53 times 10^(-10)$~m の円の上を、速さ $2.2 times 10^6$~m/s で回っているとします。電流の大きさと、磁気モーメントの大きさを求めなさい。],
    [(2)　鉄は、1 m³ あたり $8.5 times 10^(28)$ 個の原子をもち、強く磁化したとき、原子1個あたり (1) の約 2.2 倍の磁気モーメントがそろいます。そのときの磁化の大きさと、長い円柱を軸に沿って一様に磁化したときの中の磁場を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  半径 $a$、厚さ $t$（$t$ は $a$ よりずっと小さい）の円板が、円板に垂直な向きの一様な磁化 $M$ をもっています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁化電流はどこを、どれだけ流れますか。],
    [(2)　円板から遠く離れた点から見た磁気モーメントを求め、磁化に体積をかけたものに等しいことを確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  厚さのある板 $0 < x < d$ の中に、磁化 $bold(M) = (0, 0, k x)$（$k$ は定数）があり、板の外の磁化は0です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　板の中の磁化電流の密度を求め、その発散が0であることを確かめなさい。],
    [(2)　面 $x = 0$ と $x = d$ の面電流密度を求めなさい。],
  )
]

#deepdive[
  ステップ1の比 $e \/ (2 m_upright(e))$（磁気モーメントと角運動量の比）は、量子力学でも軌道の運動については成り立ちます。

  電子はスピンによる磁気モーメントももち、その比は約2倍です（第42巻第1節「スピン」）。また、古典物理だけでは、熱平衡にある物質が磁化をもてないことが証明されています（ボーア-ファン・リューエンの定理）。

  磁性は、根本では量子力学の現象です。物質の磁化の起源は、第37巻（常磁性）、第44巻と第54巻（強磁性）で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([原子の電子の運動が磁気双極子としてふるまうことを説明し、磁化を定義できる], [ステップ1・2、定義、式を読む（大きさ・符号）、確認問題6.1]),
  ([磁化電流 $bold(J)_upright(b)$、$bold(K)_upright(b)$ を導ける], [ステップ3・4、定理、式を読む、図6.1、よくある誤解、手が止まりやすいところ、確認問題6.2・6.3]),
  ([一様に磁化した長い円柱の磁場を、磁化電流から求められる], [#study-ref("read-9")[解説例「一様に磁化した長い円柱」]、確認問題6.1]),
)

#nextsec([第7節　磁場の強さ H])[
  物質の中には、自由な電流と磁化電流の2種類の電流があります。次の節では、アンペールの法則を2種類に分けて書き、自由な電流だけで渦が決まる量（磁場の強さ $bold(H)$）を導き、物質を磁化のしかたで分類します。
]
]
