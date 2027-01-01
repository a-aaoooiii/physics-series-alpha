#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：真空（左）からガラス（右、n = 1.5）へ進む光の模式図。振動数は同じで、ガラスの中では波長が 1/n に縮む（振幅の変化と反射波は省く）。
// 波の形は、ある時刻の電場の x 成分。左は波長 1.5、右は 1.0（単位は図の cm）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 4.5
  rect((x0, -1.4), (8.6, 1.1), fill: c.blue-l, stroke: none)
  line((x0, -1.4), (x0, 1.1), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), (8.6, 0), stroke: (paint: c.sub, thickness: 0.4pt))
  let lam0 = 1.5
  let n = 1.5
  // 真空の部分と、ガラスの部分（境目で同じ値・同じ位相）
  curve(x => (x, 0.8 * calc.cos(2 * calc.pi * (x - x0) / lam0)), 0, x0, n: 120, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(x => (x, 0.8 * calc.cos(2 * calc.pi * n * (x - x0) / lam0)), x0, 8.6, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
  // 波長の目盛り
  let y1 = -0.95
  line((x0 - 2 * lam0, y1), (x0 - lam0, y1), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((x0 - 1.5 * lam0, y1 - 0.08), anchor: "north", lab(size: 8pt)[$lambda_0$])
  line((x0 + 2 * lam0 / n, y1), (x0 + 3 * lam0 / n, y1), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((x0 + 2.5 * lam0 / n, y1 - 0.08), anchor: "north", lab(size: 8pt)[$lambda_0 \/ n$])
  content((1.0, 1.15), anchor: "south", lab(size: 8pt)[真空（空気）])
  content((6.55, 1.15), anchor: "south", lab(size: 8pt)[ガラス（$n = 1.5$）])
  arr((0.3, 0.95), (1.5, 0.95), color: c.red, w: 0.9pt, s: 0.45)
})

#opener(no: 5, title: [物質中の電磁波], subtitle: [誘電体の中では、光は遅くなり、波長が縮む])

#goals(time: [70〜90分],
  [自由な電荷も電流もない一様な線形の物質の中で、物質中のマクスウェル方程式から波動方程式を導き、速さ $1 \/ sqrt(epsilon mu)$ と#strong[屈折率] $n = sqrt(epsilon_"r" mu_"r")$ を説明できる],
  [物質に入っても振動数は変わらず、波長が $1 \/ n$ になることを説明し、物質の中の平面電磁波（#strong[誘電体中の電磁波]）の電場と磁場の関係を使える],
  [物質中のポインティングの定理を導き、物質の中の光の強度 $I = n c epsilon_0 E_0^2 \/ 2$（$mu_"r" = 1$）を求められる],
)

#prereq[第22巻第3・4・7・8節（誘電率、透磁率、物質中のマクスウェル方程式、境界条件）、第1・2・4節（電磁波の波動方程式、平面電磁波、強度）、第16巻第7節（ベクトル解析の公式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ストローを水に入れると曲がって見え、虫めがねは光を集めます。どちらも、光が水やガラスの中で、空気の中より遅く進むことから起こります（屈折）。

この節では、第22巻で導いた物質中のマクスウェル方程式から、誘電体の中を進む電磁波を導きます。真空のときの計算が、ほとんどそのまま使えます。

#recall(src: [第22巻第3・4・7・8節、第1・2・4節、第16巻第7節])[
  - 物質中のマクスウェル方程式（第22巻第8節）：
    $ op("div") bold(D) = rho_"f", quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(H) = bold(J)_"f" + (partial bold(D)) / (partial t) $
    です。線形で等方な物質では $bold(D) = epsilon bold(E)$、$bold(B) = mu bold(H)$、$epsilon = epsilon_"r" epsilon_0$、$mu = mu_"r" mu_0$ です。
  - 境界条件（第22巻第4・8節）：2つの物質の境目で、$bold(E)$ と（自由な面電流がなければ）$bold(H)$ の接線成分はつながります。
  - 比誘電率と比透磁率（第22巻第3・7節）：比誘電率は、空気（1気圧）で 1.0006、石英ガラスで 3.8、水（20 ℃）で 80 です。光を通す物質の多くは、磁化率が $10^(-5)$ ほどで、$mu_"r" approx 1$ です。
  - 真空の電磁波（第1・2・4節）：ファラデーの法則とアンペール-マクスウェルの法則の回転をとって、速さ $c = 1 \/ sqrt(mu_0 epsilon_0)$ の波動方程式を導きました。平面電磁波は横波で $bold(B) = hat(bold(k)) times bold(E) \/ c$、強度は $I = c epsilon_0 E_0^2 \/ 2$ です。
  - ベクトル解析の公式（第16巻第7節）：
    $ op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E), quad op("div") (bold(E) times bold(H)) = bold(H) dot op("rot") bold(E) - bold(E) dot op("rot") bold(H) $
    です。
]

#part[物質の中の波動方程式]

#step(1, [真空と同じ形になる])[
  一様で線形、等方な物質を考えます。この節では吸収を無視し、扱う振動数の範囲で誘電率 $epsilon$ と透磁率 $mu$ を正の定数とします。自由な電荷も電流もないとします。

  $bold(D) = epsilon bold(E)$、$bold(H) = bold(B) \/ mu$ を入れると、物質中のマクスウェル方程式は
  $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = epsilon mu (partial bold(E)) / (partial t) $
  です。真空のマクスウェル方程式の $mu_0 epsilon_0$ を、$epsilon mu$ に置きかえた形です。
]

