#import "/template/physics.typ": *

#ans-chapter([第4節　シュレディンガー方程式])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [平面波・実数の波・定在波を方程式に入れて、満たす条件を確かめられること。])[
  #strong[(1)]　平面波の微分は$partial psi slash partial t = -ii omega psi$、$partial^2 psi slash partial x^2 = -k^2 psi$です。左辺と右辺は
  $ ii ℏ (-ii omega) psi = ℏ omega psi, quad -ℏ^2 / (2 m) (-k^2) psi = (ℏ^2 k^2) / (2 m) psi $
  です。両辺が等しくなる条件は
  $ omega = (ℏ k^2) / (2 m) $
  です。

  #strong[(2)]　$theta = k x - omega t$とおきます。$partial (cos theta) slash partial t = omega sin theta$、$partial^2 (cos theta) slash partial x^2 = -k^2 cos theta$なので
  $ ii ℏ (partial psi) / (partial t) = ii ℏ omega A sin theta, quad -ℏ^2 / (2 m) (partial^2 psi) / (partial x^2) = (ℏ^2 k^2) / (2 m) A cos theta $
  です。$theta = 0$となる場所と時刻では、左辺は0、右辺は$ℏ^2 k^2 A slash (2 m) != 0$なので、どんな$omega$でも等しくなりません。

  #strong[(3)]　この$psi$も、時刻で微分すると$-ii omega$~倍、場所で2~回微分すると$-k^2$~倍になるので、(1)と同じ計算で、条件は$omega = ℏ k^2 slash (2 m)$です。確率密度は
  $ |psi|^2 = |A|^2 cos^2 (k x) |ee^(-ii omega t)|^2 = |A|^2 cos^2 (k x) $
  で、時刻によりません。$cos k x = (ee^(ii k x) + ee^(-ii k x)) slash 2$なので、これは逆向きに進む同じエネルギーの2~つの平面波の重ね合わせ（定在波）です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [一定のポテンシャルの中の波長と、古典的に入れない場所へのしみ出しの距離を求められること。])[
  #strong[(1)]　$V_0 = 0$では、運動エネルギーは$4.0 times 1.60 times 10^(-19)$~J $= 6.40 times 10^(-19)$~Jなので
  $ lambda = h / sqrt(2 m E) = (6.63 times 10^(-34)) / sqrt(2 times 9.11 times 10^(-31) times 6.40 times 10^(-19)) "m" approx 6.14 times 10^(-10) "m" $
  で、0.614~nmです。$V_0 = 3.0$~eVでは運動エネルギーが1.0~eVで、$1 slash 4$になるので、波長は2~倍の1.23~nmです。

  #strong[(2)]　$V_0 - E = 1.0$~eV $= 1.60 times 10^(-19)$~Jなので
  $ kappa = sqrt(2 m (V_0 - E)) / ℏ = sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 5.12 times 10^9 space "m"^(-1) $
  で、$1 slash (2 kappa) approx 9.8 times 10^(-11)$~m、約0.098~nmです。

  #strong[(3)]　$kappa$は$sqrt(m)$に比例するので、陽子では$sqrt(1836) approx 42.8$~倍になり、$1 slash (2 kappa)$は$1 slash 42.8$の約$2.3 times 10^(-12)$~m（2.3~pm）です。重い粒子ほど、しみ出しはずっと短くなります。
]
]

#answer("s4.3", [4.3], aim: [シュレディンガー方程式の線形性、エネルギーの基準、時間をさかさまにした解を確かめ、$ii$のはたらきを拡散方程式とくらべて言えること。], back: [#study-ref("qin4")[入口テスト4]の拡散方程式])[
  #strong[(1)]　$psi = a psi_1 + b psi_2$を左辺に入れると
  $ ii ℏ (partial psi) / (partial t) = a (ii ℏ (partial psi_1) / (partial t)) + b (ii ℏ (partial psi_2) / (partial t)) = a (-ℏ^2 / (2 m) (partial^2 psi_1) / (partial x^2) + V psi_1) + b (-ℏ^2 / (2 m) (partial^2 psi_2) / (partial x^2) + V psi_2) $
  です。微分は和と定数倍を分けて計算できるので、右辺は$-(ℏ^2 slash (2 m)) partial^2 psi slash partial x^2 + V psi$にまとまります。

  #strong[(2)]　$psi_C = psi ee^(-ii C t slash ℏ)$とおくと、積の微分で
  $ ii ℏ (partial psi_C) / (partial t) = (ii ℏ (partial psi) / (partial t) + C psi) ee^(-ii C t slash ℏ) = (-ℏ^2 / (2 m) (partial^2 psi) / (partial x^2) + (V + C) psi) ee^(-ii C t slash ℏ) $
  です。$ee^(-ii C t slash ℏ)$は$x$によらないので、右辺は$-(ℏ^2 slash (2 m)) partial^2 psi_C slash partial x^2 + (V + C) psi_C$です。確率密度は$|psi_C|^2 = |psi|^2 |ee^(-ii C t slash ℏ)|^2 = |psi|^2$で、変わりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　方程式の両辺の共役をとると、$V$は実数なので
  $ -ii ℏ (partial psi^*) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi^*) / (partial x^2) + V psi^* $
  です。$phi(x, t) = psi^*(x, -t)$では、合成関数の微分で$partial phi slash partial t = -(partial psi^* slash partial t)(x, -t)$なので
  $ ii ℏ (partial phi) / (partial t) = [-ii ℏ (partial psi^*) / (partial t)]_((x, -t)) = -ℏ^2 / (2 m) (partial^2 phi) / (partial x^2) + V phi $
  です（$V$は時刻によらないので、$-t$でも同じ$V(x)$）。$phi$は、時間をさかさまに進めた解になっています。

  拡散方程式では、解$u(x, t)$の時間をさかさまにした$u(x, -t)$は、$D$を$-D$に変えた方程式の解になり、もとの方程式の解ではありません（ならされた形は、ひとりでにはもとに戻りません）。

  シュレディンガー方程式では、$ii$があるので、共役をとれば時間をさかさまにした解が作れます。
  ]
]
