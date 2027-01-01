#import "/template/physics.typ": *

#ans-chapter([第10節　2重振り子])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [からみ合った方程式が、特別な場合に知っている式に戻ることを確かめること。])[
  #strong[(1)]　$theta_1 = 0$ のままなら、$dot(theta)_1 = dot.double(theta)_1 = 0$ です。$theta_2$ の方程式は
  $ ell_2 dot.double(theta)_2 + g sin theta_2 = 0, quad "つまり" quad dot.double(theta)_2 = -g / ell_2 sin theta_2 $
  で、長さ $ell_2$ の振り子の方程式です（上のおもりを止めておくには、手で力を加え続ける必要があり、$theta_1$ の方程式は成り立たなくなります）。

  #strong[(2)]　$m_2 = 0$ とすると、$theta_1$ の方程式の $m_2$ を含む項が消えて
  $ m_1 ell_1 dot.double(theta)_1 + m_1 g sin theta_1 = 0, quad "つまり" quad dot.double(theta)_1 = -g / ell_1 sin theta_1 $
  で、長さ $ell_1$ の振り子の方程式です。下のおもりがなければ、上の振り子は1つの振り子として振れます。なお、$m_2 ell_2$ で割った後の2本目の方程式は、$m_2=0$ では使えません。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [基準振動の角振動数と周期を数で求めること。ぴったり1つの基準振動になる場合と、もう1つが少し混じる場合を区別すること。])[
  #strong[(1)]　$omega_0 = sqrt(9.8 \/ 0.50)$~rad/s $= sqrt(19.6)$~rad/s $approx 4.427$~rad/s です。
  $ sqrt(2 - sqrt(2)) approx 0.765, quad sqrt(2 + sqrt(2)) approx 1.848 $
  なので、ゆっくりの振動は $0.765 times 4.427$~rad/s $approx 3.39$~rad/s（周期 $2 pi \/ 3.39$~s $approx 1.85$~s）、速い振動は $1.848 times 4.427$~rad/s $approx 8.18$~rad/s（周期 $2 pi \/ 8.18$~s $approx 0.77$~s）です。

  #strong[(2)]　初めの角の比は $0.014 \/ 0.010=1.4$ で、$sqrt(2)$ とは少し違います。上の棒の角を、ゆっくりの振動と速い振動に分け、それぞれの初めの角を $A,B$ とします。下の棒の角は順に $sqrt(2) A,-sqrt(2) B$。単位を rad とすると
  $ A+B=0.010, quad sqrt(2)(A-B)=0.014. $
  足し引きすると
  $ A=(0.010+0.014 \/ sqrt(2))/2 approx 0.00995, \
    B=(0.010-0.014 \/ sqrt(2))/2 approx 0.0000503. $

  $B$ は近い数の引き算なので、途中で丸めると答えがずれます。振幅の比は、分子と分母に $sqrt(2)+1.4$ をかけても計算できます。
  $ B/A = (sqrt(2)-1.4)/(sqrt(2)+1.4) = (2-1.4^2)/(sqrt(2)+1.4)^2 approx 0.00505. $

  静かに放したので、$t$ を秒で表すと $theta_1 approx A cos(3.39 t)+B cos(8.18 t)$ です。主に周期 1.85 s で2本の棒が同じ向きに振れますが、上の棒にはその約0.5%の振幅で速い振動も混じります。
]
]

#pagebreak(weak:true)
#answer("s10.3", [10.3], aim: [質量が違う2重振り子で、ラグランジアンを書き、基準振動の角振動数と形を、行列式が0の条件から求めること。振れが小さいときと大きいときの違いを、重ね合わせで説明できること。])[
  #strong[(1)]　ステップ2に $m_1 + m_2 = 4 m$、$m_2 = m$、$ell_1 = ell_2 = ell$ を入れると
  $ T = 2 m ell^2 dot(theta)_1^2 + 1 / 2 m ell^2 dot(theta)_2^2 + m ell^2 dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2), quad U = -4 m g ell cos theta_1 - m g ell cos theta_2 $
  で、$L = T - U$ です。ステップ4の式に $m_1 + m_2 = 4 m$、$m_2 = m$、$ell_1 = ell_2 = ell$ を入れます。
  $ 4m ell dot.double(theta)_1 + m ell dot.double(theta)_2 + 4m g theta_1 &= 0, \
    ell dot.double(theta)_1 + ell dot.double(theta)_2 + g theta_2 &= 0. $
  2本目はステップ3ですでに $m_2 ell_2$ で割ってあります。1本目を $m ell$ で、2本目を $ell$ で割ると
  $ 4 dot.double(theta)_1 + dot.double(theta)_2 + 4 omega_0^2 theta_1 = 0, quad dot.double(theta)_1 + dot.double(theta)_2 + omega_0^2 theta_2 = 0 $
  です。$theta_j = a_j cos(omega t - phi)$ を入れると
  $ 4 (omega_0^2 - omega^2) a_1 - omega^2 a_2 = 0, quad -omega^2 a_1 + (omega_0^2 - omega^2) a_2 = 0 $
  です。行列式が0の条件は $4 (omega_0^2 - omega^2)^2 - omega^4 = 0$、つまり $2 (omega_0^2 - omega^2) = plus.minus omega^2$ です。$+$ の場合は $omega^2 = 2 omega_0^2 \/ 3$、$-$ の場合は $omega^2 = 2 omega_0^2$ なので、角振動数は $sqrt(2 \/ 3) omega_0$ と $sqrt(2) omega_0$ です。

  #strong[(2)]　2つ目の式から $a_2 \/ a_1 = omega^2 \/ (omega_0^2 - omega^2)$ です。$omega^2 = 2 omega_0^2 \/ 3$ では $(2 \/ 3) \/ (1 \/ 3) = 2$（同じ向きに、下の角が2倍）、$omega^2 = 2 omega_0^2$ では $2 \/ (-1) = -2$（逆向きに、下の角が2倍）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　振れが小さいときの動きは、2つの基準振動の重ね合わせで、それぞれの振幅は、はなす角の1次の式で決まります。はなす角を 0.001 rad 変えると、振幅が 0.001 rad ほど変わるだけで、2つの動きの差も、振れ幅 0.001 rad ほどの小さな振動のままです。振れが大きいときは、方程式が非線形で重ね合わせが使えず、ステップ6の例のように、わずかな差が時間とともにふくらんで、やがてまったく違う動きになることがあります（図10.3）。
  ]
]
