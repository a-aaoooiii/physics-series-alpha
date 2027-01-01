#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [傾いた回路を通る磁束から運動起電力を求め、導線が受ける力を斜面にそった成分に分けること。終端速度で、重力の仕事がすべて熱に変わることを確かめること。], back: [第1節（ステップ3〜6、確認問題1.1）、第4節（ステップ4、確認問題4.2）])[
  #strong[(1)]　抵抗から棒までの、斜面にそった距離を $x$ とすると、回路が囲む面積は $ell x$ です。斜面の法線は鉛直と角 $theta$ をなすので、回路を通る磁束の大きさは $B ell x cos theta$ です。棒がすべり下りると $x$ が速さ $v$ で増えるので、起電力の大きさは
  $ abs(cal(E)) = abs((dif Phi) / (dif t)) = B ell v cos theta $
  です。

  #strong[(2)]　電流の大きさは $I = B ell v cos theta \/ R$ です。棒が受ける力 $I ell times B$ は、棒にも鉛直にも垂直なので水平で、大きさは $I ell B$ です。レンツの法則から、力は棒の運動を妨げる向き、つまり斜面の上の側へ向かう水平な向きです。斜面にそった成分は、斜面の上向きに
  $ I ell B cos theta = (B^2 ell^2 v cos^2 theta) / R $
  です（斜面に垂直な成分は、レールからの垂直抗力とつり合います）。

  #strong[(3)]　斜面にそった運動方程式は $m thin upright(d) v \/ upright(d) t = m g sin theta - B^2 ell^2 v cos^2 theta \/ R$ です。速さが一定になると左辺は0なので
  $ v_t = (m g R sin theta) / (B^2 ell^2 cos^2 theta) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　重力がする仕事率は $m g v_t sin theta$ です。抵抗で熱に変わる仕事率は
  $ I^2 R = (B^2 ell^2 v_t^2 cos^2 theta) / R = (B^2 ell^2 v_t cos^2 theta) / R times v_t = m g sin theta times v_t $
  で（(3) の式を使いました）、等しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [磁場のない場所の回路に生まれる起電力から電流を求めること。回路の各部分の電場の線積分を、オームの法則から求めること。誘導電場があると、2点のあいだの電場の線積分が道によって変わることを説明すること。], back: [第1節（ステップ1・2）、第2節（ステップ2・3、#study-ref("read-4")[解説例「ソレノイドを囲む輪」]）、第3節（手が止まりやすいところ）、第4節（ステップ1）])[
  #strong[(1)]　輪を通る磁束は $mu_0 n I S$ なので、起電力の大きさは $mu_0 n S k$ で、電流の大きさは
  $ I_"輪" = (mu_0 n S k) / (R_1 + R_2) $
  です。レンツの法則から、輪の電流は、ソレノイドの中の磁場の増加を妨げる向き、つまりソレノイドの電流と逆向きに回ります。

  #strong[(2)]　導線の中では、電荷を押す電場と電流がオームの法則で結ばれているので、抵抗 $R_1$ の半円にそって電流の向きにとった電場の線積分は $R_1 I_"輪"$、抵抗 $R_2$ の半円にそった線積分は $R_2 I_"輪"$ です。2つの和は $(R_1 + R_2) I_"輪" = mu_0 n S k$ で、輪を1周する電場の線積分の大きさが、輪を通る磁束の変わる割合に等しいというファラデーの法則と合います。

  #strong[(3)]　P から Q まで、抵抗 $R_1$ の半円を通ると $R_1 I_"輪"$ です。抵抗 $R_2$ の半円を通る道は、電流と逆向きにたどるので $-R_2 I_"輪"$ です。2つの道を合わせた閉じた道はソレノイドを囲み、その中の磁束が変わっているので、閉じた道の電場の線積分は0になりません。そのため、2点のあいだの電場の線積分は道によって変わり、P と Q のあいだに、道によらない「ポテンシャルの差」は決まりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　電荷を押しているのは、ソレノイドの中の磁場の変化にともなう誘導電場です。止まった電荷がつくる電場だけなら、輪を1周する線積分は0です。輪の中では電流の向きに $bold(J) = sigma bold(E)$ なので、電流が1つの向きに流れ続けるなら、1周の線積分は正でなければならず、矛盾します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [一様でない磁場の中の誘導電場を、円の循環から求め、微分形で確かめること。動きながら磁場も変わる回路でも、起電力が磁束の減る割合になることを確かめること。], back: [第3節（ステップ1・5・6、定理、確認問題3.1）])[
  #strong[(1)]　半径 $s$ の円を通る磁束は
  $ Phi(s, t) = integral_0^s B_0 (1 - s'^2 / a^2) g(t) times 2 pi s' dif s' = pi B_0 g(t) s^2 (1 - s^2 / (2 a^2)) $
  です。円を反時計回り（$hat(bold(n)) = bold(e)_z$）にたどると、循環は $2 pi s E_phi$ なので、$g$ の時間微分を $g'$ と書くと
  $ E_phi = -1 / (2 pi s) (partial Phi) / (partial t) = -(B_0 g' s) / 2 (1 - s^2 / (2 a^2)) $
  です。

  #strong[(2)]　$s E_phi = -(B_0 g' \/ 2)(s^2 - s^4 \/ (2 a^2))$ なので
  $ 1 / s (partial (s E_phi)) / (partial s) = -(B_0 g') / (2 s) (2 s - (2 s^3) / a^2) = -B_0 g' (1 - s^2 / a^2) = -(partial B_z) / (partial t) $
  で、微分形を満たします。

  #strong[(3)]　外の円を通る磁束は $Phi(a, t) = pi B_0 g a^2 \/ 2$ で $s$ によらないので
  $ E_phi = -1 / (2 pi s) (pi B_0 g' a^2) / 2 = -(B_0 g' a^2) / (4 s) $
  です。$s = a$ では $-B_0 g' a \/ 4$ で、(1) の式に $s = a$ を入れた $-(B_0 g' a \/ 2)(1 \/ 2)$ と一致します。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　輪を通る磁束は $Phi(s(t), t)$ なので
  $ (dif Phi) / (dif t) = (partial Phi) / (partial s) u + (partial Phi) / (partial t), quad (partial Phi) / (partial s) = 2 pi s B_z (s, t) $
  です（半径を $dif s$ 広げると、幅 $dif s$ の輪の面積 $2 pi s dif s$ の分だけ、磁束が増えます）。したがって起電力は
  $ cal(E) = -(dif Phi) / (dif t) = -2 pi s u B_z - (partial Phi) / (partial t) $
  です。輪の各点の速度は $bold(v) = u bold(e)_s$ なので、$bold(v) times bold(B) = u B_z (bold(e)_s times bold(e)_z) = -u B_z bold(e)_phi$ で、反時計回りにたどると
  $ integral.cont thin (bold(E) + bold(v) times bold(B)) dot dif bold(r) = 2 pi s E_phi - 2 pi s u B_z = -(partial Phi) / (partial t) - 2 pi s u B_z $
  で、一致します。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [輪の誘導電流を磁束の変化から求め、磁場の半径の向きの成分から、輪が受ける力を求めること。力の向きをレンツの法則で説明し、渦電流を断つと力が弱まることを説明すること。], back: [第4節（ステップ1・2・5・6、図4.1、確認問題4.1・4.3）、第19巻第6節（軸の近くの磁場）])[
  #strong[(1)]　輪を通る磁束は $pi b^2 B_z$ なので、電流の大きさは
  $ I_"輪" = (pi b^2) / R (partial B_z) / (partial t) $
  です。上向きの磁束が増えるので、レンツの法則から、電流は輪の内側に下向きの磁場をつくる向き、つまり上から見て時計回りに流れます。

  #strong[(2)]　輪の上では $B_s = -(b \/ 2) partial B_z \/ partial z > 0$ で、磁場は軸から遠ざかる向きの成分をもちます。時計回りの電流の小さな部分は $dif bold(l) = -b dif phi thin bold(e)_phi$ で、$-bold(e)_phi times bold(e)_s = bold(e)_z$ なので、$B_s$ からの力は $I_"輪" b B_s dif phi thin bold(e)_z$ で、上向きです（$B_z$ からの力は水平で、輪を1周すると打ち消し合います）。輪全体では
  $ F_z = I_"輪" times 2 pi b times B_s = (pi^2 b^4) / R (partial B_z) / (partial t) (-(partial B_z) / (partial z)) > 0 $
  です。

  #strong[(3)]　誘導電流は、輪を通る上向きの磁束の増加を妨げようとします。輪が上へ動くと、磁場の弱いところへ移り、磁束が減るので、増加を妨げられます。そのため、力は上向きです。電磁石の電流を減らしているときは、電流は逆向きになり、力は下向き（電磁石に引きつけられる向き）になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　円板では、中心を囲むどの半径の円にそっても渦電流が流れ、どれも上向きの力を受けます。半径の向きの切れ込みを入れると、渦電流が中心を囲む円にそって回れなくなり、切れ込みのあいだの細い部分の中で小さく回るだけになります。磁束の変化を妨げる電流がほとんど流れないので、力はずっと弱くなります。変圧器の芯を薄い板に分けて、渦電流の熱を減らすのと同じ考え方です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [求めやすい向きの磁束から相互インダクタンスを求め、動く回路の起電力と、回路のあいだの力を、相互インダクタンスで表すこと。流れた電荷が、磁束の変化の量だけで決まることを確かめること。], back: [第1節（ステップ6、定理）、第2節（ステップ5、確認問題2.1）、第5節（ステップ1・2、定理、確認問題5.2）、第19巻第5・10節（円電流の軸の上の磁場、磁気双極子が受ける力）])[
  #strong[(1)]　大きな導線の電流 $I_1$ がつくる、軸の上の磁場は $B_z = mu_0 I_1 b^2 \/ (2 (b^2 + z^2)^(3 \/ 2))$ です。小さな導線の上ではこの値で一定とみなせるので、磁束は $pi a^2 B_z$ で
  $ M(z) = (mu_0 pi a^2 b^2) / (2 (b^2 + z^2)^(3 \/ 2)) $
  です。

  #strong[(2)]　小さな導線を通る磁束は $Phi=M(z) I_1$。大きな導線の電流は一定ですが、距離が変わるので $M$ が変わります。
  $ (dif Phi)/(dif t) = I_1 (dif M)/(dif z) (dif z)/(dif t)= I_1 v (dif M)/(dif z). $
  (1) の式で $z$ による部分だけを微分すると
  $ dif/(dif z) (b^2+z^2)^(-3\/2)=-3/2 (b^2+z^2)^(-5\/2) dot 2z = -(3z)/((b^2+z^2)^(5\/2)). $
  $z>0$ で $M$ は小さくなり、磁束が減る向きです。電流 $I_1$ を正としたときの起電力の大きさは
  $ abs(I_1 (dif M) / (dif z) v) = (3 mu_0 pi a^2 b^2 z I_1 v) / (2 (b^2 + z^2)^(5 \/ 2)) $
  です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　小さな導線の磁気モーメントは $m = I_2 pi a^2$ で、大きな導線の磁場と同じ向きです。力は
  $ F_z = I_2 pi a^2 (dif B_z) / (dif z) = I_1 I_2 (dif) / (dif z) ((mu_0 pi a^2 b^2) / (2 (b^2 + z^2)^(3 \/ 2))) = I_1 I_2 (dif M) / (dif z) $
  です。$z > 0$ では $upright(d) M \/ upright(d) z < 0$ なので、力は大きな導線に近づく向き（引力）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　コイルの1回の輪を通る磁束は $M I_1$ なので、$N$ 回巻きのコイルでは $N M I_1$ です。小さなコイルの電流を $i$、自己インダクタンスを $L$ とすると、向きをそろえて
  $ R_"c" i + L (dif i)/(dif t) = -N M (dif I)/(dif t). $
  変化の前から十分後まで積分すると、自己誘導の項は $L(i_"後"-i_"前")=0$ です。右辺は $-N M(0-I_1)$。したがって流れる電荷の合計は
  $ (N M I_1) / R_"c" $
  で、電流を切る速さによりません。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [トロイダルコイルの磁場をアンペールの法則で求め、自己インダクタンスを磁束とエネルギーの2通りで求めること。数値で時定数とエネルギーを求めること。], back: [第5節（ステップ3〜6、確認問題5.1）、第6節（ステップ1〜5、#study-ref("read-10")[解説例「同軸ケーブルのインダクタンスをエネルギーから求める」]、確認問題6.1・6.2）、第19巻第8節（トロイダルコイル）])[
  #strong[(1)]　軸を中心とする半径 $s$（$a < s < b$）の円にアンペールの法則を使うと、円が囲む電流は $N I$ なので、$B times 2 pi s = mu_0 N I$、つまり $B = mu_0 N I \/ (2 pi s)$ です。

  #strong[(2)]　1回の輪を通る磁束は、芯の断面（幅 $b - a$、高さ $h$）で積分して
  $ integral_a^b (mu_0 N I) / (2 pi s) h dif s = (mu_0 N I h) / (2 pi) ln b / a $
  です。$N$ 回の輪の合計を $I$ で割ると
  $ L = (mu_0 N^2 h) / (2 pi) ln b / a $
  です。

  #strong[(3)]　芯の中の、半径 $s$ と $s + dif s$ のあいだの体積は $2 pi s h dif s$ なので
  $ U = integral_a^b 1 / (2 mu_0) ((mu_0 N I) / (2 pi s))^2 times 2 pi s h dif s = (mu_0 N^2 I^2 h) / (4 pi) ln b / a $
  で、$L I^2 \/ 2$ に等しくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　自己インダクタンスは
  $ L = 2 times 10^(-7) times 1000^2 times 0.020 times ln 1.4 approx 1.35 times 10^(-3) "H" $
  です。時定数は $L \/ R approx 1.35 times 10^(-3) \/ 2.0 approx 6.7 times 10^(-4)$~s です。十分時間がたつと電流は $6.0 \/ 2.0 = 3.0$~A で、エネルギーは $(1 \/ 2) times 1.35 times 10^(-3) times 3.0^2 approx 6.1 times 10^(-3)$~J です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [相互インダクタンスでつながった2つの回路の方程式を立て、和と差で分けて、2つの振動を求めること。和と差が別々に振動できる条件をエネルギーの条件と比べること。], back: [第5節（ステップ1・3）、第6節（ステップ6）、第7節（ステップ1・2）])[
  #strong[(1)]　回路1を通る磁束は $L I_1 + M I_2$ です。第7節ステップ1と同じく、回路1を電流の向きに1周すると、極板のあいだの線積分 $q_1 \/ C$ が、ファラデーの法則の $-upright(d) (L I_1 + M I_2) \/ upright(d) t$ に等しくなります。回路2も同じなので
  $ L (dif^2 q_1) / (dif t^2) + M (dif^2 q_2) / (dif t^2) + q_1 / C = 0, quad M (dif^2 q_1) / (dif t^2) + L (dif^2 q_2) / (dif t^2) + q_2 / C = 0 $
  です。

  #strong[(2)]　2つの式を足したものと、引いたものは
  $ (L + M) (dif^2 (q_1 + q_2)) / (dif t^2) + (q_1 + q_2) / C = 0, quad (L - M) (dif^2 (q_1 - q_2)) / (dif t^2) + (q_1 - q_2) / C = 0 $
  です。どちらも単振動の式で、角振動数は
  $ omega_+ = 1 / sqrt((L + M) C), quad omega_- = 1 / sqrt((L - M) C) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M > L$ だと、差の式は $upright(d)^2 (q_1 - q_2) \/ upright(d) t^2 = (q_1 - q_2) \/ ((M - L) C)$ となり、$q_1 - q_2$ の解は増える指数関数と減る指数関数の重ね合わせで、振動しません。

  $M=L$ では差の式が $(q_1-q_2) \/ C=0$ となり、差を自由に選べません。一方、和の式には $L+M=2L$ が残り、角振動数 $1 \/ sqrt(2L C)$ で振動できます。

  実際のコイルで $M>L$ を除く根拠は磁場のエネルギーです。$I_1=I$、$I_2=-I$（$I != 0$）なら $U=(L-M)I^2$ が負になってしまいます。第6節で、2つの回路のエネルギーが負にならないことから $M^2 <= L_1 L_2$ を示しました。ここでは $L_1 = L_2 = L$ なので $M <= L$ で、$M$ が $L$ を超えることはありません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [共鳴のときに、電場と磁場のエネルギーの和が一定になることを示し、Q値が、たくわえられたエネルギーと1周期に失うエネルギーの比で表せることを確かめること。自由な減衰と、電流の位相のずれを、Q値とインピーダンスから読むこと。], back: [第7節（ステップ2〜5、定義、#study-ref("read-13")[解説例「ラジオの同調回路」]、よくある誤解、確認問題7.2・7.3）、第3巻第7・9節（複素振幅の偏角と位相の遅れ）、第3巻第10節（Q値）])[
  #strong[(1)]　共鳴では $Z = R$ なので、$tilde(I) = cal(E)_0 \/ R$ は実数で、$I = (cal(E)_0 \/ R) cos omega_0 t$ です。$tilde(q) = ii tilde(I) \/ omega_0$ なので $q = (cal(E)_0 \/ (R omega_0)) sin omega_0 t$ です。$1 \/ (omega_0^2 C) = L$ を使うと
  $ U = q^2 / (2 C) + 1 / 2 L I^2 = (L cal(E)_0^2) / (2 R^2) (sin^2 omega_0 t + cos^2 omega_0 t) = (L cal(E)_0^2) / (2 R^2) $
  で、時間によりません。

  #strong[(2)]　共鳴のときの仕事率の平均は $chevron.l P chevron.r = (1 \/ 2)(cal(E)_0 \/ R)^2 R = cal(E)_0^2 \/ (2 R)$ です。したがって
  $ (omega_0 U) / (chevron.l P chevron.r) = omega_0 (L cal(E)_0^2) / (2 R^2) times (2 R) / cal(E)_0^2 = (omega_0 L) / R = Q $
  です。1周期 $2 pi \/ omega_0$ に失うエネルギーは $chevron.l P chevron.r times 2 pi \/ omega_0$ なので、$Q$ は「たくわえたエネルギー」と「1周期に失うエネルギー」の比の $2 pi$ 倍でもあります。

  #strong[(3)]　振幅は $ee^(-gamma t \/ 2)$（$gamma = R \/ L$）に比例するので、$1 \/ ee$ になるのは $t = 2 \/ gamma = 2 L \/ R$ のときです。$Q$ が大きいと $omega_1 approx omega_0$ なので、そのあいだの振動の回数は
  $ (omega_0 t) / (2 pi) = (omega_0 L) / (pi R) = Q / pi $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$omega < omega_0$ では $1 \/ (omega C) > omega L$ なので、$Z = R + ii (1 \/ (omega C) - omega L)$ の虚部は正で、偏角 $delta$ は $0 < delta < pi \/ 2$ です。$tilde(I) = cal(E)_0 \/ Z$ の偏角は $-delta$ なので
  $ I = op("Re") [abs(tilde(I)) ee^(-ii delta) ee^(-ii omega t)] = abs(tilde(I)) cos (omega t + delta) $
  です。起電力 $cal(E)_0 cos omega t$ が最大になる時刻（$omega t = 0$）より、時間 $delta \/ omega$ だけ早く、電流が最大になります。共鳴より低い角振動数では、コンデンサーの分が勝ち、電流が起電力より先に進みます。
  ]
]
