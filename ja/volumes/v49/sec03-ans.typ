#import "/template/physics.typ": *

#ans-chapter([第3節　シュヴァルツシルト解])

#answer("s3.1", [3.1], aim: [静的で球対称な計量のリッチテンソルを、クリストッフェル記号から項ごとに計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$j = l = r$として、4~つの項を求めます。第1~項は、$Gamma^i_(r r)$で0でないのが$i = r$だけなので、#h(1.2pt)$partial_r (B' slash (2 B))$です。第2~項は
  $ -partial_r^2 ln sqrt(|g|) = -partial_r (A' / (2 A) + B' / (2 B) + 2 / r) = -(A' / (2 A))' - (B' / (2 B))' + 2 / r^2 $
  です。第3~項は、$Gamma^m_(r r)$で0でないのが$m = r$だけなので
  $ (A' / (2 A) + B' / (2 B) + 2 / r) B' / (2 B) = (A' B') / (4 A B) + B'^2 / (4 B^2) + B' / (r B) $
  です。第4~項の$Gamma^i_(r m) Gamma^m_(i r)$で0でないのは$(i, m) = (t, t)$、$(r, r)$、$(theta, theta)$、$(phi, phi)$で、和は
  $ (A' / (2 A))^2 + (B' / (2 B))^2 + 1 / r^2 + 1 / r^2 $
  です。第1~項と第2~項の$(B' slash (2 B))'$は打ち消し、$2 slash r^2$どうしと$B'^2 slash (4 B^2)$どうしも打ち消すので
  $ R_(r r) = -(A' / (2 A))' + (A' B') / (4 A B) + B' / (r B) - A'^2 / (4 A^2) $
  です。$(A' slash (2 A))' = A'' slash (2 A) - A'^2 slash (2 A^2)$を入れると
  $ R_(r r) = -A'' / (2 A) + A'^2 / (2 A^2) - A'^2 / (4 A^2) + (A' B') / (4 A B) + B' / (r B) = -A'' / (2 A) + (A' B') / (4 A B) + A'^2 / (4 A^2) + B' / (r B) $
  です。
  ]

  #colbreak()
  #strong[確認問題3.1　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$R_(t t)$に$B slash A$をかけると
  $ B / A R_(t t) = A'' / (2 A) - (A' B') / (4 A B) - A'^2 / (4 A^2) + A' / (r A) $
  です。小問1の結果をもう1回書くと
  $ R_(r r)=-frac(A'',2 A)+frac(A' B',4 A B)+frac(A'^2,4 A^2)+frac(B',r B) $
  です。2式を上から順に比べると、最初の3項はそれぞれ大きさが等しく符号が逆です。足し合わせて最後の項を通分すると
  $ B / A R_(t t) + R_(r r) = A' / (r A) + B' / (r B) = (A' B + A B') / (r A B) = ((A B)') / (r A B) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ2の値を足すと
  $ Gamma^t_(t r) + Gamma^r_(r r) + Gamma^theta_(theta r) + Gamma^phi_(phi r) = A' / (2 A) + B' / (2 B) + 1 / r + 1 / r $
  です。これを計量の行列式からも求めます。外部では$A,B>0$で、$0<theta<pi$なら
  $ g=-A B r^4 sin^2 theta, quad sqrt(abs(g))=sqrt(A B) r^2 sin theta $
  です。対数をとると積が和になり、$r$で微分すると角度だけの項は消えます。
  $ partial_r ln sqrt(abs(g))=partial_r (frac(1,2) ln A+frac(1,2) ln B+2 ln r+ln sin theta)=frac(A',2 A)+frac(B',2 B)+frac(2,r) $
  角度方向の2つの成分の和$2 slash r$まで一致します。
  ]
]

#answer("s3.2", [3.2], aim: [求めた解が残りの方程式も満たすことを確かめ、物質のある星の中の計量を、同じ方法で求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$B = 1 slash A$から$B' slash B = -A' slash A$です。$R_(r r)$の第2~項は$(A' slash (4 A))(B' slash B) = -A'^2 slash (4 A^2)$で、第3~項と打ち消します。第4~項は$-A' slash (r A)$なので
  $ R_(r r) = -A'' / (2 A) - A' / (r A) = -(r A'' + 2 A') / (2 r A) = -((r A)'') / (2 r A) $
  です。$r A = r - r_"s"$なので$(r A)'' = 0$で、$R_(r r) = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$-(1 slash r^2) upright(d)(r (1 - 1 slash B)) slash upright(d) r = -8 pi G rho$なので
  $ dif / (dif r) (r (1 - 1 / B)) = 8 pi G rho r^2 $
  です。$rho$は一定なので積分して、$r (1 - 1 slash B) = (8 pi G rho slash 3) r^3 + C$です。$r -> 0$で$B$が0に近づかないなら、$1 slash B$は有限で左辺は0に近づくので、$C = 0$です（$C != 0$なら$B approx -r slash C -> 0$です）。

  $m(r) = (4 pi slash 3) rho r^3$を使うと
  $ 1 - 1 / B = (8 pi G rho) / 3 r^2 = (2 G m(r)) / r, quad B = 1 / (1 - 2 G m(r) slash r) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r = R$では$m(R) = M$なので、$B = 1 slash (1 - 2 G M slash R)$です。外のシュヴァルツシルト解の$B = 1 slash (1 - 2 G M slash r)$に$r = R$を入れたものと同じで、表面でつながります（#box[第48巻]#sym.wj;#box[第6節]の図6.2の、星の中の形です）。
  ]
]

