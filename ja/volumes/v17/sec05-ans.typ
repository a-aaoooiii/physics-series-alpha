#import "/template/physics.typ": *

#ans-chapter([第5節　ガウスの法則の使い方])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [球対称だが一様でない電荷で、内側の電荷 $Q(r)$ を体積積分で求め、球面のガウスの法則から電場を出すこと。球の表面で、中と外の式がつながることを確かめること。])[
  #strong[(1)]　電荷密度は $r$ だけで決まるので、半径 $r'$、厚さ $dif r'$ の球殻（体積 $4 pi r'^2 dif r'$）に分けて足し合わせます。
  $ Q(r) = integral_0^r (rho_0 r') / R 4 pi r'^2 dif r' = (4 pi rho_0) / R times r^4 / 4 = (pi rho_0 r^4) / R $
  です。全電荷は $r = R$ とおいて $Q = pi rho_0 R^3$ です。

  #strong[(2)]　ステップ2の $E(r) = Q(r) \/ (4 pi epsilon_0 r^2)$ を使います。球の中（$r <= R$）では
  $ E(r) = (pi rho_0 r^4 \/ R) / (4 pi epsilon_0 r^2) = (rho_0 r^2) / (4 epsilon_0 R) $
  で、球の外（$r >= R$）では
  $ E(r) = (pi rho_0 R^3) / (4 pi epsilon_0 r^2) = (rho_0 R^3) / (4 epsilon_0 r^2) $
  です。$r = R$ では、どちらも $rho_0 R \/ (4 epsilon_0)$ になり、つながっています。
]
]

#pagebreak(weak:true)
#answer("s5.2", [5.2], aim: [同じ軸をもつ円柱と円柱面の電場を、半径 $s$ の円柱のガウスの法則で、領域ごとに中の電荷を数えて求めること。長さが有限になると、どの対称性がなくなり、ガウスの法則だけでは電場が決まらなくなるかを見分けること。])[
  #strong[(1)]　長さ $ell$ あたりで考えます。円柱の中の電荷は $rho pi a^2 ell$、円柱面の電荷は $sigma times 2 pi b ell$ です。合計が0なので
  $ rho pi a^2 + 2 pi b sigma = 0, quad sigma = -(rho a^2) / (2 b) $
  です。

  #strong[(2)]　電場は軸対称で $bold(E) = E(s) hat(bold(s))$ の形なので、ステップ3の $E(s) = lambda(s) \/ (2 pi epsilon_0 s)$ を使います。$lambda(s)$ は半径 $s$ の内側の、長さあたりの電荷です。
  - $s < a$：$lambda(s) = rho pi s^2$ なので、$E(s) = rho s \/ (2 epsilon_0)$ です。
  - $a < s < b$：$lambda(s) = rho pi a^2$ なので、$E(s) = rho a^2 \/ (2 epsilon_0 s)$ です。
  - $s > b$：$lambda(s) = rho pi a^2 + 2 pi b sigma = 0$ なので、$E = 0$ です。

  円柱面 $s = b$ を内から外へ横切ると、電場は $rho a^2 \/ (2 epsilon_0 b)$ から0へ跳びます。跳びの大きさは $|sigma| \/ epsilon_0$ で、球殻や平面と同じです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ステップ3で使った動かし方のうち、軸のまわりの回転と、軸を含む平面での折り返しは、長さが有限でも並びを変えません。けれども、$z$ 軸の向きにずらすと電荷の並びが変わるので、電場の大きさは $s$ だけでなく $z$ にもよります。また、P を通り $z$ 軸に垂直な平面で折り返すと、円柱のまん中の平面のほかでは並びが変わるので、電場の $z$ 成分が0だとは言えません。そのため、側面で $bold(E) dot hat(bold(n))$ が一定にならず、上下の面の流束も0にならないので、流束という1つの数から $E(s)$ を取り出せません。
  ]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [平面対称な電荷で、平面 $z = 0$ をはさむ円柱にガウスの法則を使い、板の中と外の電場を求めること。厚さを0にした極限で、第3節の平面の電場に戻ることを確かめること。])[
  #strong[(1)]　板は平面 $z = 0$ について対称なので、ステップ4の $2 E_z (z) A = Q_A \/ epsilon_0$ が使えます（$z > 0$ とします）。
  - 板の中（$0 < z < d \/ 2$）：円柱の中の電荷は、厚さ $2 z$ の部分なので $Q_A = rho A times 2 z$ です。$2 E_z A = 2 rho z A \/ epsilon_0$ から、$E_z = rho z \/ epsilon_0$ です。
  - 板の外（$z > d \/ 2$）：円柱は板の厚さ全部を含むので $Q_A = rho A d$ です。$E_z = rho d \/ (2 epsilon_0)$ で、$z$ によりません。

  $z < 0$ では、$E_z (-z) = -E_z (z)$ から、板の中では同じ式 $E_z = rho z \/ epsilon_0$、板の外（$z < -d \/ 2$）では $E_z = -rho d \/ (2 epsilon_0)$ です。$z = d \/ 2$ では、中の式も $rho d \/ (2 epsilon_0)$ になり、つながっています。

  #strong[(2)]　板の外の電場は $rho d \/ (2 epsilon_0) = sigma \/ (2 epsilon_0)$ で、$d$ によらないまま残ります。これは、第3節の、面電荷密度 $sigma$ の無限に広い平面の電場と同じです。厚さを0にすると、板の中の部分がなくなり、$z = 0$ で電場が $-sigma \/ (2 epsilon_0)$ から $sigma \/ (2 epsilon_0)$ へ跳ぶ形になります。
]
]
