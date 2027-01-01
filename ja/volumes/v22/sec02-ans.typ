#import "/template/physics.typ": *

#ans-chapter([第2節　分極電荷])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [一様に分極した板の分極電荷を求め、2枚の面電荷の電場として、中の電場が分極と逆向きになることを導くこと。])[
  #strong[(1)]　分極は一様なので $op("div") bold(P) = 0$ で、内部の分極電荷はありません。分極が外向きの面には $sigma_upright(b) = +P$、内向きの面には $sigma_upright(b) = -P$ の分極電荷があります。

  #strong[(2)]　面電荷密度 $plus.minus P$ の2枚の大きな平面とみなせるので、板の外では電場は0です。板の中では、正の面から負の面へ向かう向きに大きさ $P \/ epsilon_0$ の一様な電場があります。正の面は分極の向きの側にあるので、中の電場は分極と逆向きで、$bold(E) = -bold(P) \/ epsilon_0$ です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [場所によって変わる分極の内部と表面の分極電荷を求め、合計が0になることを確かめること。球対称な分極電荷の電場を、ガウスの法則で求めること。])[
  #strong[(1)]　内部は
  $ rho_upright(b) = -op("div") (k bold(r)) = -k (1 + 1 + 1) = -3 k $
  で一様です。表面の外向きの法線は $hat(bold(r))$ なので、$sigma_upright(b) = k bold(r) dot hat(bold(r)) = k R$ です。合計は
  $ -3 k times (4 pi R^3) / 3 + k R times 4 pi R^2 = -4 pi k R^3 + 4 pi k R^3 = 0 $
  です。

  #strong[(2)]　分極電荷は球対称に分布しているので、電場は中心から外向きの成分だけで、大きさは中心からの距離 $r$ だけで決まります。半径 $r < R$ の球の中の電荷は
  $ -3 k times (4 pi r^3) / 3 = -4 pi k r^3 $
  なので、ガウスの法則から
  $ E times 4 pi r^2 = -(4 pi k r^3) / epsilon_0, quad E = -(k r) / epsilon_0 $
  で、中の電場は $bold(E) = -k bold(r) \/ epsilon_0 = -bold(P) \/ epsilon_0$ です。球の外（$r > R$）では、中の電荷の合計が0なので、電場は0です。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [細い棒の分極電荷が両端だけに現れることを示し、遠くから見た双極子モーメントが「分極と体積の積」になることを確かめること。また、一様に分極した球の外の電場を双極子から求め、表面をはさんで中の電場と比べること。])[
  #strong[(1)]　分極は一様なので、内部の分極電荷はありません。側面では外向きの法線が分極に垂直なので $bold(P) dot hat(bold(n)) = 0$ です。分極の向きの端の面に $+P$、反対の端の面に $-P$ の面電荷密度があり、それぞれの電荷は $plus.minus P A$ です。

  #strong[(2)]　電荷 $plus.minus P A$ が距離 $ell$ だけ離れているので、遠くから見た双極子モーメントの大きさは $P A ell$ で、向きは分極の向きです。棒の体積は $A ell$ なので、分極と体積の積に等しくなります。

  #strong[(3)]　#study-ref("read-4")[解説例「一様に分極した球の電場」]のとおり、球全体の双極子モーメントは $bold(p) = (4 pi R^3 \/ 3) bold(P)$ です。双極子の電場の $r$ 成分は $E_r = 2 p cos theta \/ (4 pi epsilon_0 r^3)$ です（第17巻第10節）。分極の向きの軸の上（$theta = 0$）で、球のすぐ外（$r = R$）では
  $ E_r = (2 p) / (4 pi epsilon_0 R^3) = 2 / (4 pi epsilon_0 R^3) times (4 pi R^3) / 3 P = (2 P) / (3 epsilon_0) $
  で、分極と同じ向きです。すぐ内側の電場は $-bold(P) \/ (3 epsilon_0)$ で、分極と逆向き、大きさは外の半分です。外と中の差は $2 P \/ (3 epsilon_0) + P \/ (3 epsilon_0) = P \/ epsilon_0$ で、この点の分極電荷 $sigma_upright(b) = P$ のところで電場の法線成分が $sigma_upright(b) \/ epsilon_0$ だけ跳ぶこと（第17巻第6節）と合います。
]
]