#answer("s3.3", [3.3], aim: [時間によってもよい球対称な計量で$R_(t r)$を計算し、バーコフの定理の証明の要と、その帰結を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ln sqrt(|g|) = (1 slash 2) ln A + (1 slash 2) ln B + 2 ln r + ln sin theta$です。ステップ3の式で$j = t$、$l = r$とします。第1~項は$partial_t Gamma^t_(r t) + partial_r Gamma^r_(r t) = partial_t (A' slash (2 A)) + partial_r (dot(B) slash (2 B))$（ドットは$t$での微分）、第2~項は$-partial_r (dot(A) slash (2 A) + dot(B) slash (2 B))$です。#h(1.2pt)$partial_t (A' slash A) = partial_r (dot(A) slash A)$なので、第1~項と第2~項は打ち消します。第3~項は
  $ (dot(A) / (2 A) + dot(B) / (2 B)) A' / (2 A) + (A' / (2 A) + B' / (2 B) + 2 / r) dot(B) / (2 B) $
  第4~項の$Gamma^i_(r m) Gamma^m_(i t)$は、$(i, m) = (t, t)$、$(t, r)$、$(r, t)$、$(r, r)$の4~つで
  $ A' / (2 A) dot(A) / (2 A) + dot(B) / (2 A) A' / (2 B) + dot(B) / (2 B) A' / (2 A) + B' / (2 B) dot(B) / (2 B) $
  です。第3~項から第4~項を引くと、$(2 slash r)(dot(B) slash (2 B)) = dot(B) slash (r B)$だけが残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) T = sqrt(f(t)) dif t$なら$f(t) dif t^2 = upright(d) T^2$なので
  $ -A dif t^2 = -f(t) (1 - r_"s" / r) dif t^2 = -(1 - r_"s" / r) dif T^2 $
  です。$B$と角の部分は$t$をふくまないので、$T$を時間とする時間によらないシュヴァルツシルト解になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　変わりません。星が球対称のまま縮んでも、外の時空はバーコフの定理から質量$M$のシュヴァルツシルト解のままで、遠くの衛星が受ける重力は同じです。重力の強さの変化が波として外に伝わる（重力波）には、球対称からずれた動きが必要です。
  ]
]
