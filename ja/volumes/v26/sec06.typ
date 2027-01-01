#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：xz 平面での等ポテンシャル線。(a) l = 1 の u = z、(b) l = 2 の u = z² − x²/2。
#let fig61frame(S) = {
  import cetz.draw: *
  rect((-S, -S), (S, S), fill: c.gray-l, stroke: (paint: c.line, thickness: 0.5pt))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-S - 0.15, 0), (S + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -S - 0.15), (0, S + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((S + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, S + 0.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
}
#let fig61a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.55
  fig61frame(S)
  for cc in (0.25, 0.5, 0.75) {
    line((-S, cc * S), (S, cc * S), stroke: (paint: c.red, thickness: 0.9pt))
    line((-S, -cc * S), (S, -cc * S), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  }
  line((-S, 0), (S, 0), stroke: (paint: c.ink, thickness: 1.1pt))
})
#let fig61b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.55
  fig61frame(S)
  for cc in (0.1, 0.25, 0.45) {
    let xm = calc.min(1, calc.sqrt(2 * (1 - cc)))
    curve(t => (t * S, calc.sqrt(cc + t * t / 2) * S), -xm, xm, n: 50, stroke: (paint: c.red, thickness: 0.9pt))
    curve(t => (t * S, -calc.sqrt(cc + t * t / 2) * S), -xm, xm, n: 50, stroke: (paint: c.red, thickness: 0.9pt))
    let zm = calc.sqrt(0.5 - cc)
    curve(t => (calc.sqrt(2 * (t * t + cc)) * S, t * S), -zm, zm, n: 50, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
    curve(t => (-calc.sqrt(2 * (t * t + cc)) * S, t * S), -zm, zm, n: 50, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  }
  let k = 1 / calc.sqrt(2)
  line((-S, -k * S), (S, k * S), stroke: (paint: c.ink, thickness: 1.1pt))
  line((-S, k * S), (S, -k * S), stroke: (paint: c.ink, thickness: 1.1pt))
})
#let fig61 = grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 6pt, align: center,
  fig61a, fig61b,
  lab(size: 8pt)[(a) $l = 1$ の解 $u = r cos theta = z$], lab(size: 8pt)[(b) $l = 2$ の解 $u = r^2 (3 cos^2 theta - 1) \/ 2$],
)

#opener(no: 6, title: [球座標の変数分離], subtitle: [距離・天頂角・方位角の3つの式に分ける])

#goals(time: [70〜90分],
  [球座標のラプラス方程式を $R(r) Theta(theta) Phi(phi)$ の積に分け、$r$・$theta$・$phi$ の3つの常微分方程式と、2つの分離定数を導ける],
  [$r$ の式の解が $r^l$ と $r^(-(l + 1))$ になることと、分離定数を $l(l + 1)$ と書く理由を説明できる],
  [方位角によらない場合に、$x = cos theta$ と置きかえて $theta$ の式を $x$ についての方程式に直し、$l = 0, 1, 2$ の解を確かめられる],
)

#prereq[第5節（極座標の変数分離）、第16巻第6節（曲線座標のラプラシアン）、第17巻第9節（球対称なラプラス方程式）、第18巻第7・8節（多重極展開、一様電場中の導体球）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第18巻第8節では、一様な電場の中の導体球のポテンシャルを、$cos theta$ に比例する形に見当をつけて求めました。

けれども、球の表面の値が $cos theta$ の形でないとき、たとえば上半分と下半分で違う値に保ったとき、どんな形を探せばよいのでしょうか。

第5節の円と同じように、境界が球なら、球座標 $(r, theta, phi)$ で変数分離します。3つの変数を1つずつ分けていくと、見当をつけなくても、使える形がすべて出てきます。

この節でも方位角に $phi$ を使うので、未知の関数（静電ポテンシャルや温度）は $u$ と書きます。

#recall(src: [第5節、第16巻第6節、第17巻第9節、第18巻第7・8節])[
  - 球座標のラプラシアン（第16巻第6節）：$theta$ は $z$ 軸からの角です。これを天頂角（polar~angle）と呼びます。$phi$ は方位角です。
    $ nabla^2 u = 1 / r^2 (partial) / (partial r) (r^2 (partial u) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial u) / (partial theta)) + 1 / (r^2 sin^2 theta) (partial^2 u) / (partial phi^2) $
  - 球対称なラプラス方程式（第17巻第9節）：$r$ だけによる解は $A + B \/ r$ でした。
  - 多重極展開と導体球（第18巻第7・8節）：遠くのポテンシャルの2つめの項（双極子）は、$z$ 軸の向きの双極子なら $cos theta \/ r^2$ に比例しました。3つめの項は、$z$ 軸の上に並んだ電荷なら、次の形に比例しました。
    $ (3 cos^2 theta - 1) / (2 r^3) $
    一様な電場 $E_0 bold(e)_z$ の中に置いた、接地した半径 $a$ の導体球の外のポテンシャルは
    $ -E_0 (r - a^3 / r^2) cos theta $
    でした。第18巻の半径 $R$ を、この節では $a$ と書きます。
  - 極座標の変数分離（第5節）：方位角の式 $dif^2 Phi \/ upright(d) phi^2 = -m^2 Phi$ は、1周でもとに戻る条件から、$m = 0, 1, 2, dots$ で、解は $cos m phi$ と $sin m phi$ でした。
]

