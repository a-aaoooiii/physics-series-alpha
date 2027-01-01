#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [一様に帯電した球の中の電場をガウスの法則で求めること。一様な電場の中の電気双極子が受けるトルクと、ポテンシャルエネルギーを思い出すこと。], back: [第17巻第5節（対称性による電場の計算）、第17巻第10節（電気双極子、トルクとエネルギー）。この巻では第1節（電子雲の模型と分極率）、第2節（一様に分極した球）で使います。])[
  #strong[(1)]　中心を同じくする半径 $r$ の球面で、ガウスの法則を使います。対称性から電場は中心から外向き（$rho > 0$ のとき）で、大きさは $r$ だけで決まります。球面の中の電荷は $rho (4 pi r^3 \/ 3)$ なので
  $ E times 4 pi r^2 = (rho (4 pi r^3 \/ 3)) / epsilon_0, quad E = (rho r) / (3 epsilon_0) $
  です。向きも含めて、$bold(E) = rho bold(r) \/ (3 epsilon_0)$ と書けます。

  #strong[(2)]　トルクは $bold(p) times bold(E)$ で、大きさは $p E sin theta$ です。$bold(p)$ を $bold(E)$ の向きへ回そうとします。ポテンシャルエネルギーは
  $ U = -bold(p) dot bold(E) = -p E cos theta $
  で、$bold(p)$ が $bold(E)$ と同じ向き（$theta = 0$）のとき最も低くなります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [ガウスの定理を具体的な場で確かめること。スカラー場とベクトル場の積の発散の公式を、成分の計算で確かめること。], back: [第15巻第3・4節（発散、ガウスの定理）、第16巻第7節（ベクトル解析の公式）。この巻では第2節（分極電荷の導き方）、第5節（仕事の書きかえ）、第6節（磁化電流の導き方）で使います。])[
  #strong[(1)]　球面の上では $bold(F) = R hat(bold(r))$ なので $bold(F) dot hat(bold(n)) = R$ で、流束は $R times 4 pi R^2 = 4 pi R^3$ です。ガウスの定理では、$op("div") bold(F) = 3$ を球の体積で積分して $3 times 4 pi R^3 \/ 3 = 4 pi R^3$ で、一致します。

  #strong[(2)]　$f bold(A) = (x^2 y, 0, x y z)$ なので、左辺は $2 x y + x y = 3 x y$ です。右辺では、$op("div") bold(A) = 2$ と $nabla f = (y, x, 0)$ から
  $ f op("div") bold(A) + bold(A) dot nabla f = 2 x y + x y = 3 x y $
  で、一致します。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [平行板コンデンサーの電場・静電容量・エネルギーを求め、エネルギーの変化から極板の力を求めること。], back: [第17巻第3節（平面の電場）、第18巻第2〜4節（静電容量、静電エネルギー、導体にはたらく力）。この巻では第3節（誘電体を満たしたコンデンサー）、第5節（誘電体のエネルギーと力）で使います。])[
  #strong[(1)]　極板の面電荷密度は $plus.minus Q \/ A$ で、2枚の極板の電場を重ね合わせると、極板のあいだの電場は正の極板から負の極板へ向かう向きに $E = Q \/ (epsilon_0 A)$、外では0です。ポテンシャルの差は $E d = Q d \/ (epsilon_0 A)$ なので、静電容量は
  $ C = Q / (E d) = (epsilon_0 A) / d $
  です。

  #strong[(2)]　エネルギー密度 $epsilon_0 E^2 \/ 2$ に、あいだの体積 $A d$ をかけて
  $ U = epsilon_0 / 2 (Q / (epsilon_0 A))^2 A d = (Q^2 d) / (2 epsilon_0 A) = Q^2 / (2 C) $
  です。

  #strong[(3)]　電荷が一定なら、(2) の $U$ は間隔 $d$ に比例して増えます。間隔を $Delta d$ 広げると、エネルギーは $Q^2 Delta d \/ (2 epsilon_0 A)$ 増えます。これは、引き合う力に逆らってする仕事 $F Delta d$ なので、引き合う力の大きさは
  $ F = Q^2 / (2 epsilon_0 A) $
  です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [電流の輪の磁気モーメントを思い出し、ソレノイドとトロイダルコイルの磁場をアンペールの法則で求めること。], back: [第19巻第10節（磁気モーメント）、第19巻第7・8節（アンペールの法則、対称性による磁場の計算、トロイダルコイル）。この巻では第6節（電子の運動と磁気モーメント、一様に磁化した円柱）、第7節（鉄心を入れたトロイダルコイル）、第8節（すき間のある鉄の輪）で使います。])[
  #strong[(1)]　磁気モーメントの大きさは、電流と輪の面積の積で $m = I pi a^2$ です。向きは、電流の回る向きに右ねじを回したときに進む向きです。

  #strong[(2)]　軸にそった長さ $L$ の辺を中と外にもつ長方形で、磁場の循環をとります。外の磁場は0、軸に垂直な辺では磁場が辺に垂直なので、循環は $B L$ です。長方形を通る電流は $n L I$ なので、$B L = mu_0 n L I$ から $B = mu_0 n I$ です。

  #strong[(3)]　コイルの中で、中心から距離 $r$ の円にそって循環をとると $B times 2 pi r$ で、円を通る電流は $N I$ です。したがって $B = mu_0 N I \/ (2 pi r)$ です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [マクスウェル方程式を書き、そこから電荷の保存を導くこと。], back: [第21巻第3節（マクスウェル方程式、電荷の保存）、第15巻第9節（連続の式）。この巻では第8節（物質中のマクスウェル方程式）で使います。])[
  #strong[(1)]
  $ op("div") bold(E) = rho / epsilon_0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 (partial bold(E)) / (partial t) $
  です。

  #strong[(2)]　4つめの式の発散をとります。回転の発散はいつも0なので
  $ 0 = mu_0 op("div") bold(J) + mu_0 epsilon_0 partial / (partial t) op("div") bold(E) = mu_0 (op("div") bold(J) + (partial rho) / (partial t)) $
  で、$partial rho \/ partial t + op("div") bold(J) = 0$ です。
]
]
