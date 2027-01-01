#import "/template/companion.typ": *

#solution([9], level: "kihon", title: [$H = Omega L_z$ という「運動」], aim: [角運動量をハミルトニアンにした正準方程式とポアソン括弧から回転を読みとり、「時間の進みは、$H$ が生み出す変換」という見方を使えること。], fuda: "14-9, 14-4", back: [第9節の生成子と角運動量のポアソン括弧、第4節の「量の時間変化」の定理])[
  #plan[(1) は、$H = Omega (x p_y - y p_x)$ を6つの変数で偏微分して並べるだけです。出てきた式を、円の上を回る点の式と比べます。(2) は、$dot(f) = {f, H}$ に $f = L_x$ などを入れ、$Omega$ を外に出して、与えられた括弧を使います。符号は、反対称性 ${f, g} = -{g, f}$ に注意します。(3) は、短い時間 $dif t$ のあいだの変わり方を、$delta f = epsilon {f, G}$ と見比べます。]
  #solve[
    #strong[(1)]　$H = Omega (x p_y - y p_x)$ を偏微分して、正準方程式に入れます。位置の成分は
    $ dot(x) = (partial H) / (partial p_x) = -Omega y, quad dot(y) = (partial H) / (partial p_y) = Omega x, quad dot(z) = (partial H) / (partial p_z) = 0 $
    で、運動量の成分は次のとおりです。
    $ dot(p)_x = -(partial H) / (partial x) = -Omega p_y, quad dot(p)_y = -(partial H) / (partial y) = Omega p_x, quad dot(p)_z = -(partial H) / (partial z) = 0 $

    $z$ 軸から $s$ だけ離れた点が角速度 $Omega$ で回る運動は、時刻0の方位角を $phi_0$ として、次の式で書けます。
    $ x = s cos(Omega t + phi_0), quad y = s sin(Omega t + phi_0) $
    時刻で微分すると
    $ dot(x) = -Omega s sin(Omega t + phi_0) = -Omega y, quad dot(y) = Omega s cos(Omega t + phi_0) = Omega x $
    で、上の式を満たします。$s$ と $phi_0$ を選べば、どんなはじめの位置にも合わせられます。$z$ は一定です。はじめの状態から出発する運動はただ1つなので、これが $bold(r)$ の動きです。

    $bold(p)$ の式は、$x$、$y$、$z$ を $p_x$、$p_y$、$p_z$ に置きかえたものと同じ形です。だから、$bold(p)$ も、$p_z$ を保ったまま、$z$ 軸のまわりを同じ角速度で回ります。
    #kotae[$dot(x) = -Omega y$、$dot(y) = Omega x$、$dot(z) = 0$、$dot(p)_x = -Omega p_y$、$dot(p)_y = Omega p_x$、$dot(p)_z = 0$。\ $bold(r)$ も $bold(p)$ も、$z$ 軸のまわりを角速度 $Omega$ で回る。]

    #strong[(2)]　$dot(L)_x = {L_x, Omega L_z} = Omega {L_x, L_z}$ です。与えられているのは ${L_z, L_x} = L_y$ なので、順を入れかえると、符号が変わります。
    $ dot(L)_x = -Omega {L_z, L_x} = -Omega L_y $
    $dot(L)_y$ は、${L_y, L_z} = L_x$ をそのまま使えます。$dot(L)_z$ は、同じものどうしの括弧なので0です。
    $ dot(L)_y = Omega {L_y, L_z} = Omega L_x, quad dot(L)_z = Omega {L_z, L_z} = 0 $

    大きさの2乗 $L_x^2 + L_y^2 + L_z^2$ を時刻で微分します。
    $ 2 L_x dot(L)_x + 2 L_y dot(L)_y + 2 L_z dot(L)_z = -2 Omega L_x L_y + 2 Omega L_y L_x + 0 = 0 $
    したがって、$bold(L)$ の大きさは一定です。
    #kotae[$dot(L)_x = -Omega L_y$、$dot(L)_y = Omega L_x$、$dot(L)_z = 0$。$abs(bold(L))^2$ の時間微分が0なので、大きさは一定。]

    #strong[(3)]　短い時間 $dif t$ のあいだに、どんな量 $f$ も、$dot(f) dif t = {f, H} dif t = Omega dif t {f, L_z}$ だけ変わります。これは、$L_z$ が生み出す変換 $delta f = epsilon {f, L_z}$ で、$epsilon = Omega dif t$ としたものです。$L_z$ が生み出すのは、$z$ 軸のまわりの角 $epsilon$ の回転です。

    つまり、時間 $dif t$ が進むごとに、$bold(r)$ も $bold(p)$ も、$z$ 軸のまわりに角 $Omega dif t$ だけ回ります。$bold(r)$ と $bold(p)$ から作ったベクトル $bold(L) = bold(r) times bold(p)$ も、いっしょに同じ角だけ回ります。だから、3つのベクトルは、同じ形の式に従います。
    #kotae[$H = Omega L_z$ の時間の進みは、$L_z$ が生み出す「$z$ 軸のまわりの角 $Omega dif t$ の回転」。\ $bold(r)$、$bold(p)$ と、それから作った $bold(L)$ が、いっしょに回るから。]
  ]
  #verify(
    unit: [$Omega L_z$ は、1/s に J·s をかけて J になり、エネルギーの単位です。],
    limit: [$Omega -> 0$ とすると $H = 0$ で、何も動きません。答えの式も、すべての時間微分が0になり、合います。],
    number: [90°回したとき（$Omega t = pi \/ 2$）で試します。はじめ $bold(r) = (1, 0, 0)$、$bold(p) = (0, 0, 1)$ なら、$bold(L) = (0, -1, 0)$ です。回したあとは $bold(r) = (0, 1, 0)$、$bold(p) = (0, 0, 1)$ で、$bold(L) = (1, 0, 0)$ です。$(0, -1, 0)$ を $z$ 軸のまわりに90°回したものと同じです。],
  )
  #pitfall[
    #slip([${L_x, L_z} = L_y$ として、$dot(L)_x = Omega L_y$ とする], [正の符号になるのは、$x$、$y$、$z$、$x$ の順に並べた ${L_z, L_x} = L_y$ です。逆の順では $-L_y$ です。], [$bold(L)$ の大きさの2乗の時間微分が $4 Omega L_x L_y$ になり、0になりません。大きさが一定であることを示せないので、気づけます。])
    #slip([$bold(p) = m dot(bold(r))$ を使って、$p_x = -m Omega y$ とする], [$bold(p) = m dot(bold(r))$ は、$H$ に $p^2 \/ (2 m)$ があるときの正準方程式から出る関係です。ここでの $dot(bold(r))$ は、$bold(p)$ を含みません。], [はじめの $bold(p)$ は、$bold(r)$ と関係なく、自由に選べます。上の確かめの $bold(p) = (0, 0, 1)$ では、$bold(r)$ は $z$ の向きに動かないのに、$p_z$ は0ではありません。])
  ]
  #further[$z$ 軸のまわりに角速度 $Omega$ で回る座標に移ると、ハミルトニアンに $-Omega L_z$ の項が現れます。符号が逆なのは、回る人からは、景色が逆の向きに回って見えるからです。磁場の中のスピンのハミルトニアンも、スピンの成分に定数をかけた、この問題と同じ形です。スピンの向きは、磁場のまわりを一定の速さで回ります（第42巻第3節「磁場中のスピン」）。]
]