#part[3つの式に分ける]

#step(1, [まず、距離を分ける])[
  解を $u = R(r) Y(theta, phi)$ の形で探します。ラプラス方程式に入れて $r^2$ をかけると
  $ Y (dif) / (dif r) (r^2 (dif R) / (dif r)) + R (1 / (sin theta) (partial) / (partial theta) (sin theta (partial Y) / (partial theta)) + 1 / (sin^2 theta) (partial^2 Y) / (partial phi^2)) = 0 $
  です。$R Y$ で割ると、第1項は $r$ だけ、第2項は角だけの関数になります。和が0なので、どちらも定数で、第1項を $lambda$ とおきます。
  $ (dif) / (dif r) (r^2 (dif R) / (dif r)) = lambda R $
]

#pagebreak(weak:true)
#step(2, [$r$ の式の解と、$l(l + 1)$])[
  $R = r^p$ を入れると
  $ r^2 (dif R) / (dif r) = p r^(p + 1), quad (dif) / (dif r) (r^2 (dif R) / (dif r)) = p (p + 1) r^p $
  なので、$p(p + 1) = lambda$ です。この2次方程式 $p^2 + p - lambda = 0$ の2つの根は、和が $-1$ です。1つの根を $l$ と書くと、もう1つは $-(l + 1)$ で、$lambda = l(l + 1)$ です。したがって
  $ R = r^l quad "と" quad R = r^(-(l + 1)) $
  です。分離定数を $l(l + 1)$ と書くのは、こうすると $r$ の解が簡単な形になるからです。$l$ がどんな値になれるかは、次の節で $theta$ の式から決まります。
]

#step(3, [角を、$theta$ と $phi$ に分ける])[
  残りの角の式は
  $ 1 / (sin theta) (partial) / (partial theta) (sin theta (partial Y) / (partial theta)) + 1 / (sin^2 theta) (partial^2 Y) / (partial phi^2) = -l(l + 1) Y $
  です。$Y = Theta(theta) Phi(phi)$ を入れ、$sin^2 theta \/ (Theta Phi)$ をかけると
  $ (sin theta) / Theta (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + l(l + 1) sin^2 theta = -1 / Phi (dif^2 Phi) / (dif phi^2) $
  で、左辺は $theta$ だけ、右辺は $phi$ だけの関数です。右辺の定数は、第5節と同じ理由で $m^2$（$m = 0, 1, 2, dots$）で、$Phi = cos m phi$、$sin m phi$ です。
]

#definition(title: [定義　球座標の変数分離])[
  ラプラス方程式の解を、球座標で $u = R(r) Theta(theta) Phi(phi)$ の形で探し、次の3つの常微分方程式に分けることを、#strong[球座標の変数分離]と呼びます（分離定数は $l(l + 1)$ と $m^2$ で、$m = 0, 1, 2, dots$）。
  $ (dif) / (dif r) (r^2 (dif R) / (dif r)) = l(l + 1) R, quad (dif^2 Phi) / (dif phi^2) = -m^2 Phi $
  $ 1 / (sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + (l(l + 1) - m^2 / (sin^2 theta)) Theta = 0 $
]

#readeq[
  - #strong[意味]：$r$ の式は距離による変わり方、$theta$ と $phi$ の式は向きによる変わり方を決めます。$m$ は方位角の向きに1周するあいだの振動の数です。
  - #strong[符号]：$r^l$ は中心で有限で外ほど大きくなり、$r^(-(l + 1))$ は遠くで0に近づき、中心で限りなく大きくなります。
  - #strong[単位]：$l$ と $m$ は単位のない数です。半径 $a$ の球の問題では、$(r \/ a)^l$、$(a \/ r)^(l + 1)$ と書くと、係数が $u$ と同じ単位になります。
  - #strong[確かめ]：$l = 0$、$m = 0$ では $Theta$、$Phi$ が定数でよく、$R = 1$ と $1 \/ r$ から $u = A + B \/ r$ です。第17巻第9節の球対称な解に戻ります。
]

