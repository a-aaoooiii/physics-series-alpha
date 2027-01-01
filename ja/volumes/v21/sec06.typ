#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

#opener(no: 6, title: [ポテンシャルで書く], subtitle: [方程式の半分を自動的に満たす $phi$ と $bold(A)$ で、残りを書きかえる])

#goals(time: [70〜90分],
  [磁場の発散が0であることとファラデーの法則から、時間とともに変わる場でも $bold(B) = op("rot") bold(A)$、$bold(E) = -nabla phi - partial bold(A) \/ partial t$ と書けること（#strong[時間変化する場のポテンシャル]）を示し、このように書けば2つの法則が自動的に満たされることを説明できる],
  [残りの2つの法則（ガウスの法則とアンペール-マクスウェルの法則）を、$phi$ と $bold(A)$ の方程式に書きかえられる],
  [一様に変わる磁場や止まった点電荷の場をポテンシャルで表し、電場と磁場を求め直せる。同じ場を表すポテンシャルが1つでないことを、例で示せる],
)

#prereq[第3節（マクスウェル方程式）、第16巻第4・7節（渦なしの場と湧き出しなしの場、ベクトル解析の公式）、第17巻第7・9節（静電ポテンシャル、ポアソン方程式）、第19巻第9節（ベクトルポテンシャルのポアソン方程式）、第20巻第3節（誘導電場とベクトルポテンシャル）、第11巻第10節（3次元の波動方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

静電場では、電場を1つの関数 $phi$ の勾配 $bold(E) = -nabla phi$ で表し、3つの成分の代わりに1つの関数を求めれば済みました。

静磁場では、磁場をベクトルポテンシャルの回転 $bold(B) = op("rot") bold(A)$ で表しました。第20巻では、電荷のない場所の誘導電場が $bold(E) = -partial bold(A) \/ partial t$ と書けることも見ました。

この節では、時間とともに自由に変わる場でも、電場と磁場を2つのポテンシャル $phi$、$bold(A)$ で表せることを示し、マクスウェル方程式をポテンシャルの方程式に書きかえます。

こう書くと、4つの式のうち2つは自動的に満たされ、残りの2つの式の中に、第3節で見た速さ $1 \/ sqrt(mu_0 epsilon_0)$ が、波の方程式の形で現れます。

#recall(src: [第11巻第10節、第16巻第4・7節、第17巻第7・9節、第19巻第9節、第20巻第3節])[
  - 渦なしの場と湧き出しなしの場（第16巻第4節）：空間全体で $op("rot") bold(F) = bold(0)$ なら $bold(F) = -nabla phi$ と書け、$op("div") bold(F) = 0$ なら $bold(F) = op("rot") bold(A)$ と書けます。反対に、どんな $phi$ でも $op("rot") (nabla phi) = bold(0)$、どんな $bold(A)$ でも $op("div") (op("rot") bold(A)) = 0$ です。
  - 静電ポテンシャルとポアソン方程式（第17巻第7・9節）：静電場は $bold(E) = -nabla phi$ で、$nabla^2 phi = -rho \/ epsilon_0$ です。点電荷 $q$ では $phi = q \/ (4 pi epsilon_0 r)$ でした。
  - ベクトルポテンシャルのポアソン方程式（第19巻第9節）：定常電流の磁場は $bold(B) = op("rot") bold(A)$ で、$op("div") bold(A) = 0$ を満たす $bold(A)$ をとると $nabla^2 bold(A) = -mu_0 bold(J)$ です。
  - 誘導電場（第20巻第3節）：ファラデーの法則に $bold(B) = op("rot") bold(A)$ を代入すると $op("rot") (bold(E) + partial bold(A) \/ partial t) = bold(0)$ となり、$bold(E) = -nabla phi - partial bold(A) \/ partial t$ と書けました。長いソレノイドの中の一様な磁場 $B(t)$ では、中の点の電場は軸を囲む向きに $E_phi = -(s \/ 2) upright(d) B \/ upright(d) t$ でした。
  - ベクトル解析の公式（第16巻第7節）：$op("rot") (op("rot") bold(A)) = nabla (op("div") bold(A)) - nabla^2 bold(A)$ です（$nabla^2 bold(A)$ は、成分ごとにラプラシアンをとったもの）。
  - 3次元の波動方程式（第11巻第10節）：$nabla^2 u - (1 \/ v^2) partial^2 u \/ partial t^2 = 0$ は、速さ $v$ で伝わる波を表します。
]

