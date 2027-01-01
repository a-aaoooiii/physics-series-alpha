#import "/template/companion.typ": *

#solution([9], level: "kihon", title: [ケーブルを伝わる信号を、場として書く], aim: [場の変数を選び、ラグランジアン密度の項を読んで、弦で知っている結果を別の現象へそのまま移すこと。], fuda: "31-8, 20-5", back: [第31巻第8節の場のオイラー-ラグランジュ方程式とエネルギーの流れ、第20巻第5節の自己インダクタンス])[
  #plan[$Q$ の意味から、$I$ と $lambda$ を $Q$ の微分で書きます。すると、$cal(L)$ の2つの項が何のエネルギーかが読めます。あとは、弦と同じ形の式なので、文字を置きかえるだけで、速さもエネルギーの流れも求まります。]
  #solve[
    #strong[(1)]　電流は、点 $x$ を1秒に右へ通りぬける電荷です。$Q$ は通りぬけた電荷の合計なので、その時間あたりの増え方 $Q_t$ が電流です。

    $x$ と $x + Delta x$ のあいだには、左の端から $Q(x, t)$ が入り、右の端から $Q(x + Delta x, t)$ が出ました。はじめは電荷がなかったので、いまたまっている電荷は
    $ lambda Delta x = Q(x, t) - Q(x + Delta x, t) approx -Q_x Delta x $
    です。$Delta x -> 0$ として $lambda = -Q_x$ です。先のほうへ行くほど $Q$ が減っていれば、その差の分が途中にたまっています。

    この2つを連続の式に入れると、偏微分の順序は交換できるので
    $ (partial lambda) / (partial t) + (partial I) / (partial x) = -(partial^2 Q) / (partial t partial x) + (partial^2 Q) / (partial x partial t) = 0 $
    です。$Q$ を変数に選べば、電荷の保存は、はじめから満たされています。

    $cal(L)$ の1つ目の項は $ell_1 I^2 \/ 2$ で、長さあたりの磁場のエネルギーです。2つ目は $lambda^2 \/ (2 c_1)$ に負号がついたもので、長さあたりの電場のエネルギーです。
    #kotae[$Q_t$ は1秒に通る電荷、$-Q_x$ は入った電荷と出た電荷の差。連続の式は微分の順序の交換で成り立つ。\ 1つ目は磁場のエネルギー、2つ目（負号を除く）は電場のエネルギー。]

    #strong[(2)]　$cal(L)$ は $Q$ そのものを含まないので、3つ目の項は0です。ほかの2つは
    $ (partial cal(L)) / (partial Q_t) = ell_1 Q_t, quad (partial cal(L)) / (partial Q_x) = -Q_x / c_1 $
    です。方程式に入れると
    $ ell_1 (partial^2 Q) / (partial t^2) - 1 / c_1 (partial^2 Q) / (partial x^2) = 0, quad "つまり" quad (partial^2 Q) / (partial t^2) = 1 / (ell_1 c_1) (partial^2 Q) / (partial x^2) $
    で、波動方程式です。信号の速さは $v = 1 \/ sqrt(ell_1 c_1)$ です。

    数を入れると、$ell_1 c_1$ の平方根は
    $ sqrt(2.5 times 10^(-7) times 1.0 times 10^(-10)) = sqrt(25 times 10^(-18)) = 5.0 times 10^(-9) $
    で、単位は s/m です。これは 1 m あたりの時間なので、100 m では $5.0 times 10^(-7)$~s かかります。速さは $2.0 times 10^8$~m/s です。

    真空の同軸ケーブルでは、$ln(b \/ a)$ と $2 pi$ が打ち消しあって $ell_1 c_1 = mu_0 epsilon_0$ となり
    $ v = 1 / sqrt(mu_0 epsilon_0) = c $
    です。導体の太さによりません。
    #kotae[$v = 1 \/ sqrt(ell_1 c_1)$。100 m に $5.0 times 10^(-7)$~s（速さ $2.0 times 10^8$~m/s）。\ 真空の同軸ケーブルでは、半径によらず光の速さ $c$。]

    #strong[(3)]　(2) の微分を使うと
    $ Q_t (partial cal(L)) / (partial Q_x) = Q_t times (-Q_x / c_1) = I times lambda / c_1 $
    で、電流と電圧の積です。電流が電圧の高いほうの導体を右へ流れると、エネルギーが右へ運ばれます。

    2つのラグランジアン密度は、$u$ を $Q$ に、$rho$ を $ell_1$ に、$S$ を $1 \/ c_1$ に置きかえると同じ式になります。残りも、この置きかえで決まります。
    #align(center, table(
      columns: (auto, auto), align: left + horizon, inset: (x: 9pt, y: 4.5pt), stroke: 0.5pt + c.line,
      table.header([弦], [ケーブル]),
      [横のずれ $u$], [通りぬけた電荷 $Q$],
      [線密度 $rho$], [長さあたりの自己インダクタンス $ell_1$],
      [張力 $S$], [長さあたりの静電容量の逆数 $1 \/ c_1$],
      [横の速さ $u_t$], [電流 $I = Q_t$],
      [横向きの力 $-S u_x$], [電圧 $lambda \/ c_1 = -Q_x \/ c_1$],
    ))
    弦のエネルギーの流れは「力と速さの積」で、ケーブルでは、それが「電圧と電流の積」になります。
    #kotae[$Q_t partial cal(L) \/ partial Q_x = I lambda \/ c_1$ で、電流と電圧の積。対応は表のとおり。]
  ]
  #verify(
    unit: [H = V·s/A、F = A·s/V なので、$ell_1 c_1$ の単位は s²/m² です。$1 \/ sqrt(ell_1 c_1)$ は m/s で、速さの単位になります。],
    number: [右へ進む信号 $Q = f(x - v t)$ では、$I = -v f'$、$lambda = -f'$ なので、$I = v lambda$ です。電荷の密度 $lambda$ が速さ $v$ で運ばれるときの電流と同じで、もっともな形です。このとき、磁場のエネルギー $ell_1 v^2 lambda^2 \/ 2$ は、$ell_1 v^2 = 1 \/ c_1$ から、電場のエネルギー $lambda^2 \/ (2 c_1)$ に等しくなります。],
  )
  #pitfall[
    #slip([$lambda = +Q_x$ とする], [$Q_x > 0$ は、右の端から出た電荷のほうが多いことです。その区間の電荷は減っています。], [連続の式の左辺が $2 partial^2 Q \/ (partial t partial x)$ となり、0になりません。])
    #slip([エネルギーの密度と同じだと思って、$cal(L)$ の2つの項を足す], [ラグランジアン密度は、2つのエネルギーの差です。], [方程式が $ell_1 partial^2 Q \/ partial t^2 = -(1 \/ c_1) partial^2 Q \/ partial x^2$ となります。$Q = sin(k x - omega t)$ を入れると $omega^2 = -k^2 \/ (ell_1 c_1)$ で、負になってしまい、進む波がありません。])
  ]
  #further[右へ進む信号では、電圧と電流の比が $sqrt(ell_1 \/ c_1)$ という決まった値になります。(2) の数では 50 $Omega$ です。ケーブルの端に同じ 50 $Omega$ の抵抗をつなぐと、端でも電圧と電流の比が合うので、信号ははね返らず、エネルギーはすべて抵抗で使われます。]
]