#step(2, [速さは $1 \/ sqrt(epsilon mu)$])[
  第1節とまったく同じ計算（ファラデーの法則の回転をとり、アンペール-マクスウェルの法則と $op("div") bold(E) = 0$ を使う）で
  $ (partial^2 bold(E)) / (partial t^2) = v^2 nabla^2 bold(E), quad (partial^2 bold(B)) / (partial t^2) = v^2 nabla^2 bold(B), quad v = 1 / sqrt(epsilon mu) = c / sqrt(epsilon_"r" mu_"r") $
  です。電磁波は、物質の中を速さ $v$ で進みます。
]

#definition(title: [定義　屈折率])[
  真空の中の光速と、物質の中の電磁波の速さの比
  $ n = c / v = sqrt(epsilon_"r" mu_"r") $
  を、その物質の#strong[屈折率]（refractive index）と呼びます。光を通す物質の多くでは $mu_"r" approx 1$ で、$n approx sqrt(epsilon_"r")$ です。
]

#theorem(title: [定理　誘電体中の電磁波])[
  自由な電荷も電流もない、一様な線形で等方な物質の中で、向き $hat(bold(k))$ に進む平面電磁波は横波で
  $ omega = c / n abs(bold(k)), quad bold(B) = n / c hat(bold(k)) times bold(E) $
  が成り立ちます。これを#strong[誘電体中の電磁波]と呼びます。
]

#readeq[
  - #strong[意味]：第2節の計算で $c$ を $v = c \/ n$ に置きかえたものです。磁場は、同じ電場の真空の波の $n$ 倍です。
  - #strong[単位]：$n$ は比なので単位をもちません。$n abs(bold(E)) \/ c$ の単位は、第2節と同じく T です。
  - #strong[確かめ]：真空（$epsilon_"r" = mu_"r" = 1$）では $n = 1$ で、第2節に戻ります。
  - #strong[符号]：ふつうの物質では $epsilon_"r" > 1$ なので $n > 1$ で、光は真空より遅く進みます。
]

#part[振動数と波長]

#block(breakable:false)[
#step(3, [振動数は変わらず、波長が縮む])[
  空気から水やガラスへ光が入るとき、境目の両側の場は、境目の条件（$bold(E)$ と $bold(H)$ の接線成分がつながる）を、どの時刻にも満たさなければなりません。

  片側が $cos omega_1 t$、もう片側が $cos omega_2 t$ で振動していたら、$omega_1 != omega_2$ ではすべての時刻で値をそろえられません。そのため、物質の中の波の角振動数は、入ってきた光と同じ $omega$ です。

  真空の中の波長を $lambda_0$、波数を $k_0 = omega \/ c$ とすると、物質の中では $abs(bold(k)) = n omega \/ c = n k_0$ なので
  $ lambda = (2 pi) / abs(bold(k)) = lambda_0 / n $
  です。物質の中では、振動数はそのままで、波長が $1 \/ n$ に縮みます（図5.1）。
]
]

#zu("5.1", fig51, [真空（左）からガラス（右、$n = 1.5$）へ進む光の、ある時刻の電場の模式図。振動数は同じで、ガラスの中では波長が $lambda_0 \/ n$ に縮む。境目で振幅が変わることと、反射する波は省いた。])

#align(center, table(columns: (auto, auto, auto), align: (left, right, right), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
  [物質], [屈折率 $n$（波長 589 nm）], [$sqrt(epsilon_"r")$（時間によらない場の $epsilon_"r"$）],
  [空気（1気圧）], [1.0003], [1.0003],
  [水], [1.33], [8.9],
  [石英ガラス], [1.46], [1.9],
  [ダイヤモンド], [2.42], [2.4],
))