#part[2つの法則を自動的に満たす]

#step(1, [磁場をベクトルポテンシャルで書く])[
  マクスウェル方程式の $op("div") bold(B) = 0$ は、各時刻に空間全体で成り立ちます。湧き出しなしの場は回転の形に書けるので、各時刻に
  $ bold(B) = op("rot") bold(A) $
  となるベクトル場 $bold(A)(bold(r), t)$ があります。
]

#step(2, [電場をポテンシャルで書く])[
  ファラデーの法則に $bold(B) = op("rot") bold(A)$ を代入し、$t$ での微分と回転の順序を入れかえると
  $ op("rot") bold(E) = -(partial) / (partial t) op("rot") bold(A) = -op("rot") (partial bold(A)) / (partial t), quad "つまり" quad op("rot") (bold(E) + (partial bold(A)) / (partial t)) = bold(0) $
  です。空間全体で渦なしの場は勾配の形に書けるので、ある関数 $phi(bold(r), t)$ を使って
  $ bold(E) + (partial bold(A)) / (partial t) = -nabla phi $
  と書けます。
]

#definition(title: [定義　時間変化する場のポテンシャル])[
  電場と磁場を
  $ bold(E) = -nabla phi - (partial bold(A)) / (partial t), quad bold(B) = op("rot") bold(A) $
  と表す関数 $phi(bold(r), t)$ をスカラーポテンシャル（scalar potential）、ベクトル場 $bold(A)(bold(r), t)$ をベクトルポテンシャルと呼びます。

  2つを合わせて、#strong[時間変化する場のポテンシャル]と呼ぶことにします。何も時間とともに変わらなければ、$phi$ は静電ポテンシャル、$bold(A)$ は第19巻のベクトルポテンシャルです。
]

#step(3, [反対向きの確かめ])[
  反対に、どんな $phi$ と $bold(A)$ をとっても、上の式で作った $bold(E)$ と $bold(B)$ は
  $ op("div") bold(B) = op("div") (op("rot") bold(A)) = 0, quad op("rot") bold(E) = -op("rot") (nabla phi) - (partial) / (partial t) op("rot") bold(A) = -(partial bold(B)) / (partial t) $
  を満たします。マクスウェル方程式のうち、電荷や電流の入っていない2つの式は、ポテンシャルで書いた時点で、自動的に満たされます。
]

#part[残りの2つの法則]

#step(4, [ガウスの法則])[
  $op("div") bold(E) = rho \/ epsilon_0$ に代入すると、$op("div") (nabla phi) = nabla^2 phi$ なので
  $ nabla^2 phi + (partial) / (partial t) op("div") bold(A) = -rho / epsilon_0 $
  です。
]

#step(5, [アンペール-マクスウェルの法則])[
  アンペール-マクスウェルの法則の左辺 $op("rot") (op("rot") bold(A))$ にベクトル解析の公式を使い、右辺の $bold(E)$ にポテンシャルの式を代入すると
  $ nabla (op("div") bold(A)) - nabla^2 bold(A) = mu_0 bold(J) - mu_0 epsilon_0 nabla (partial phi) / (partial t) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) $
  です。$mu_0 bold(J)$ のほかの項を左辺に移して $nabla$ のつく項をまとめ、全体の符号を変えると
  $ nabla^2 bold(A) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) - nabla (op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t)) = -mu_0 bold(J) $
  となります。
]

#theorem(title: [定理　ポテンシャルで書いたマクスウェル方程式])[
  $bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$ とすると、マクスウェル方程式は、次の2つの式と同じことです。
  $ nabla^2 phi + (partial) / (partial t) op("div") bold(A) = -rho / epsilon_0 $
  $ nabla^2 bold(A) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) - nabla (op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t)) = -mu_0 bold(J) $
]

