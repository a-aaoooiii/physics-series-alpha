#import "/template/companion.typ": *

#solution([10], level: "kihon", title: [先に近似してから微分する], aim: [方程式を1次まで求めたいとき、ラグランジアンは2次まで残せばよいことと、その次数の数え方を説明すること。], fuda: "12-10, 2-4", back: [第10節の2重振り子のラグランジアンと1次の近似、第2巻のテイラー展開])[
  #plan[どの項についても、小さい量がいくつかけ合わさっているか（次数）を数えます。$cos theta$ には $1 - theta^2 \/ 2$ を入れ、3次以上の項を落とします。ラグランジュ方程式は $L$ を $dot(theta)$ や $theta$ で1回偏微分するので、方程式の次数は $L$ の次数より1つ下がります。このことが (3) の答えの中心です。]
  #solve[
    #strong[(1)]　$T$ のはじめの2つの項は、$dot(theta)_1^2$、$dot(theta)_2^2$ で、ちょうど2次です。3つ目の項は、$dot(theta)_1 dot(theta)_2$ がすでに2次です。$cos(theta_1 - theta_2) approx 1 - (theta_1 - theta_2)^2 \/ 2$ を入れると、2次の $(theta_1 - theta_2)^2$ との積は4次なので落とせて、$cos(theta_1 - theta_2)$ は1に替えられます。
    $ T approx 1 / 2 (m_1 + m_2) ell_1^2 dot(theta)_1^2 + 1 / 2 m_2 ell_2^2 dot(theta)_2^2 + m_2 ell_1 ell_2 dot(theta)_1 dot(theta)_2 $

    $U$ では、$cos theta approx 1 - theta^2 \/ 2$ を2次の項まで残します。
    $ U approx -(m_1 + m_2) g ell_1 - m_2 g ell_2 + 1 / 2 (m_1 + m_2) g ell_1 theta_1^2 + 1 / 2 m_2 g ell_2 theta_2^2 $
    はじめの2つの項は定数です。
    #kotae[$T approx (1 \/ 2)(m_1 + m_2) ell_1^2 dot(theta)_1^2 + (1 \/ 2) m_2 ell_2^2 dot(theta)_2^2 + m_2 ell_1 ell_2 dot(theta)_1 dot(theta)_2$\ $U approx "定数" + (1 \/ 2)(m_1 + m_2) g ell_1 theta_1^2 + (1 \/ 2) m_2 g ell_2 theta_2^2$]

    #strong[(2)]　$L = T - U$ を $theta_1$ について計算します。$L$ の定数は、偏微分すると消えます。
    $ (partial L) / (partial dot(theta)_1) = (m_1 + m_2) ell_1^2 dot(theta)_1 + m_2 ell_1 ell_2 dot(theta)_2, quad (partial L) / (partial theta_1) = -(m_1 + m_2) g ell_1 theta_1 $
    1つ目を時刻で微分して2つ目を引き、全体を $ell_1$ で割ると
    $ (m_1 + m_2) ell_1 dot.double(theta)_1 + m_2 ell_2 dot.double(theta)_2 + (m_1 + m_2) g theta_1 = 0 $
    です。$theta_2$ については
    $ (partial L) / (partial dot(theta)_2) = m_2 ell_2^2 dot(theta)_2 + m_2 ell_1 ell_2 dot(theta)_1, quad (partial L) / (partial theta_2) = -m_2 g ell_2 theta_2 $
    から、全体を $m_2 ell_2$ で割って
    $ ell_2 dot.double(theta)_2 + ell_1 dot.double(theta)_1 + g theta_2 = 0 $
    です。次に、問題文の2本を1次まで残します。$sin theta$ は $theta$ に替えます。$cos(theta_1 - theta_2)$ には1次の $dot.double(theta)$ がかかっていて、1の次の項との積は3次なので、1に替えます。角速度の2乗に $sin(theta_1 - theta_2)$ をかけた項は、3次なので落とします。残った式は、上の2本と同じです。
    #kotae[$(m_1 + m_2) ell_1 dot.double(theta)_1 + m_2 ell_2 dot.double(theta)_2 + (m_1 + m_2) g theta_1 = 0$、\ $ell_2 dot.double(theta)_2 + ell_1 dot.double(theta)_1 + g theta_2 = 0$。近似しない式を1次まで残したものと一致する。]

    #strong[(3)]　方程式は、$L$ を $theta$ や $dot(theta)$ で1回偏微分して作るので、小さい量の数が1つ減ります。1次の方程式がほしければ、$L$ には2次の項まで必要です。そこで、$T$ でも $U$ でも、2次の項を落とさないことが条件になります。

    $T$ の $cos(theta_1 - theta_2)$ には、すでに2次の $dot(theta)_1 dot(theta)_2$ がかかっています。1の次の項 $-(theta_1 - theta_2)^2 \/ 2$ からは4次の項しか出ないので、落としてかまいません。$U$ の $cos theta$ にかかっているのは定数なので、$-theta^2 \/ 2$ がそのまま2次の項になります。これを落とすと、必要な項まで捨てることになります。

    実際、$cos theta approx 1$ とすると $U$ は定数になり、方程式から $g$ の項が消えます。
    $ (m_1 + m_2) ell_1 dot.double(theta)_1 + m_2 ell_2 dot.double(theta)_2 = 0, quad ell_2 dot.double(theta)_2 + ell_1 dot.double(theta)_1 = 0 $
    1本目から2本目の $m_2$ 倍を引くと $m_1 ell_1 dot.double(theta)_1 = 0$ で、$dot.double(theta)_1 = 0$、2本目から $dot.double(theta)_2 = 0$ です。振り子を真下に戻す力がなくなり、振動しない式になってしまいます。
    #kotae[$T$ の $cos$ には2次の量がかかっているので、1の次の項は4次。\ $U$ の $cos$ の次の項は2次で、落とすと振り子を戻す力が消える。]

    #strong[(4)]　$m_1 = m_2 = m$、$ell_1 = ell_2 = ell$ として、1本目を $m ell$ で、2本目を $ell$ で割り、$omega_0^2 = g \/ ell$ と書きます。$theta_1 = theta_2 = theta$ を入れると、次の2本になります。
    $ 3 dot.double(theta) + 2 omega_0^2 theta = 0, quad 2 dot.double(theta) + omega_0^2 theta = 0 $
    1本目からは $dot.double(theta) = -(2 \/ 3) omega_0^2 theta$、2本目からは $dot.double(theta) = -(1 \/ 2) omega_0^2 theta$ です。両方が成り立つには、$(2 \/ 3) omega_0^2 theta = (1 \/ 2) omega_0^2 theta$、つまり $theta = 0$ でなければなりません。どの時刻でも $theta = 0$ なので、まっすぐ並んだまま振れる動きはありません。
    #kotae[2本の式が $dot.double(theta) = -(2 \/ 3) omega_0^2 theta$ と $dot.double(theta) = -(1 \/ 2) omega_0^2 theta$ を求めるので、$theta = 0$ しかない。]
  ]
  #verify(
    unit: [$T$ の項は $"kg" dot "m"^2"/s"^2$、$U$ の項の $m g ell$ も同じ単位です。角は単位のない数なので、2乗しても単位は変わりません。],
    limit: [$m_2 = 0$ とすると、1本目は $ell_1 dot.double(theta)_1 + g theta_1 = 0$ となり、長さ $ell_1$ の1つの振り子に戻ります。],
    number: [$theta = 0.10$~rad で、$1 - cos theta$ の正しい値は 0.004996、近似の $theta^2 \/ 2$ は 0.005000 です。ずれは 0.1% もありません。落とした項の大きさは $theta^4 \/ 24 approx 4 times 10^(-6)$ です。],
  )
  #pitfall[
    - 「1次の近似だから」と、$L$ を1次までで止める→$L$ の1次の項はどこにもなく、定数しか残りません。→方程式が $0 = 0$ になるので、気づけます。
    - $T$ の $cos(theta_1 - theta_2)$ の2次の項まで残し、$U$ は2次で止める→$T$ に4次の項、方程式に3次の項が入ります。一方、$U$ から出るはずの3次の項は入っていません。→1次までの答えは変わらないので、値からは気づけません。残した項の次数を、$T$ と $U$ でそろえているかを見ます。
  ]
  #further[一般の質量と長さで (4) と同じことを調べると、まっすぐ並んだまま小さく振れるのは $m_1 = 0$ のときだけです。上のおもりがなければ、長さ $ell_1 + ell_2$ の1つの振り子として振れます。$L$ を2次まで残して小さな振動を解く方法は、第13巻第4節「微小振動の一般論」で、いくつもの自由度に広げます。]
]