#step(4, [表から言えること])[
  空気とダイヤモンドでは、屈折率と、時間によらない場の比誘電率から求めた $sqrt(epsilon_"r")$ が合います。ところが、水では 1.33 と 8.9、石英ガラスでは 1.46 と 1.9 で、大きく違います。

  水の比誘電率 80 は、時間によらない電場の中で、極性分子（水の分子）の向きがそろうことから生まれます。

  光の電場は1秒に $10^15$ 回ほど向きを変えるので、重い分子の向きは追いつけず、光に応答できるのは、軽い電子のずれだけです。

  石英ガラスの 3.8 にも、ケイ素と酸素のイオンがずれることによる分が入っていますが、重いイオンも光には追いつけません。

  比誘電率は、場の振動数によって変わるのです。光の屈折率を求めるときの $epsilon_"r"$ は、光の振動数での値です。

  このことは、次の節で、電子の運動の模型から調べます。
]

#example("read-11",split:false,title: [水の中の光])[
  真空の中で波長 589 nm の黄色の光が、水（$n = 1.33$）に入ります。水の中の速さと波長は
  $ v = c / n = (3.00 times 10^8) / 1.33 approx 2.26 times 10^8 "m/s", quad lambda = lambda_0 / n = 589 / 1.33 approx 443 "nm" $
  です。振動数は、真空でも水の中でも $f = c \/ lambda_0 approx 5.09 times 10^14$~Hz です。水の中の波長は、真空の中の青紫の光の波長に近くなりますが、色は振動数で決まるので、水の中でも黄色の光です。
]

#part[物質の中のエネルギーの流れ]

#step(5, [物質中のポインティングの定理])[
  公式 $op("div") (bold(E) times bold(H)) = bold(H) dot op("rot") bold(E) - bold(E) dot op("rot") bold(H)$ に、物質中のマクスウェル方程式を入れると
  $ op("div") (bold(E) times bold(H)) = -bold(H) dot (partial bold(B)) / (partial t) - bold(E) dot (partial bold(D)) / (partial t) - bold(J)_"f" dot bold(E) $
  です。ここでは $epsilon$ と $mu$ が定数なので、積の微分から
  $ bold(H) dot (partial bold(B)) / (partial t) = mu bold(H) dot (partial bold(H)) / (partial t) = partial / (partial t) ((bold(B) dot bold(H)) / 2), quad bold(E) dot (partial bold(D)) / (partial t) = partial / (partial t) ((bold(E) dot bold(D)) / 2) $
  です。したがって、$u = (bold(E) dot bold(D) + bold(B) dot bold(H)) \/ 2$、$bold(S) = bold(E) times bold(H)$ とおくと
  $ (partial u) / (partial t) + op("div") bold(S) = -bold(J)_"f" dot bold(E) $
  が成り立ちます。真空（$bold(D) = epsilon_0 bold(E)$、$bold(H) = bold(B) \/ mu_0$）では、$u$ と $bold(S)$ が、第4節で思い出した第21巻第4節の形に戻ります。
]

#block(breakable:false)[
#step(6, [物質の中の強度])[
  誘電体中の電磁波では $abs(bold(B)) = n abs(bold(E)) \/ c$ なので、$n^2 = epsilon_"r" mu_"r"$ と $mu_0 c^2 = 1 \/ epsilon_0$ を使うと
  $ (bold(B) dot bold(H)) / 2 = B^2 / (2 mu) = (n^2 E^2) / (2 mu_"r" mu_0 c^2) = (epsilon_"r" epsilon_0 E^2) / 2 = (bold(E) dot bold(D)) / 2 $
  で、ここでも電場と磁場のエネルギーは等しく、$u = epsilon E^2$ です。第4節と同じ計算で $bold(S) = v u hat(bold(k))$ となり、エネルギーは速さ $v$ で運ばれます（この節では $epsilon$ と $mu$ が振動数によらないとしています。よるときは $u$ の式が変わり、吸収の小さいところでは、エネルギーは第7節の群速度で運ばれます。下の強度の式は変わりません）。

  振幅 $E_0$ の直線偏光の強度は、$mu_"r" = 1$（$epsilon_"r" = n^2$）のとき
  $ I = v chevron.l u chevron.r = c / n times (n^2 epsilon_0 E_0^2) / 2 = 1 / 2 n c epsilon_0 E_0^2 $
  です。同じ電場の振幅でも、物質の中の光は、真空の光の $n$ 倍のエネルギーを運びます。
]
]