#readeq[
  - #strong[意味]：電荷と電流から、$bold(E)$ と $bold(B)$ の代わりに $phi$ と $bold(A)$ を求める式です。
  - #strong[符号]：電場は、$phi$ が下がる向き（$-nabla phi$）と、$bold(A)$ が増えていく向きと逆の向き（$-partial bold(A) \/ partial t$）を合わせた向きです。
  - #strong[単位]：$bold(A)$ は T·m（$= "V·s/m"$）、$phi$ は V で、$partial bold(A) \/ partial t$ は電場と同じ V/m です。1つめの式の各項は V/m²、2つめの式の各項は T/m です。
  - #strong[数える]：未知の関数は、$bold(E)$ と $bold(B)$ の6つから、$phi$ と $bold(A)$ の4つに減りました。式も、成分で数えて $1 + 3 = 4$ つです。
  - #strong[確かめ]：何も時間とともに変わらなければ、1つめの式は $nabla^2 phi = -rho \/ epsilon_0$（ポアソン方程式）、2つめの式は $op("div") bold(A) = 0$ ととると $nabla^2 bold(A) = -mu_0 bold(J)$ で、第17巻と第19巻の式に戻ります。
  - #strong[見通し]：2つめの式の最初の2つの項 $nabla^2 bold(A) - mu_0 epsilon_0 partial^2 bold(A) \/ partial t^2$ は、速さ $1 \/ sqrt(mu_0 epsilon_0)$ の3次元の波動方程式の形です。最後の項が、$phi$ と $bold(A)$ をからみ合わせています。第7節で、ポテンシャルの選び方に残っている自由度を使うと、この項を0にできて、$phi$ と $bold(A)$ がどちらも、源のある波動方程式に従うことを見ます。
]

#part[ポテンシャルで表した場の例]

#example("read-12",title: [一様に変わる磁場])[
  長いソレノイドの中のように、磁場が $bold(B) = (0, 0, B(t))$ と一様で、電荷も電流もない場所を考えます。
  $ phi = 0, quad bold(A) = (B(t)) / 2 (-y, x, 0) $
  とします。$op("rot") bold(A)$ の $x$、$y$ 成分は0で、$z$ 成分は
  $ (partial A_y) / (partial x) - (partial A_x) / (partial y) = B / 2 (1 + 1) = B $
  なので、$bold(B) = op("rot") bold(A)$ です。電場は
  $ bold(E) = -(partial bold(A)) / (partial t) = -1 / 2 (upright(d) B) / (upright(d) t) (-y, x, 0) $
  です。ベクトル $(-y, x, 0)$ は、軸を囲む向きで、大きさは軸からの距離 $s$ です。したがって、電場は軸を囲む向きに $E_phi = -(s \/ 2) upright(d) B \/ upright(d) t$ で、第20巻の結果と一致します。

  ポテンシャルの方程式も確かめます。$op("div") bold(A) = 0$、$phi = 0$ なので、1つめの式は $0 = 0$ です。$bold(A)$ の成分は $x$、$y$ の1次式なので $nabla^2 bold(A) = bold(0)$ で、2つめの式は
  $ -mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) = -(mu_0 epsilon_0) / 2 (upright(d)^2 B) / (upright(d) t^2) (-y, x, 0) = bold(0) $
  となります。これが成り立つのは、$upright(d)^2 B \/ upright(d) t^2 = 0$、つまり磁場が一定の割合で変わるときだけです。第3節確認問題3.2で見たとおり、磁場の増え方が変わるときは、一様な磁場という仮定に、$mu_0 epsilon_0$ のかかった小さな補正が要ります。
]

#example("read-13",title: [止まった点電荷])[
  原点に止まった点電荷 $q$ の場は
  $ phi = q / (4 pi epsilon_0 r), quad bold(A) = bold(0) $
  で表せます。$bold(E) = -nabla phi = q hat(bold(r)) \/ (4 pi epsilon_0 r^2)$、$bold(B) = bold(0)$ です。$op("div") bold(A) = 0$ で何も時間によらないので、1つめの式は $nabla^2 phi = -rho \/ epsilon_0$ となり、点電荷のポアソン方程式です。2つめの式は $0 = 0$ です。
]

#misread[
  「電場と磁場が決まれば、ポテンシャル $phi$ と $bold(A)$ も1つに決まる」は誤りです。たとえば、一様な電場 $bold(E) = (E_0, 0, 0)$、$bold(B) = bold(0)$ は、$phi = -E_0 x$、$bold(A) = bold(0)$ でも、$phi = 0$、$bold(A) = (-E_0 t, 0, 0)$ でも表せます。

  後者では、$bold(E) = -partial bold(A) \/ partial t = (E_0, 0, 0)$、$bold(B) = op("rot") bold(A) = bold(0)$ です。同じ場を表すポテンシャルの選び方の自由度は、次の第7節で調べます。
]

