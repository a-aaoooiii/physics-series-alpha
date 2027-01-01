#import "/template/physics.typ": *

#ans-chapter([第5節　スピン軌道相互作用])

#answer("s5.1", [5.1], aim: [一般の中心力でもスピン軌道相互作用を導けること、$hat(bold(L)) dot hat(bold(S))$の値を$j$ごとに求め、$m_l$と$m_s$が保存しない理由を交換子で示せること。], back: [#study-ref("qin4")[入口テスト4]の角運動量の合成])[
  #strong[(1)]　$j = 5 slash 2$と$3 slash 2$です。$l (l + 1) + 3 slash 4 = 27 slash 4$なので、$hat(bold(L)) dot hat(bold(S))$の値は
  $ j = 5 / 2 : quad ℏ^2 / 2 (35 / 4 - 27 / 4) = ℏ^2, quad j = 3 / 2 : quad ℏ^2 / 2 (15 / 4 - 27 / 4) = -3 / 2 ℏ^2 $
  で、状態の数はそれぞれ6~個と4~個です。

  #strong[(2)]　電子の静電ポテンシャルは$-V slash e$なので、電場は$bold(E) = (1 slash e)(dif V slash upright(d) r) bold(r) slash r$で、ステップ1の$e slash (4 pi epsilon_0 r^3)$が$(1 slash (e r)) dif V slash upright(d) r$に変わります。ステップ1・2の式で同じ置きかえをすると
  $ -bold(mu) dot bold(B)' = 1 / (m_e^2 c^2) 1 / r (dif V) / (dif r) bold(L) dot bold(S) $
  で、トーマス因子$1 slash 2$をかけると定義の$xi(r)$になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$hat(bold(S))$は軌道の演算子と交換するので、$[hat(L)_z, hat(L)_x] = ii ℏ hat(L)_y$、$[hat(L)_z, hat(L)_y] = -ii ℏ hat(L)_x$から
  $ [hat(L)_z, hat(L)_x hat(S)_x] = ii ℏ hat(L)_y hat(S)_x, quad [hat(L)_z, hat(L)_y hat(S)_y] = -ii ℏ hat(L)_x hat(S)_y, quad [hat(L)_z, hat(L)_z hat(S)_z] = 0 $
  です。足すと$[hat(L)_z, hat(bold(L)) dot hat(bold(S))] = ii ℏ (hat(L)_y hat(S)_x - hat(L)_x hat(S)_y)$で、0ではありません。
  ]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [動径関数で$chevron.l 1 slash r^3 chevron.r$を計算し、分かれ幅をボーア半径とエネルギーの単位で書き直して、振動数を見積もれること。], back: [#box[第41巻]#box[第7節]の動径関数])[
  #strong[(1)]　$r = a_0 rho$とおくと
  $ |R_(2 1)|^2 r^2 dif r = (rho^2 ee^(-rho)) / (24 a_0^3) times a_0^2 rho^2 times a_0 dif rho = (rho^4 ee^(-rho)) / 24 dif rho $
  です。$1 slash r^3 = 1 slash (a_0^3 rho^3)$をかけて積分すると
  $ chevron.l 1 / r^3 chevron.r = 1 / (24 a_0^3) integral_0^infinity rho ee^(-rho) dif rho = 1 / (24 a_0^3) $
  です。

  #strong[(2)]　$k = e^2 slash (4 pi epsilon_0)$と書くと、$a_0 = ℏ^2 slash (m_e k)$、$E_"R" = k slash (2 a_0)$です。
  $ Delta E = 3 / 2 ℏ^2 k / (2 m_e^2 c^2) 1 / (24 a_0^3) = (k ℏ^2) / (32 m_e^2 c^2 a_0^3) = k / (32 m_e c^2 a_0^2) (ℏ^2) / (m_e a_0) $
  で、$ℏ^2 slash (m_e a_0) = k$なので$Delta E = k^2 slash (32 m_e c^2 a_0^2) = (k slash (2 a_0))^2 slash (8 m_e c^2) = E_"R"^2 slash (8 m_e c^2)$です。

  #strong[(3)]　$f = Delta E slash h = 4.5 times 10^(-5) slash (4.14 times 10^(-15)) "Hz" approx 1.1 times 10^10$~Hzです。$10.2$~eVとの比は$4.5 times 10^(-5) slash 10.2 approx 4.4 times 10^(-6)$で、約23万分の1です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [スペクトル線の波長から準位の分かれ幅を求め、水素と比べてスピン軌道相互作用の強さの違いを読み、準位の順番を$xi$の符号から説明できること。], back: [#box[第38巻]#box[第1節]の光子のエネルギー])[
  #strong[(1)]　2~本の光子のエネルギーの差が、3pの分かれ幅です。
  $ Delta E = 1240 (1 / 589.0 - 1 / 589.6) "eV" = 1240 times 0.6 / (589.0 times 589.6) "eV" approx 2.1 times 10^(-3) "eV" $
  です。

  #strong[(2)]　$2.14 times 10^(-3) slash (4.52 times 10^(-5)) approx 47$で、約47~倍です。ナトリウムの3pの電子は、内側の電子の雲の中にも入りこみます。電場はその半径より内側の電荷だけで決まる（ガウスの法則）ので、そこでは内側の電子に打ち消されずに原子核の電荷$11 e$による強い電場が残り、$(dif V slash upright(d) r) slash r$が大きくなります。

  #strong[(3)]　$xi > 0$なので、$j = 3 slash 2$のほうがエネルギーが高く、3sへ移るときに出る光子のエネルギーも大きくなります。波長の短い589.0~nmが、$j = 3 slash 2$から出る光です。
]
]
