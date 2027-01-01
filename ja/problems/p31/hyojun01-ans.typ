#import "/template/companion.typ": *

#solution([1], level: "hyojun", title: [動く導体のオームの法則], aim: [1つの慣性系だけで成り立つ法則を、4元ベクトルの式に作り直すこと。作り直した式から、動く導体の中の電流・電圧・電力を求めること。], fuda: "31-1, 31-3, 31-5, 19-1", back: [第1節の4元電流、第3節の電磁場テンソルと4元速度の組、第5節の電場と磁場の変換、第19巻第1節のオームの法則の局所形])[
  #plan[
    導体が止まって見える系では、$U_nu$ の成分が時間成分だけになるので、問題文の式を成分で書き下せます。あとは、両辺が4元ベクトルであることを使えば、ほかの系へ広げられます。

    (3) と (4) では、(2) の式で「電流が流れない」「電流が $I$ だけ流れる」という条件をおき、電場を求めます。電圧は、電場に幅をかけたものです。
  ]
  #solve[
    #strong[(1)]　導体が止まって見える系では、$bold(u) = bold(0)$、$gamma_u = 1$ です。4元速度は $U^mu = (c, 0, 0, 0)$、添字を下げると $U_nu = (-c, 0, 0, 0)$ です。和 $F^(mu nu) U_nu$ には、$nu = 0$ の項だけが残ります。$F^(0 0) = 0$、$F^(i 0) = -E_i \/ c$ から
    $ J^0 = rho_0 c + sigma F^(0 0) (-c) = c rho_0, quad J^i = 0 + sigma (-E_i / c) (-c) = sigma E_i $
    です。$J^0 = c rho$ なので $rho = rho_0$ で、空間成分はオームの法則です。2つの負号が消し合って、正しい向きになりました。

    次に、ほかの系へ広げます。$rho_0$ と $sigma$ は、決まった系で測った数なので、どの慣性系でも同じ値です。$U^mu$ は4元ベクトルです。$F^(mu nu) U_nu$ は、上と下の $nu$ の変換が打ち消し合い、$mu$ だけが残るので、これも4元ベクトルです。左辺の $J^mu$ も4元ベクトルなので、両辺は、慣性系を変えると同じ $Lambda^mu""_nu$ をかけて変わります。1つの系で等しいなら、どの系でも等しくなります。

    最後に、両辺に $U_mu$ をかけて和をとります。$U_mu U^mu = -c^2$ です。また、$F^(mu nu)$ は反対称、$U_mu U_nu$ は入れかえても同じなので、$F^(mu nu) U_mu U_nu = 0$ です。
    $ U_mu J^mu = rho_0 U_mu U^mu + sigma F^(mu nu) U_mu U_nu = -rho_0 c^2 $
    両辺を $-c^2$ で割ると、$rho_0 = -U_mu J^mu \/ c^2$ です。
    #kotae[止まって見える系で $J^0 = c rho_0$、$bold(J) = sigma bold(E)$。両辺とも4元ベクトルなので、どの系でも成り立つ。\ $rho_0$ の式は、$U_mu$ をかけると $sigma$ の項が消えることから出る。]

    #strong[(2)]　動いて見える系では $U_nu = gamma_u (-c, bold(u))$ です。時間成分は、$F^(0 i) = E_i \/ c$ から
    $ F^(0 nu) U_nu = gamma_u (E_x u_x + E_y u_y + E_z u_z) / c = gamma_u (bold(E) dot bold(u)) / c $
    です。$x$ 成分は、$F^(1 0) = -E_x \/ c$、$F^(1 2) = B_z$、$F^(1 3) = -B_y$ から
    $ F^(1 nu) U_nu = gamma_u (E_x + u_y B_z - u_z B_y) = gamma_u (bold(E) + bold(u) times bold(B))_x $
    で、$y$、$z$ 成分も同じ形です。問題文の式に入れて、時間成分は $c$ で割ると、次の2つの式になります。
    $ rho = gamma_u (rho_0 + sigma (bold(E) dot bold(u)) / c^2), quad bold(J) = gamma_u rho_0 bold(u) + gamma_u sigma (bold(E) + bold(u) times bold(B)) $

    $gamma_u$ と1の差は $u^2 \/ c^2$ の大きさなので、1次までなら $gamma_u approx 1$ です。
    $ rho approx rho_0 + sigma (bold(E) dot bold(u)) / c^2, quad bold(J) approx rho_0 bold(u) + sigma (bold(E) + bold(u) times bold(B)) $
    左の式から $rho_0 bold(u) approx rho bold(u) - sigma (bold(E) dot bold(u)) bold(u) \/ c^2$ です。あとの項は、$sigma bold(E)$ に比べて $u^2 \/ c^2$ の大きさなので捨てます。$rho_0 bold(u)$ を $rho bold(u)$ と書いてよいので、示す式になります。
    #kotae[$rho = gamma_u (rho_0 + sigma bold(E) dot bold(u) \/ c^2)$、$bold(J) = gamma_u rho_0 bold(u) + gamma_u sigma (bold(E) + bold(u) times bold(B))$。\ 1次までで $bold(J) approx rho bold(u) + sigma (bold(E) + bold(u) times bold(B))$。]

    #strong[(3)]　$u \/ c$ は $10^(-9)$ くらいなので、1次の式で十分です。電極を結ぶ向き（$y$）の成分を書きます。$bold(u) = (u, 0, 0)$、$bold(B) = (0, 0, B)$ では、$bold(u) times bold(B) = (0, -u B, 0)$ です。$rho bold(u)$ に $y$ 成分はないので
    $ J_y = sigma (E_y - u B) $
    です。電圧計には電流がほとんど流れないので、$J_y = 0$ です。$sigma$ は0ではないので、かっこの中が0でなければなりません。
    $ E_y = u B $
    電圧は、これに幅をかけたものです。
    $ u B d = 0.50 times 0.10 times 2.0 times 10^(-2) "V" = 1.0 times 10^(-3) "V" $
    $E_y > 0$ は $+y$ の向きの電場なので、図1の下の電極のほうが、静電ポテンシャルが高くなります。

    磁場は、塩水の中の正の電荷を $-y$ へ、負の電荷を $+y$ へ押し、電荷を両側の壁にためます。たまった電荷の電場 $E_y$ が、磁場の押す力とつり合うと、電流は止まります。$sigma$ は、つり合うまでにかかる時間を決めるだけで、つり合ったときの $E_y$ には残りません。
    #kotae[1.0 mV（図1の下の電極が高い）。電流が0になる条件は $bold(E) + bold(u) times bold(B) = bold(0)$ で、$sigma$ を含まない。]

    #strong[(4)]　電流 $I$ は、塩水の中を $-y$ の向きに流れ、下の電極から外へ出て、$R$ を通って上の電極へ戻ります。電極の面積を $cal(A)$ とすると、$J_y = -I \/ cal(A)$ です。(3) の $J_y = sigma (E_y - u B)$ から
    $ E_y = u B - I / (sigma cal(A)), quad E_y d = u B d - I d / (sigma cal(A)) = u B d - I r $
    です。塩水の抵抗が $r = d \/ (sigma cal(A))$ であることを使いました。この電圧は、外の抵抗の電圧 $I R$ に等しくなります。
    $ u B d - I r = I R quad "より" quad I = (u B d) / (R + r) $

    電流の流れる長さ $d$ の塩水に、磁場は大きさ $I d B$ の力を及ぼします。向きは、$-y$ と $+z$ の外積で $-x$、つまり流れと逆です。塩水は速さ $u$ で動いているので、この力の仕事率の大きさは
    $ I d B dot u = I (u B d) = I^2 (R + r) $
    です。最後に、$u B d = I (R + r)$ を使いました。右辺は、外の抵抗 $I^2 R$ と塩水の中 $I^2 r$ の電力の和です。塩水を同じ速さで流し続けるには、ポンプがこの分だけ余分に仕事をしなければなりません。それが、回路の電力になります。

    「磁場の力は仕事をしない」こととも合っています。電荷の速度を、塩水と一緒の $x$ の向きの分と、電流になる $-y$ の向きの分に分けます。磁場の力の仕事率は、$x$ の向きの分で $-I B d u$、$-y$ の向きの分で $+I B d u$ で、合計は0です。磁場は、ポンプの仕事を、電流を流す仕事に受けわたしているだけです。
    #kotae[$I = u B d \/ (R + r)$。仕事率 $I B d u$ は $I^2 (R + r) = (u B d)^2 \/ (R + r)$ に等しい。]
  ]
  #verify(
    unit: [$sigma F^(mu nu) U_nu$ は、(S/m)×(V/m) = A/m² です（S = A/V）。$rho_0 U^mu$ も (C/m³)×(m/s) = A/m² で、4元電流とそろいます。],
    limit: [$sigma -> 0$ では、$J^mu = rho_0 U^mu$ だけが残ります。電荷が導体に乗って運ばれるだけの流れです。逆に $sigma -> infinity$ では、$bold(J)$ が有限であるために、$bold(E) + bold(u) times bold(B)$ が0に近づきます。(4) で $R -> infinity$ とすると、$I -> 0$ で、電圧 $I R$ は (3) の $u B d$ に戻ります。],
    number: [(3) を、塩水と一緒に動く系で見直します。$u << c$ では $E'_y = E_y - u B = 0$ です。この系では塩水は止まっていて、電場もないので、オームの法則から電流も流れません。],
  )
  #pitfall[
    #slip([動いている塩水にも $bold(J) = sigma bold(E)$ をそのまま使う], [この式は、導体が止まって見える系だけのものです。動いて見える系では、$bold(u) times bold(B)$ の項が加わります。], [(3) で、$J_y = 0$ から $E_y = 0$、電圧が0になります。流れをいくら速くしても電圧が出ないことになってしまいます。])
    #slip([$U_nu$ の時間成分を $+gamma_u c$ とする], [添字を下げると、時間成分だけ符号が変わります。], [(1) で、止まった導体の式が $bold(J) = -sigma bold(E)$ になり、電流が電場と逆に流れます。])
    #slip([(4) で、塩水の抵抗 $r$ を忘れ、$I = u B d \/ R$ とする], [電流は塩水の中も流れるので、そこでも電圧が下がります。], [$R -> 0$ で電流が限りなく大きくなります。正しい式では $u B d \/ r$ で止まります。$R = r$ なら、誤った値はちょうど2倍です。])
  ]
  #further[
    (3) は、電磁流量計の原理です。電圧から流れの速さがわかり、しかも塩分の濃さ（$sigma$）によりません。$sigma$ がとても大きい流体では、いつも $bold(E) + bold(u) times bold(B) approx bold(0)$ が成り立ち、磁場が流体と一緒に動くようになります。この話は、第60巻第5節「磁気流体力学とアルヴェン波」で扱います。
  ]
]