#stuck[
  #qa(
    [電場と磁場が直接測れるのに、なぜわざわざポテンシャルを使うのですか。],
    [3つの理由があります。1つめは、未知の関数が6つから4つに減り、マクスウェル方程式の半分が自動的に満たされることです。2つめは、第7節で見るように、ポテンシャルの方程式が、速さ $c$ の波動方程式という、よく知っている形にまとまることです。3つめは、物理の基本法則の多くが、ポテンシャルを使うと簡単に書けることです（深追い注意）。],
  )
]

#summary[ポテンシャル $phi$ と $bold(A)$ で場を書くと、法則の2つは自動的に満たされます。\ 残りの2つの法則は、$phi$ と $bold(A)$ の2つの方程式になります。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  $phi = 0$、$bold(A) = (0, A_0 sin (k x - omega t), 0)$（$A_0>0$、$k>0$、$omega>0$ は定数）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電場と磁場を求め、$op("div") bold(B) = 0$ とファラデーの法則を満たすことを確かめなさい。],
    [(2)　電荷も電流もない場所で、このポテンシャルがポテンシャルの方程式を満たすための、$omega$ と $k$ の関係を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  正の $z$ 方向に流れる長い直線電流 $I>0$ がつくる磁場を、導線の外で考えます。軸からの距離を $s>0$ とすると、磁場は軸を囲む向きに $mu_0 I \/ (2 pi s)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) = (0, 0, -(mu_0 I \/ (2 pi)) ln (s \/ s_0))$（$s_0>0$ は基準の距離）が、この磁場を表すことを確かめなさい。$bold(A)$ は $s$ だけの関数で $z$ の向きなので、$op("rot") bold(A)$ は軸を囲む向きで、その成分は $-partial A_z \/ partial s$ になることを使いなさい。],
    [(2)　電流を $I(t)$ とし、変位電流の影響を無視できるほどゆっくり変えます。$phi = 0$ のまま (1) の $bold(A)$ を使い、軸から距離 $s_1$ と $s_2$（$0<s_1<s_2$）の2点の電場の $z$ 成分の差 $E_z (s_2) - E_z (s_1)$ を求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  ポテンシャルの方程式の1つめの式の両辺の $t$ での微分と、2つめの式の両辺の発散を組み合わせると、電荷の保存 $partial rho \/ partial t + op("div") bold(J) = 0$ が出ることを示しなさい。
]

#deepdive[
  第20巻第3節「ファラデーの法則の微分形」の深追い注意で、場が速く変わるときは、電場と磁場はその時刻の電荷と電流だけでは決まらず、少し前の時刻の電荷と電流で決まる、と述べました。

  その理由が、この節の2つめの式に現れた波動方程式の形です。第7節で選ぶローレンツゲージでは、$phi$ と $bold(A)$ が速さ $c$ の波動方程式に従い、ある点の電荷や電流の変化は、光の速さで伝わって遠くのポテンシャルを変えます。

  その解（遅延ポテンシャル）は、第28巻第1節「遅延ポテンシャル」で求めます。

  電磁場の中の粒子のラグランジアン（第31巻第7節「荷電粒子のラグランジアン」）や、磁場の中の量子力学（第41巻第9節「磁場中の荷電粒子」）には、$phi$ と $bold(A)$ が直接現れます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時間変化する場でも、$bold(E)$ と $bold(B)$ をポテンシャルで書けることを示し、2つの法則が自動的に満たされることを説明できる], [ステップ1〜3、定義、確認問題6.1]),
  ([残りの2つの法則を、$phi$ と $bold(A)$ の方程式に書きかえられる], [ステップ4・5、定理、式を読む、確認問題6.3]),
  ([一様に変わる磁場や止まった点電荷の場をポテンシャルで表し、同じ場を表すポテンシャルが1つでないことを示せる], [#study-ref("read-12")[解説例「一様に変わる磁場」]、#study-ref("read-13")[解説例「止まった点電荷」]、よくある誤解、手が止まりやすいところ、確認問題6.1・6.2]),
)

#nextsec([第7節　ゲージ変換])[
  同じ電場と磁場を表すポテンシャルは、いくつもあります。次の節では、その選び方の自由度（ゲージ変換）を調べ、それを使ってポテンシャルの方程式を簡単な形にします。
]
]