#part[方位角によらない場合]

#step(4, [$x = cos theta$ と置きかえる])[
  $z$ 軸のまわりに回しても $u$ が変わらないとき、軸対称といいます。このとき $u$ は方位角によらず、$m=0$ です。$theta$ の式は
  $ 1 / (sin theta) (dif) / (dif theta) (sin theta (dif Theta) / (dif theta)) + l(l + 1) Theta = 0 $
  です。ここからは $x=cos theta$ とおきます。この $x$ は直交座標の成分とは区別してください。

  $theta$ が0から $pi$ まで変わるとき、$x$ は1から $-1$ まで変わります。$dif x \/ upright(d) theta = -sin theta$ なので、連鎖律で $dif \/ upright(d) theta = -sin theta thin dif \/ upright(d) x$ です。これを使うと
  $ sin theta (dif Theta) / (dif theta) = -sin^2 theta (dif Theta) / (dif x) = -(1 - x^2) (dif Theta) / (dif x) $
  で、これに左から $(1 \/ sin theta) thin dif \/ upright(d) theta$（$x$ で書くと $-upright(d) \/ upright(d) x$）をはたらかせると
  $ (dif) / (dif x) ((1 - x^2) (dif Theta) / (dif x)) + l(l + 1) Theta = 0 $
  です。左の微分を積の微分で開くと、$x$ での微分を「′」で書いて
  $ (1 - x^2) Theta'' - 2 x Theta' + l(l + 1) Theta = 0 $
  になります。この方程式は、次の節で名前をつけて解きます。
]

#step(5, [小さい $l$ で解を確かめる])[
  - $l = 0$：$Theta = 1$ は、$Theta' = Theta'' = 0$ なので満たします。
  - $l = 1$：$Theta = x$ を入れると、$(1 - x^2) times 0 - 2 x times 1 + 2 x = 0$ です。$u = r cos theta = z$（一様な電場のポテンシャルの形）と、$u = cos theta \/ r^2$（双極子の形）が出ます。第18巻第8節の導体球の解は、この2つの組み合わせでした。
  - $l = 2$：$Theta = x^2 + c$ を入れると、$Theta' = 2 x$、$Theta'' = 2$ から
  $ (1 - x^2) times 2 - 4 x^2 + 6 (x^2 + c) = 2 + 6 c $
  で、$c = -1 \/ 3$ のとき0です。$Theta = x^2 - 1 \/ 3$ は $(3 x^2 - 1) \/ 2$ に比例し、第18巻第7節の、軸の上に並んだ電荷の3つめの項の角の形です。
]

#example("read-12",split:false,title: [$l = 2$ の解を直交座標で見る])[
  $l = 2$ の $r^2$ の解は $u = r^2 (3 cos^2 theta - 1) \/ 2$ です。$r cos theta = z$、$r^2 = x^2 + y^2 + z^2$（この $x$ は直交座標の $x$ で、ステップ4の $cos theta$ ではありません）を使うと
  $ u = (3 z^2 - r^2) / 2 = z^2 - (x^2 + y^2) / 2 $
  です。2回微分すると、$z$ で2、$x$ と $y$ でそれぞれ $-1$ で、和は0です。$u = 0$ になるのは $cos^2 theta = 1 \/ 3$、つまり $theta approx 54.7 degree$ と $125.3 degree$ の円すいの上です。

  $z$ 軸に近い向きでは正、赤道に近い向きでは負になります（図6.1）。
]

#zu("6.1", fig61, [$x z$ 平面での等ポテンシャル線（赤の実線が正、青の破線が負、黒の太線が0）。(a) $l = 1$ の解は、$z$ 軸の向きに一様に変わる。(b) $l = 2$ の解は、$z$ 軸から $54.7 degree$ の円すい（太線）を境に符号が変わる。])

#misread[
  「$z^2 = r^2 cos^2 theta$ も、$l = 2$ の解」は誤りです。$nabla^2 (z^2) = 2 != 0$ です。方位角によらず、$z$ 軸の上でも有限な形で $r^2$ をかけた解になれるのは、角の部分が $theta$ の式を満たす $(3 cos^2 theta - 1) \/ 2$ の定数倍のときだけです（第7節）。

  $l = 1$ では $r cos theta$ が解なので、$r^l cos^l theta$ がいつも解だと思いがちですが、それは $l = 0, 1$ だけの話です。
]

