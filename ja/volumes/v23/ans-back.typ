#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [マクスウェル方程式から磁場の波動方程式を導くこと。波動方程式を満たしてもマクスウェル方程式を満たさない場の例を示すこと。斜めに進む平面電磁波の磁場を外積で求め、$bold(E)$、$bold(B)$、$hat(bold(k))$ の関係を確かめること。], back: [第1節（ステップ1・2・5、定理）、第2節（ステップ2・3、定理、式を読む、確認問題2.2）。])[
  #strong[(1)]　アンペール-マクスウェルの法則 $op("rot") bold(B) = mu_0 epsilon_0 partial bold(E) \/ partial t$ の回転をとり、時刻と場所の微分の順番を入れかえて、ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$ を使うと
  $ op("rot") (op("rot") bold(B)) = mu_0 epsilon_0 partial / (partial t) op("rot") bold(E) = -mu_0 epsilon_0 (partial^2 bold(B)) / (partial t^2) $
  です。左辺は、回転の回転の公式と $op("div") bold(B) = 0$ から $-nabla^2 bold(B)$ なので
  $ (partial^2 bold(B)) / (partial t^2) = c^2 nabla^2 bold(B), quad c^2 = 1 / (mu_0 epsilon_0) $
  です。

  #strong[(2)]　進む向きにそって振動する $bold(E) = E_0 cos(k z - c k t) bold(e)_z$ は、$op("div") bold(E) = -k E_0 sin(k z - c k t)$ が0でないので、ガウスの法則 $op("div") bold(E) = 0$ を満たしません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$bold(e)_y times bold(e)_x = -bold(e)_z$、$bold(e)_z times bold(e)_x = bold(e)_y$ なので
  $ bold(B) = 1 / c hat(bold(k)) times bold(E) = E_0 / (sqrt(2) c) cos(bold(k) dot bold(r) - omega t) (0, thin 1, thin -1) $
  です。$bold(E)$ は $x$ 成分だけ、$bold(B)$ は $x$ 成分が0なので $bold(E) dot bold(B) = 0$、$abs((0, 1, -1)) = sqrt(2)$ なので $abs(bold(B)) = abs(bold(E)) \/ c$ です。$bold(e)_x times bold(e)_y = bold(e)_z$、$bold(e)_x times (-bold(e)_z) = bold(e)_y$ から
  $ bold(E) times bold(B) = (E_0^2 cos^2(bold(k) dot bold(r) - omega t)) / (sqrt(2) c) (0, thin 1, thin 1) = (E_0^2 cos^2(bold(k) dot bold(r) - omega t)) / c hat(bold(k)) $
  で、$hat(bold(k))$ の向きです。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [位相の差から偏光の形と回る向きを決めること。直線偏光を円偏光に分けること。楕円偏光を偏光板に通した光の偏光と強度を求め、マリュスの法則を使うこと。], back: [第3節（ステップ2〜8、#study-ref("read-6")[解説例「円偏光を偏光板に通す」]、確認問題3.1・3.2）、第4節（ステップ3・4、定義、確認問題4.3）。])[
  #strong[(1)]　$delta = pi \/ 2$ は振幅の等しい円偏光で、$x$ から $y$ へ向かう向き、つまり進む向き（$+z$）に右ねじが進む向きに回ります。$delta = -pi \/ 2$ は、逆向きに回る円偏光です。$delta = pi \/ 3$ は楕円偏光で、$sin delta > 0$ なので、進む向きに右ねじが進む向きに回ります。楕円の式 $(E_x \/ E_0)^2 - (E_x \/ E_0)(E_y \/ E_0) + (E_y \/ E_0)^2 = 3 \/ 4$ は $x$ と $y$ を入れかえても変わらないので、軸は $x$ 軸と $plus.minus 45 degree$ の向きです。原点からの長さは $y = x$ の上で $sqrt(3 \/ 2) E_0$、$y = -x$ の上で $E_0 \/ sqrt(2)$ なので、長い軸は $45 degree$ の向きです。

  #strong[(2)]
  $ E_0 (1, 0, 0) = E_0 / 2 (1, ii, 0) + E_0 / 2 (1, -ii, 0) $
  です。$(E_0 \/ 2)(1, plus.minus ii, 0)$ の円偏光は、大きさ $E_0 \/ 2$ の電場が回るものです。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #strong[(3)]　複素振幅は $E_0 (1, ee^(ii pi \/ 3), 0)$ で、$abs(tilde(bold(E)))^2 = 2 E_0^2$ なので、強度は $I_0 = c epsilon_0 E_0^2$ です。透過軸 $hat(bold(p)) = (cos theta, sin theta, 0)$ を通ると、$tilde(bold(E)) dot hat(bold(p)) = E_0 (cos theta + ee^(ii pi \/ 3) sin theta)$ なので、透過軸の向きの直線偏光になります。$abs(cos theta + ee^(ii pi \/ 3) sin theta)^2 = 1 + 2 sin theta cos theta cos(pi \/ 3) = 1 + (1 \/ 2) sin 2 theta$ なので、強度は $I = (c epsilon_0 \/ 2) abs(tilde(bold(E)) dot hat(bold(p)))^2 = (I_0 \/ 2)(1 + (1 \/ 2) sin 2 theta)$ です。いちばん大きいのは $theta = 45 degree$（(1) の楕円の長い軸の向き）で、$3 I_0 \/ 4$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　マリュスの法則から $I cos^2 60 degree = (I_0 \/ 8)(1 + (1 \/ 2) sin 2 theta)$ です。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [平面電磁波のエネルギーの流れが $c u$ であることを示し、強い光の電場と磁場の大きさと、反射する鏡が受ける放射圧の力を求めること。], back: [第4節（ステップ1〜3・5・6、2つの定義、手が止まりやすいところ、確認問題4.1）。])[
  #strong[(1)]　$abs(bold(B)) = abs(bold(E)) \/ c$ なので、$B^2 \/ (2 mu_0) = E^2 \/ (2 mu_0 c^2) = epsilon_0 E^2 \/ 2$ で、$u = epsilon_0 E^2$ です。$bold(B) = hat(bold(k)) times bold(E) \/ c$ を入れ、三重積の公式と $bold(E) dot hat(bold(k)) = 0$ を使うと
  $ bold(S) = 1 / (mu_0 c) bold(E) times (hat(bold(k)) times bold(E)) = E^2 / (mu_0 c) hat(bold(k)) = c epsilon_0 E^2 hat(bold(k)) = c u hat(bold(k)) $
  です。

  #strong[(2)]　強度は $I = P \/ (pi r^2) = (1.0 times 10^3) \/ (pi times (1.0 times 10^(-3))^2) approx 3.2 times 10^8$~W/m² です（$P$ は出力、$r$ は円の半径）。電場と磁場の振幅は
  $ E_0 = sqrt((2 I) / (c epsilon_0)) approx sqrt((2 times 3.18 times 10^8) / (3.00 times 10^8 times 8.85 times 10^(-12))) approx 4.9 times 10^5 "V/m", quad B_0 = E_0 / c approx 1.6 times 10^(-3) "T" $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　圧力 $2 I \/ c$ に断面積をかけて、力は
  $ (2 P) / c = (2 times 1.0 times 10^3) / (3.00 times 10^8) approx 6.7 times 10^(-6) "N" $
  です。光は1秒あたり $P \/ c$ の運動量を運んできます。吸収する板は、それを受けとるだけですが、反射する鏡では、はね返る光が逆向きの運動量 $P \/ c$ を持ち去るので、鏡が1秒あたりに受けとる運動量は差の $2 P \/ c$ です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [光度から強度を求め、ちりが受ける放射圧の力を求めること。引力との比が距離によらないことから、小さなちりが太陽から押し出されることを説明すること。], back: [第4節（ステップ5・6、放射圧の定義、#study-ref("read-9")[解説例「太陽の光の圧力と光の帆」]）、第6巻第1節（万有引力の法則）。])[
  #strong[(1)]　距離 $R$ での強度は、光度を球面の面積で割った $I = L \/ (4 pi R^2)$ です。ちりは断面積 $pi r^2$ に当たる光をすべて吸収するので
  $ F_"光" = I / c pi r^2 = (L r^2) / (4 c R^2) $
  です（太陽から外向き）。

  #strong[(2)]　引力は、ちりの質量 $(4 pi r^3 \/ 3) rho$ を使って $F_"引" = G M (4 pi r^3 rho \/ 3) \/ R^2$ です。比は
  $ F_"光" / F_"引" = (L r^2 \/ (4 c R^2)) / (4 pi G M rho r^3 \/ (3 R^2)) = (3 L) / (16 pi c G M rho r) $
  で、$R^2$ が消えるので $R$ によりません。比が1になる半径は、$M rho = 4.0 times 10^33$~kg²/m³ を使って
  $ r = (3 L) / (16 pi c G M rho) = (3 times 3.8 times 10^26) / (16 pi times 3.00 times 10^8 times 6.67 times 10^(-11) times 4.0 times 10^33) approx 2.8 times 10^(-7) "m" $
  で、約 0.3 μm です。この半径は可視光の波長と同程度です。実際にちりが光をどれだけ吸収するかは波長や材質にもよるので、この値は模型での目安です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　放射圧による力も引力も $1 \/ R^2$ に比例し、向きは逆です。この模型では半径が小さいほど放射圧の影響が大きく、(2) で求めた半径より小さいと外向きの力が勝ちます。彗星を離れたちりは彗星より太陽から遠ざかる側に広がり、尾をつくります。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [物質中のマクスウェル方程式から波動方程式を導き、物質の中の速さ・波長・振動数を求めること。物質中のポインティングの定理を導き、強度を求めること。比誘電率が振動数によって変わることを説明すること。], back: [第5節（ステップ1〜6、定義、定理、確認問題5.1・5.2）、第6節（ステップ7）。])[
  #strong[(1)]　$bold(D) = epsilon bold(E)$、$bold(H) = bold(B) \/ mu$、$rho_"f" = 0$、$bold(J)_"f" = bold(0)$ から、$op("div") bold(E) = 0$、$op("rot") bold(E) = -partial bold(B) \/ partial t$、$op("rot") bold(B) = epsilon mu partial bold(E) \/ partial t$ です。ファラデーの法則の回転をとると
  $ op("rot") (op("rot") bold(E)) = -partial / (partial t) op("rot") bold(B) = -epsilon mu (partial^2 bold(E)) / (partial t^2) $
  です。回転の回転の公式で左辺を書き直します。$op("div") bold(E)=0$ なので、$nabla(op("div") bold(E))$ の項は消えます。両辺の符号を変えると
  $ nabla^2 bold(E) = epsilon mu (partial^2 bold(E)) / (partial t^2) $
  です。波動方程式で時間の2階微分にかかる係数は $1 \/ v^2$ なので、速さは
  $ v = 1 / sqrt(epsilon mu) = c / sqrt(epsilon_"r" mu_"r") = c / n $
  です。

  #strong[(2)]　水の中を進む速さは $v = c \/ n = (3.00 times 10^8) \/ 1.33 approx 2.26 times 10^8$~m/s です。静止した境目では両側で振動の周期がそろうので、振動数は真空と同じです。真空波長を $lambda_0$ とすると
  $ f = c / lambda_0 = (3.00 times 10^8) / (500 times 10^(-9)) = 6.0 times 10^14 " Hz" $
  です。1周期に進む距離が波長なので
  $ lambda = v / f = lambda_0 / n = 500 / 1.33 " nm" approx 376 " nm" $
  です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　ベクトル解析の公式 $op("div") (bold(E) times bold(H)) = bold(H) dot op("rot") bold(E) - bold(E) dot op("rot") bold(H)$ に、物質中のマクスウェル方程式を入れると
  $ op("div") (bold(E) times bold(H)) = -bold(H) dot (partial bold(B)) / (partial t) - bold(E) dot (partial bold(D)) / (partial t) - bold(J)_"f" dot bold(E) $
  です。ここでは $epsilon$ と $mu$ が一定なので、$bold(H) dot partial bold(B) \/ partial t = partial (bold(B) dot bold(H) \/ 2) \/ partial t$、$bold(E) dot partial bold(D) \/ partial t = partial (bold(E) dot bold(D) \/ 2) \/ partial t$ です。$u = (bold(E) dot bold(D) + bold(B) dot bold(H)) \/ 2$ として
  $ (partial u) / (partial t) + op("div") (bold(E) times bold(H)) = -bold(J)_"f" dot bold(E) $
  です。この問題では自由な電流がないため、右辺は0です。水の中での強度は
  $ I = 1 / 2 n c epsilon_0 E_0^2 = 1 / 2 times 1.33 times 3.00 times 10^8 times 8.85 times 10^(-12) times 50^2 approx 4.4 space "W/m"^2 $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　比誘電率 80 は、時間によらない電場の中で、極性分子である水の分子の向きがそろうことから生まれます。分子の向きの応答は、マイクロ波の振動数までしか追いつけず、1秒に $10^15$ 回ほど向きを変える光の電場には追いつけません。光に応答できるのは電子のずれだけで、その比誘電率は $1.33^2 approx 1.77$ です。屈折率を決めるのは、光の振動数での比誘電率です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [ローレンツ模型から電気感受率を導き、その虚部がエネルギーの吸収を表すことを示すこと。共鳴の近くの吸収の幅を求め、正常分散でプリズムの色の分かれ方を説明すること。], back: [第6節（ステップ1〜6、3つの定義、式を読む、図6.1、#study-ref("read-13")[解説例「ガラスのプリズム」]）、第3巻第9・10節（強制振動、複素表示の時間平均）。])[
  #strong[(1)]　$x = op("Re")[tilde(x) ee^(-ii omega t)]$ を入れると $(omega_0^2 - omega^2 - ii gamma omega) tilde(x) = -(e \/ m) tilde(E)$ です。双極子モーメントの複素振幅は $-e tilde(x)$ なので
  $ chi_"e" = (N (-e tilde(x))) / (epsilon_0 tilde(E)) = omega_"p"^2 / (omega_0^2 - omega^2 - ii gamma omega), quad omega_"p"^2 = (N e^2) / (epsilon_0 m) $
  です。

  #strong[(2)]　電子1個に電場がする仕事率は $(-e E) dot(x)$ で、1 m³ あたりでは $N (-e dot(x)) E = E partial P \/ partial t$ です（$P = -N e x$ は分極の $x$ 成分）。$partial P \/ partial t$ の複素振幅は $-ii omega epsilon_0 chi_"e" tilde(E)$ なので、時間平均は
  $ chevron.l E (partial P) / (partial t) chevron.r = 1 / 2 op("Re")[tilde(E) overline((-ii omega epsilon_0 chi_"e" tilde(E)))] = 1 / 2 omega epsilon_0 abs(tilde(E))^2 op("Re")[ii overline(chi_"e")] = 1 / 2 omega epsilon_0 (op("Im") chi_"e") abs(tilde(E))^2 $
  です（$overline(chi_"e") = chi' - ii chi''$ なら $op("Re")[ii overline(chi_"e")] = chi''$）。$op("Im") chi_"e" > 0$ は、電場が平均して電子に正の仕事をし、光のエネルギーが物質に吸収されることを表します。

  #colbreak()
  #strong[到達テスト 6　解答の続き]

  #strong[(3)]　共鳴の近くでは $omega_0^2 - omega^2 approx 2 omega_0 (omega_0 - omega)$、$gamma omega approx gamma omega_0$ なので
  $ op("Im") chi_"e" approx omega_"p"^2 / (2 omega_0) times (gamma \/ 2) / ((omega_0 - omega)^2 + gamma^2 \/ 4) $
  です。$abs(chi_"e")$ が小さいので $kappa approx op("Im") chi_"e" \/ 2$ です。この近似では $kappa$ は $omega = omega_0$ で最大です。最大の半分になるのは $(omega_0 - omega)^2 = gamma^2 \/ 4$、つまり $omega = omega_0 plus.minus gamma \/ 2$ なので、幅は $gamma$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　ガラスの電子の共鳴は、目に見える光より振動数の高い紫外線の領域にあります。共鳴より低い振動数では、$n^2 - 1 = omega_"p"^2 \/ (omega_0^2 - omega^2)$ は、$omega$ が $omega_0$ に近づくほど大きくなります。目に見える光の中で振動数がいちばん高い紫の光は、屈折率がいちばん大きいので、プリズムの面でいちばん大きく曲がります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [束縛されていない電子の集まりの屈折率から、群屈折率・位相速度・群速度を求めること。群速度でパルスの遅れと広がりを計算し、位相速度や群速度が $c$ をこえても問題がないことを説明すること。], back: [第6節（確認問題6.3）、第7節（ステップ1・3・4、定義、よくある誤解、確認問題7.2）。])[
  #strong[(1)]　$n^2 = 1 - omega_"p"^2 \/ omega^2$ を $omega$ で微分すると $n upright(d) n \/ upright(d) omega = omega_"p"^2 \/ omega^3$、つまり $omega upright(d) n \/ upright(d) omega = (1 - n^2) \/ n$ なので、群屈折率は $n_"g" = n + (1 - n^2) \/ n = 1 \/ n$ です。

  #strong[(2)]　位相速度は $v_"p" = c \/ n$、群速度は $v_"g" = c \/ n_"g" = c n$ です。積は $v_"p" v_"g" = c^2$ で、$0 < n < 1$ なので $v_"g" < c < v_"p"$ です。

  #strong[(3)]　20 MHz では $n = sqrt(1 - (9.0 \/ 20)^2) approx 0.893$ で、$L = 100$~km を進むのにかかる時間は
  $ L / (c n) = (1.00 times 10^5) / (3.00 times 10^8 times 0.893) approx 3.73 times 10^(-4) "s" $
  です。真空では $3.33 times 10^(-4)$~s なので、約 40 μs 遅れます。かかる時間は $(L \/ c)(1 \/ n)$ で、19 MHz では $1 \/ n approx 1.1355$、21 MHz では $1 \/ n approx 1.1068$ なので、到着時刻の差は $3.33 times 10^(-4) times 0.0287 approx 9.6 times 10^(-6)$~s です。

  振動数の低い成分ほど遅れて着くので、パルスは進むにつれて広がります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　位相速度は正弦波の山が進む速さです。この電離層では山が $c$ より速く進んでも、形をほぼ保つパルスは群速度 $c n<c$ で進みます。一方、共鳴付近で吸収や分散が強いと、山の位置は波形の変化によっても動きます。群速度が $c$ をこえても信号の先頭は $c$ をこえず、相対論と矛盾しません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [鏡のあいだの定在波の磁場を求め、とりうる波数を決めること。エネルギー密度の時間平均が一様で、エネルギーの流れの時間平均が0であることを示し、定在波がエネルギーをためる波であることを説明すること。], back: [第2節（ステップ3、確認問題2.3、よくある誤解）、第4節（ステップ1〜3）。])[
  #strong[(1)]　ファラデーの法則の $y$ 成分は $partial B_y \/ partial t = -partial E_x \/ partial z = -2 E_0 k cos(k z) sin(omega t)$ です。時刻で積分して
  $ bold(B) = (2 E_0 k) / omega cos(k z) cos(omega t) bold(e)_y = (2 E_0) / c cos(k z) cos(omega t) bold(e)_y $
  です。

  #strong[(2)]　$z = 0$ ではいつも $E_x = 0$ です。$z = L$ でもいつも $E_x = 0$ であるには $sin k L = 0$、つまり $k = m pi \/ L$（$m = 1, 2, 3, dots$）です。

  #strong[(3)]　$1 \/ (mu_0 c^2) = epsilon_0$ を使うと
  $ u = epsilon_0 / 2 E^2 + B^2 / (2 mu_0) = 2 epsilon_0 E_0^2 (sin^2 k z sin^2 omega t + cos^2 k z cos^2 omega t) $
  です。$chevron.l sin^2 omega t chevron.r = chevron.l cos^2 omega t chevron.r = 1 \/ 2$ なので、$chevron.l u chevron.r = epsilon_0 E_0^2 (sin^2 k z + cos^2 k z) = epsilon_0 E_0^2$ で、場所によりません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$bold(e)_x times bold(e)_y = bold(e)_z$ と、2倍角の公式から
  $ bold(S) = 1 / mu_0 bold(E) times bold(B) = (4 E_0^2) / (mu_0 c) sin k z cos k z sin omega t cos omega t thin bold(e)_z = c epsilon_0 E_0^2 sin(2 k z) sin(2 omega t) bold(e)_z $
  です。$chevron.l sin 2 omega t chevron.r = 0$ なので、時間平均は0です。電場が最大の時刻（$sin omega t = plus.minus 1$）には、エネルギーはすべて電場のもので、電場の腹（$sin k z = plus.minus 1$）に集まっています。

  4分の1周期あとには、すべて磁場のもので、磁場の腹（電場の節）に集まります。そのあいだ、$bold(S)$ がエネルギーを、となり合う腹のあいだで行ったり来たりさせていて、全体としては流れていきません。定在波は、エネルギーを運ばずにためる波です。
  ]
]