#misread[
  「光が水に入ると、波長が変わるので、色も変わる」は誤りです。光の色は振動数で決まり、振動数は物質に入っても変わりません。

  物質の中で変わるのは、速さと波長です。プールの中で目を開けても、物の色が変わって見えないのはこのためです。
]

#stuck[
  #qa(
    [光が物質の中で遅くなるのは、光が原子にぶつかって、止まったり進んだりをくり返すからですか。],
    [そうではありません。光の電場が原子の中の電子をゆさぶると、電子は同じ振動数で振動し、それ自身が電磁波を出します。入ってきた光と、たくさんの電子が出した電磁波を重ねたものが、物質の中の光です。重ねた波の位相がゆっくり進むので、速さが $c \/ n$ に見えます。物質中のマクスウェル方程式は、この重ね合わせを、分極 $bold(P)$ と $epsilon$ にまとめて扱っています。],
  )
]

#summary[物質の中の電磁波の速さは $c \/ n$ で、屈折率は $n = sqrt(epsilon_"r" mu_"r")$ です。\ 物質に入っても振動数は変わらず、波長が $1 \/ n$ になります。]

#exercise("E5-0", [比透磁率が1でない物質],kind:[例題])[
一様で線形、等方な物質の中を、振動数 50 MHz の平面電磁波が $+y$ 向きに進みます。比誘電率は 4、比透磁率は 2.25 で、吸収はありません。

ある点で電場の大きさが最大になり、電場が $60 bold(e)_z$ V/m になるときの磁場と、この波の波長を求めてください。

$c=3.00 times 10^8$~m/s とします。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  真空の中で波長 633 nm の光が、屈折率 1.50 のガラスに入ります。分散は無視し、$c=3.00 times 10^8$~m/s とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ガラスの中の速さ、波長、振動数を求めなさい。],
    [(2)　厚さ $1.0$~cm のガラス板に垂直に入って通りぬけるのにかかる時間は、同じ厚さの真空を進む時間より、どれだけ長いですか。],
  )
]

#exercise("s5.2", [5.2])[
  水（$n = 1.33$、$mu_"r" = 1$）の中を、電場の振幅 $E_0 = 1.0 times 10^2$~V/m の直線偏光の平面電磁波が進みます。分散は無視し、$c=3.00 times 10^8$~m/s、$epsilon_0=8.85 times 10^(-12)$~F/m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁場の振幅を求めなさい。],
    [(2)　電場と磁場のエネルギー密度の時間平均が等しいことを確かめ、強度を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  同じ強度 $I$ の直線偏光の平面電磁波が、真空の中と、屈折率 $n$ のガラス（$mu_"r" = 1$）の中を進みます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　同じ強度のとき、ガラスの中の電場の振幅は、真空の中の何倍ですか。$n = 1.5$ のときの値も求めなさい。],
    [(2)　同じ強度のとき、磁場の振幅はそれぞれいくらですか。],
  )
]

#exercise("s5.4", [5.4])[
  自由な電荷も電流もない一様で線形、等方な物質を考えます。誘電率と透磁率を正の定数とします。磁場 $bold(B)$ も波動方程式を満たすことを物質中のマクスウェル方程式から導き、その速さを $epsilon_"r"$、$mu_"r"$、$c$ で表しなさい。
]

#deepdive[
  ステップ3の境目の条件を、入射・反射・透過の3つの波について書くと、屈折の法則（スネルの法則）と、反射する光の割合が求まります。

  これは第24巻第1・2節「反射と屈折の法則」「フレネルの式」で扱います。また、電子が出す電磁波の重ね合わせで、物質の中の光が遅くなるしくみは、第28巻第6節「散乱」の考え方につながります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([物質中のマクスウェル方程式から波動方程式を導き、屈折率を説明できる], [ステップ1・2・4、定義、表、式を読む、手が止まりやすいところ、確認問題5.4]),
  ([振動数が変わらず波長が $1 \/ n$ になることを説明し、物質の中の電場と磁場の関係を使える], [ステップ3、定理、式を読む、図5.1、#study-ref("read-11")[解説例「水の中の光」]、よくある誤解、確認問題5.1・5.2]),
  ([物質中のポインティングの定理を導き、物質の中の強度を求められる], [ステップ5・6、確認問題5.2・5.3]),
)

#nextsec([第6節　分散と吸収])[
  ステップ4で、比誘電率が場の振動数によって変わることを見ました。次の節では、原子の中の電子をばねにつながれた粒子とみる模型で、比誘電率の振動数による変わり方を求め、プリズムで光が色に分かれることと、物質が光を吸収することを説明します。
]
]