#stuck[
  #qa(
    [球座標では、なぜ先に $r$ を分けるのですか。],
    [ラプラシアンに $r^2$ をかけると、$r$ を含む部分と、角だけを含む部分に、きれいに分かれるからです。角の部分は、半径によらない「向きの関数」で、どの半径の球面の上でも同じ形の方程式を満たします。],
  )
  #qa(
    [$l(l + 1)$ の $l$ は整数でなければいけないのですか。],
    [軸対称で両極でも有限な0でない解には、0以上の整数を使います。この節では、$lambda = l(l + 1)$ と書いただけで、$l$ の値はまだ決めていません。次の節で、$theta$ の式の解が $z$ 軸の上（$x = plus.minus 1$）でも有限であるためには、$l = 0, 1, 2, dots$ でなければならないことがわかります。],
  )
]

#summary[球座標で分けると、$r$ の解は $r^l$ と $r^(-(l + 1))$、方位角の解は $cos m phi$ と $sin m phi$ です。\ 軸対称なら、角の式は $x = cos theta$ で $(1 - x^2) Theta'' - 2 x Theta' + l(l + 1) Theta = 0$ になります。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  球座標 $(r,theta,phi)$ で $z=r cos theta$ です。軸対称な解の距離の因子は $r^l$ と $r^(-l-1)$ です。
  $r = sqrt(x^2 + y^2 + z^2)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$r != 0$ で $nabla^2 (1 \/ r) = 0$ であることを使って、$z \/ r^3$ もラプラス方程式を満たすことを示しなさい。$z \/ r^3 = -(partial \/ partial z)(1 \/ r)$ に注意しなさい。],
    [(2)　$z \/ r^3$ を球座標で書き、$l = 1$ のどの解にあたるかを答えなさい。],
  )
]

#exercise("s6.2", [6.2])[
  球座標で $x=cos theta$ とおきます。軸対称で $l=3$ のとき、角の式は $(1-x^2)Theta''-2x Theta'+12 Theta=0$ です。(2) では $x$ を直交座標の成分に戻します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$Theta = x^3 + c x$ の形の解を探し、$c$ を求めなさい。],
    [(2)　$r^3 Theta$ を直交座標で書き、ラプラス方程式を満たすことを確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  球の中心を原点とし、球座標の天頂角 $theta$ を $+z$ 軸から測ります。方位角を $phi$ とします。静電ポテンシャル $u$ は中心で有限です。角の式は $(sin theta thin Theta')' \/ sin theta+(l(l+1)-m^2 \/ sin^2 theta)Theta=0$ です。
  半径 $a$ の球面の上で、$u = V_0 (3 cos^2 theta - 1) \/ 2$ です。球の中と外に電荷はなく、遠くでは $u -> 0$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球の中の解と、球の外の解を、それぞれ $r^l$ と $r^(-(l + 1))$ の形から選んで求めなさい。],
    [(2)　(1) で、中で $r^(-3)$ を、外で $r^2$ を使わない理由を説明しなさい。],
    [(3)　球面の上の値が $V_0 sin^2 theta cos 2 phi$ なら、中の解は $r^2 sin^2 theta cos 2 phi$ に比例します。$l$ と $m$ を答え、$Theta = sin^2 theta$ が上の $theta$ の式を満たすことを確かめなさい。],
  )
]

#deepdive[
  方位角による $m != 0$ の場合の $theta$ の式の解は、ルジャンドル陪関数と呼ばれ、方位角の部分と合わせた角の関数は球面調和関数と呼ばれます（第27巻第1節「球面調和関数」）。

  量子力学では、角の部分の方程式が角運動量の2乗の固有値の方程式になり、$l(l + 1)$ に $ℏ^2$ をかけたものが角運動量の2乗の値になります（第41巻第4節「軌道角運動量の固有関数」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([球座標のラプラス方程式を3つの常微分方程式に分け、分離定数の意味を説明できる], [ステップ1・3、定義、式を読む、手が止まりやすいところ、確認問題6.3(3)]),
  ([$r$ の式の解が $r^l$ と $r^(-(l + 1))$ になることと、$l(l + 1)$ と書く理由を説明できる], [ステップ2、確認問題6.1・6.3]),
  ([軸対称な場合に $x = cos theta$ で $theta$ の式を書き直し、$l = 0, 1, 2$ の解を確かめられる], [ステップ4・5、#study-ref("read-12")[解説例「$l = 2$ の解を直交座標で見る」]、図6.1、よくある誤解、確認問題6.2・6.3]),
)

#nextsec([第7節　ルジャンドル多項式])[
  $l = 0, 1, 2, 3$ では、多項式の解が見つかりました。次の節では、$theta$ の式をべき級数で解き、一般の $l$ の解と、$l$ が整数でなければならない理由を調べます。
]
]
