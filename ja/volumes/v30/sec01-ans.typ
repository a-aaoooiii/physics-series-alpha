#import "/template/physics.typ": *

#ans-chapter([第1節　4元ベクトル])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [添字を下げて内積を作り、ローレンツ変換で成分が変わっても内積が変わらないことを数で確かめられること。])[
  #strong[(1)]　時間成分だけ符号を変えて、$A_mu = (-3, 1, 0, 2)$です。
  $ A_mu A^mu = (-3) times 3 + 1 times 1 + 0 + 2 times 2 = -4 $
  です。

  #strong[(2)]　$gamma = 1 \/ sqrt(1 - 0.64) = 5 \/ 3$です。
  $ A'^0 = 5 / 3 (3 - 0.80 times 1) = 11 / 3, quad A'^1 = 5 / 3 (1 - 0.80 times 3) = -7 / 3, quad A'^2 = 0, quad A'^3 = 2 $
  です。
  $ A'_mu A'^mu = -(11 / 3)^2 + (-7 / 3)^2 + 0 + 2^2 = (-121 + 49) / 9 + 4 = -8 + 4 = -4 $
  で、(1)と同じです。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [和の規約で、どの添字について足すかを読みとり、正しくない書き方を見分けられること。])[
  #strong[(1)]　$eta_(mu nu)$は対角の成分だけが0でないので
  $ eta_(mu nu) A^mu B^nu = -A^0 B^0 + A^1 B^1 + A^2 B^2 + A^3 B^3 $
  です。

  #strong[(2)]　$nu$について足すと、$nu = mu$の項だけが残るので、$delta^mu""_nu A^nu = A^mu$です。

  #strong[(3)]　正しくないのは(a)、(b)、(e)です。(a)は$mu$が3回現れています。(b)は、自由な添字$mu$が左辺では下、右辺では上にあり、両辺で変わり方が違います。(e)も、足し合わせる2つの項で、自由な添字の位置が違います。(c)は$nu$について足し、自由な添字$mu$が両辺で上にあるので正しく、(d)は両辺とも不変な数なので正しい式です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [$eta^(mu nu)$がどの慣性系でも同じ成分をもつ4元テンソルであることを、計算と行列の式の両方で示し、第13巻の2階のテンソルと比べて説明できること。], back: [第8巻第5・6節の行列式と逆行列])[
  #strong[(1)]　$c t$と$x$の部分は
  $ mat(gamma, -gamma beta; -gamma beta, gamma) mat(-1, 0; 0, 1) mat(gamma, -gamma beta; -gamma beta, gamma) = mat(-gamma, -gamma beta; gamma beta, gamma) mat(gamma, -gamma beta; -gamma beta, gamma) = mat(-1, 0; 0, 1) $
  です（$gamma^2 (1 - beta^2) = 1$を使いました）。$y$、$z$の部分は1のままなので、成分は変わりません。

  #strong[(2)]　$Lambda^upright(T) eta Lambda = eta$の両辺の行列式をとります。積の行列式は行列式の積で、$det Lambda^upright(T) = det Lambda$なので、$(det Lambda)^2 det eta = det eta$です。$det eta = -1$で割ると$(det Lambda)^2 = 1$で、$det Lambda != 0$なので、$Lambda$には逆行列があります。両辺の逆行列をとると、$Lambda^(-1) eta^(-1) (Lambda^upright(T))^(-1) = eta^(-1)$で、$eta^(-1) = eta$から$Lambda^(-1) eta (Lambda^upright(T))^(-1) = eta$です。左から$Lambda$、右から$Lambda^upright(T)$をかけると、$eta = Lambda eta Lambda^upright(T)$です。

  第13巻では、$R R^upright(T)$が単位行列なので、成分が単位行列の2階のテンソルは、どの回転でも変わりませんでした。

  同じように、$eta^(mu nu)$は、$Lambda eta Lambda^upright(T) = eta$から、どのローレンツ変換でも成分が変わらない4元テンソルです。
]
]
