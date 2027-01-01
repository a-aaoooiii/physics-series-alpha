#import "/template/physics.typ": *

#ans-chapter([第8節　ヘリウム原子])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [有効核電荷の試しの関数で各項の平均を求め、変分の最小値と1~次の摂動との関係を説明できること。], back: [#study-ref("qin3")[入口テスト3]の水素原子、#box[第7節]ステップ2の変分原理])[
  #strong[(1)]　電荷$Z' e$の1sの関数は、水素原子の関数で長さ$a_0$を$a_0 slash Z'$に置きかえたもので、$psi_(Z') (r) = Z'^(3 slash 2) psi_1 (Z' r)$です。$s = Z' r$と変数を変えると、規格化はそのままで、$nabla^2$は$Z'^2$~倍、$1 slash r$は$Z'$~倍になります。水素原子の$chevron.l T chevron.r = E_"R"$、$chevron.l 1 slash r chevron.r = 1 slash a_0$から、$chevron.l T chevron.r = Z'^2 E_"R"$、$chevron.l 1 slash r chevron.r = Z' slash a_0$です。

  #strong[(2)]　$E(Z')$を微分すると$E_"R" (4 Z' - 4 Z + 5 slash 4)$なので、最小になるのは$Z' = Z - 5 slash 16$のときです。このとき$4 Z Z' = Z' (4 Z' + 5 slash 4) = 4 Z'^2 + (5 slash 4) Z'$なので
  $ E_"min" = E_"R" (2 Z'^2 - 4 Z'^2 - 5 / 4 Z' + 5 / 4 Z') = -2 (Z - 5 / 16)^2 E_"R" $
  です。

  #strong[(3)]　$Z' = Z$とおくと
  $ E(Z) = E_"R" (2 Z^2 - 4 Z^2 + 5 / 4 Z) = -2 Z^2 E_"R" + 5 / 4 Z E_"R" $
  です。第1項は反発を無視したエネルギー、第2項はステップ3の反発の平均で、和は1~次の摂動のエネルギーです。$Z' = Z$の試しの関数は、反発を無視したときの基底状態そのものだからです。
]
]

#answer("s8.2", [8.2], aim: [球対称な電荷の静電ポテンシャルを求め、積分で反発の平均を出せること。], back: [#box[第17巻]#box[第5・8節]の球対称な電荷と静電ポテンシャル])[
  #strong[(1)]　電荷の雲の、半径$s$と$s + dif s$のあいだの殻の電荷は$-e (4 s^2 slash a^3) ee^(-2 s slash a) dif s$です。$s^2 ee^(-2 s slash a)$の原始関数は$-(a slash 2) ee^(-2 s slash a) (s^2 + a s + a^2 slash 2)$なので（微分して確かめられます）
  $ integral_0^r s^2 ee^(-2 s slash a) dif s = a^3 / 4 (1 - ee^(-2 r slash a) (1 + (2 r) / a + (2 r^2) / a^2)) $
  です。$4 slash a^3$をかけて$-e$~倍すると、内側の電荷は
  $ Q(r) = -e (1 - ee^(-2 r slash a) (1 + (2 r) / a + (2 r^2) / a^2)) $
  です。

  #strong[(2)]　内側の電荷は、中心の点電荷と同じ静電ポテンシャル$Q(r) slash (4 pi epsilon_0 r)$をつくります。外側の殻（半径$s > r$）は、殻の中に一定の値$dif Q slash (4 pi epsilon_0 s)$をつくります。$s ee^(-2 s slash a)$の原始関数は$-(a slash 2) ee^(-2 s slash a) (s + a slash 2)$なので、外側の分は
  $ -e / (4 pi epsilon_0) 4 / a^3 integral_r^infinity s ee^(-2 s slash a) dif s = -e / (4 pi epsilon_0) ee^(-2 r slash a) ((2 r) / a^2 + 1 / a) $
  です。内側の分は
  $ -e / (4 pi epsilon_0) (1 / r - ee^(-2 r slash a) (1 / r + 2 / a + (2 r) / a^2)) $
  で、足すと$(2 r) slash a^2$と$1 slash a$の一部が消え、和は$-e slash (4 pi epsilon_0) (1 slash r - ee^(-2 r slash a) (1 slash r + 1 slash a))$です。電子1の電荷$-e$をかけると、ステップ3の$V(r)$になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$integral_0^infinity r^n ee^(-k r) dif r = n! slash k^(n + 1)$を使うと
  $ integral_0^infinity r ee^(-2 r slash a) dif r = a^2 / 4, quad integral_0^infinity r ee^(-4 r slash a) dif r = a^2 / 16, quad integral_0^infinity r^2 ee^(-4 r slash a) dif r = a^3 / 32 $
  です。$V(r)$の3~つの項に分けて平均すると
  $ 4 / a^3 (a^2 / 4 - a^2 / 16 - 1 / a a^3 / 32) e^2 / (4 pi epsilon_0) = 4 / a (8 - 2 - 1) / 32 e^2 / (4 pi epsilon_0) = 5 / (8 a) e^2 / (4 pi epsilon_0) $
  です。
  ]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [同じ変分計算をほかの2電子系に当てはめ、試しの関数の形の限界を説明できること。], back: [#box[第7節]ステップ2のエネルギーの上限])[
  #strong[(1)]　$Z' = 3 - 5 slash 16 = 43 slash 16 approx 2.69$で
  $ E_"min" = -2 (43 / 16)^2 times 13.6 "eV" approx -196.5 "eV" $
  です。実測の$-198.1$~eVより1.6~eV（0.8%）高く、ヘリウムと同じく上からの近似です。

  #strong[(2)]　$Z' = 1 - 5 slash 16 = 11 slash 16 approx 0.69$で
  $ E_"min" = -2 (11 / 16)^2 times 13.6 "eV" approx -12.9 "eV" $
  です。水素原子と離れた電子の$-13.6$~eVより高いので、この計算では、$"H"^-$が水素原子と電子に分かれないこと（束縛）は示せません。

  #strong[(3)]　実際の$"H"^-$では、1~つの電子は水素原子の1sとほぼ同じ広がりで原子核の近くにいて、もう1~つは遠くまで広がっています。この試しの関数は、2~つの電子に同じ広がり$a_0 slash Z'$を押しつけるので、この形を表せません。広がりを別々にし、電子を入れかえたものと足した関数を使うと、$-13.6$~eVより低い値が得られ、束縛が示せます。
]
]
