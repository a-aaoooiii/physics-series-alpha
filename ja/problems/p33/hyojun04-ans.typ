#import "/template/companion.typ": *

#solution([4], level: "hyojun", title: [音の速さから、測りにくい2つの量を出す], aim: [運動方程式に断熱圧縮率を組み合わせて、音の速さを導くこと。測りやすい量から、等温圧縮率と定積熱容量を計算すること。], fuda: "33-4, 11-1", back: [第4節の応答係数と、$kappa_S = kappa_T \/ gamma$、第11巻第1節の波動方程式])[
  #plan[
    薄い層を押し縮めるのは、両側の圧力です。圧力の変化と、層の縮み方を結ぶのが圧縮率、層の動きを決めるのが運動方程式です。この2つから圧力を消すと、ずれ $u$ だけの式になります。

    (2) は、「断熱で押すと温度が上がり、その分だけふくらんで、縮み方が減る」という見方を、そのまま式にします。(3) は、音の速さから $kappa_S$、(2) から $kappa_T$、2つの比から $C_V$ の順です。
  ]
  #solve[
    #strong[(1)]　管の断面積を $A$、層の幅を $Delta x$ とします。層の左の端は $u(x, t)$、右の端は $u(x + Delta x, t)$ だけずれるので、層の幅は $u(x + Delta x, t) - u(x, t)$ だけ伸びます。体積の増える割合は、これを $Delta x$ で割って
    $ (Delta V) / V = (u(x + Delta x, t) - u(x, t)) / (Delta x) approx (partial u) / (partial x) $
    です。熱が出入りしなければ、断熱圧縮率の定義から、体積の増える割合は $-kappa_S p$ です。2つを等しいとおいて、$p$ について解きます。
    $ p = -1 / kappa_S (partial u) / (partial x) $

    層の質量は $rho A Delta x$ です。左の面は右向きに、右の面は左向きに押されます。つり合いの圧力の分は打ち消し合うので、運動方程式は
    $ rho A Delta x (partial^2 u) / (partial t^2) = [p(x, t) - p(x + Delta x, t)] A approx -(partial p) / (partial x) A Delta x $
    です。両辺を $A Delta x$ で割り、上の $p$ を入れると
    $ rho (partial^2 u) / (partial t^2) = 1 / kappa_S (partial^2 u) / (partial x^2) quad "つまり" quad (partial^2 u) / (partial t^2) = 1 / (rho kappa_S) (partial^2 u) / (partial x^2) $
    です。波動方程式では、右辺の係数が、速さの2乗です。よって $c_upright(s) = 1 \/ sqrt(rho kappa_S)$ です。

    音が通ると、押し縮められたところは温度が上がり、ふくらんだところは温度が下がります。その2つは、波長の半分だけ離れています。たとえば、速さ $1.3 times 10^3$~m/s で1秒に1000回振動する音なら、離れているのは 0.65 m です。1回の振動は $1 \/ 1000$ 秒で終わるので、そのあいだに、熱がこの距離を伝わるひまはありません。だから、熱の出入りがないときの $kappa_S$ を使います。
    #kotae[$partial^2 u \/ partial t^2 = (1 \/ (rho kappa_S)) partial^2 u \/ partial x^2$ なので、$c_upright(s) = 1 \/ sqrt(rho kappa_S)$。\ 1回の振動のあいだに、熱が伝わるひまがないから $kappa_S$ を使う。]

    #strong[(2)]　体積を、$T$ と $P$ の関数と見ます。熱を通さずに圧力を $dif P$ 上げると、体積は、圧力で直接縮むほかに、温度が上がった分だけふくらみます。
    $ ((partial V) / (partial P))_S = ((partial V) / (partial P))_T + ((partial V) / (partial T))_P ((partial T) / (partial P))_S $

    温度の上がり方は、$S$ が変わらないことから求めます。$S$ を $T$ と $P$ の関数と見ると、$T$ で偏微分したものは $C_P \/ T$ です。$P$ で偏微分したものは、マクスウェルの関係式から $-(partial V \/ partial T)_P$、つまり $-V alpha$ です。
    $ dif S = C_P / T dif T - V alpha dif P = 0 quad "より" quad ((partial T) / (partial P))_S = (T V alpha) / C_P $

    これを上の式に入れます。左辺は $-V kappa_S$、右辺の1つ目は $-V kappa_T$、$(partial V \/ partial T)_P = V alpha$ なので
    $ -V kappa_S = -V kappa_T + V alpha dot (T V alpha) / C_P quad "つまり" quad kappa_T - kappa_S = (T V alpha^2) / C_P $
    #kotae[断熱で押すと温度が $(T V alpha \/ C_P) dif P$ 上がり、その分だけふくらむので、$kappa_T - kappa_S = T V alpha^2 \/ C_P$。]

    #strong[(3)]　(1) の式を2乗して、$kappa_S$ について解きます。
    $ kappa_S = 1 / (rho c_upright(s)^2) = 1 / (879 times (1.32 times 10^3)^2) space "Pa"^(-1) approx 6.53 times 10^(-10) space "Pa"^(-1) $

    次に差を求めます。1 kg で考えると、$V = 1 \/ rho$、$C_P = 1.7 times 10^3$~J/K なので
    $ (T V alpha^2) / C_P = (293 times (1.2 times 10^(-3))^2) / (879 times 1.7 times 10^3) space "Pa"^(-1) approx 2.82 times 10^(-10) space "Pa"^(-1) $
    です。足して、$kappa_T approx 9.35 times 10^(-10) space "Pa"^(-1)$ です。

    2つの圧縮率の比は、熱容量の比に等しくなります。連鎖の規則で書くと
    $ kappa_T / kappa_S = (partial(V, T)) / (partial(P, T)) (partial(P, S)) / (partial(V, S)) = (partial(P, S)) / (partial(P, T)) (partial(V, T)) / (partial(V, S)) = (C_P \/ T) / (C_V \/ T) = C_P / C_V $
    だからです。数を入れると、$C_P \/ C_V = 9.35 \/ 6.53 approx 1.43$ で、1 kg あたりの定積熱容量は $1.7 times 10^3 \/ 1.43 approx 1.2 times 10^3$~J/(kg·K) です。液体なのに、$C_P$ と $C_V$ が4割も違います。
    #kotae[$kappa_S approx 6.5 times 10^(-10) space "Pa"^(-1)$、$kappa_T approx 9.4 times 10^(-10) space "Pa"^(-1)$、$C_P \/ C_V approx 1.43$、$C_V$ は 1 kg あたり約 $1.2 times 10^3$~J/(kg·K)。]

    #strong[(4)]　体積が変わらないとき、温度でふくらむ分と、圧力で縮む分が打ち消し合います。$V alpha dif T - V kappa_T dif P = 0$ なので
    $ ((partial P) / (partial T))_V = alpha / kappa_T = (1.2 times 10^(-3)) / (9.35 times 10^(-10)) "Pa/K" approx 1.3 times 10^6 "Pa/K" $
    です。1 K 温めるだけで、約13気圧も上がります。

    一方、押さえずに 1 K 温めても、体積は $alpha times 1 "K"$、つまり0.12%しか増えません。だから、容器がほんのわずかふくらむだけで、もう体積一定ではなくなります。たとえば、容器の体積が0.06%増えれば、圧力は半分しか上がりません。強い圧力に耐えて、この0.12%よりずっと小さくしか変形しない容器を作るのが、むずかしいのです。

    そこで、(3) のように、測りやすい $rho$、$c_upright(s)$、$alpha$、$C_P$ から計算で出します。
    #kotae[約 $1.3 times 10^6$~Pa 上がる。\ この圧力でもふくらまない容器が要るので、直接測るのはむずかしい。]
  ]
  #verify(
    unit: [$rho kappa_S$ は (kg/m³)/Pa で、Pa $=$ kg/(m·s²) を入れると s²/m² です。$1 \/ sqrt(rho kappa_S)$ は m/s になります。],
    limit: [$alpha = 0$（約 4 ℃ の水など）では、断熱で押しても温度が変わらず、$kappa_T = kappa_S$、$C_P = C_V$ です。],
    number: [$C_P$ と $C_V$ の差は $T V alpha^2 \/ kappa_T$ なので、こちらからも $C_V$ が出ます。1 kg の値を入れると、差は約 $5.1 times 10^2$~J/K です。$C_V$ は $1.7 times 10^3 - 5.1 times 10^2 approx 1.2 times 10^3$~J/K となり、(3) と合います。],
  )
  #pitfall[
    #slip([$1 \/ (rho c_upright(s)^2)$ を、等温圧縮率 $kappa_T$ だと思う], [音は熱を伝えるひまがないので、測った速さから出るのは $kappa_S$ です。], [$kappa_T = 6.5 times 10^(-10)$ とすると、$(partial P \/ partial T)_V$ は $1.8 times 10^6$~Pa/K と、大きく出すぎます。逆に、本当の $kappa_T$ から速さを計算すると $1.1 times 10^3$~m/s になり、測った $1.32 times 10^3$~m/s と合いません。])
    #slip([(3) で、$V$ に1 mol あたりの体積、$C_P$ に1 kg あたりの値を入れる], [$V \/ C_P$ は、同じ量の物質について比べる比です。], [1 kg の体積は $1 \/ 879 approx 1.14 times 10^(-3)$~m³ です。1 mol（約 0.078 kg）の体積 $8.9 times 10^(-5)$~m³ を入れると、差は $2.2 times 10^(-11) space "Pa"^(-1)$ と、10分の1以下になり、$C_P \/ C_V$ が1.03になってしまいます。])
  ]
  #further[
    もし、熱がすぐに伝わって、温度がどこでも一定に保たれるなら、伝わる速さは $1 \/ sqrt(rho kappa_T)$ です。ベンゼンでは約 $1.1 times 10^3$~m/s で、測った値より16%ほど小さくなります。空気の音の速さを、はじめて計算したニュートンは、温度が一定だと考えたので、測った値より小さい速さを出しました。
  ]
]
