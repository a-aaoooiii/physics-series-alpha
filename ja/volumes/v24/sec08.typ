#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：(a) 長方形の導波管の断面（a × b）と、いちばん簡単な波（TE10）のある瞬間の電場 E_y ∝ sin(πx/a)（青）。
// (b) 上から見た図（横が z、縦が x）。TE10 の波は、壁のあいだを角 θ で斜めに往復する2つの平面波の重ね合わせ（赤）。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 2.6
  let Bh = 1.3
  // (a) 断面
  rect((0, 0), (A, Bh), stroke: (paint: c.ink, thickness: 1.4pt))
  for i in range(8) {
    let x = 0.16 + i * (A - 0.32) / 7
    let len = 0.95 * calc.sin(calc.pi * x / A)
    if len > 0.12 {
      arr((x, (Bh - len) / 2), (x, (Bh + len) / 2), color: c.blue, w: 0.8pt, s: 0.35)
    }
  }
  line((0, -0.25), (A, -0.25), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((A / 2, -0.3), anchor: "north", lab(size: 8pt)[$a$])
  line((-0.25, 0), (-0.25, Bh), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.3, Bh / 2), anchor: "east", lab(size: 8pt)[$b$])
  arr((A + 0.25, 0), (A + 0.75, 0), color: c.sub, w: 0.5pt, s: 0.35)
  content((A + 0.8, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((A + 0.25, 0), (A + 0.25, 0.5), color: c.sub, w: 0.5pt, s: 0.35)
  content((A + 0.25, 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((A / 2, -0.75), anchor: "north", lab(size: 8.5pt)[(a)　断面と電場])
  // (b) 上から見た図
  let ox = 4.4
  let L = 4.4
  let th = 41deg
  let wall = (paint: c.ink, thickness: 1.4pt)
  line((ox, 0), (ox + L, 0), stroke: wall)
  line((ox, Bh), (ox + L, Bh), stroke: wall)
  let dz = Bh / calc.tan(th)
  let pts = ((ox, 0), (ox + dz, Bh), (ox + 2 * dz, 0), (ox + 3 * dz, Bh))
  for i in range(3) {
    let p = pts.at(i)
    let q = pts.at(i + 1)
    let m = ((p.at(0) + q.at(0)) / 2, (p.at(1) + q.at(1)) / 2)
    arr(p, m, color: c.red, w: 0.9pt, s: 0.4)
    line(m, q, stroke: (paint: c.red, thickness: 0.9pt))
  }
  line((ox, 0), (ox + 0.9, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((ox, 0), start: 0deg, stop: th, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.72, 0.22), lab(size: 8pt)[$theta$])
  arr((ox, -0.35), (ox + L, -0.35), color: c.sub, w: 0.5pt, s: 0.35)
  content((ox + L + 0.05, -0.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((ox - 0.08, Bh / 2), anchor: "east", lab(size: 8pt)[$a$])
  content((ox + L / 2, -0.75), anchor: "north", lab(size: 8.5pt)[(b)　上から見た図])
})

#opener(no: 8, title: [導波管], subtitle: [金属の管の中を進む電磁波には、通れる振動数の下限がある])

#goals(time: [80〜100分],
  [完全導体の壁で囲んだ長方形の管の中で、壁での電場の条件から、#strong[導波管]を進むいちばん簡単な電磁波の形と、分散関係 $k_z^2 = omega^2 \/ c^2 - (pi \/ a)^2$ を求められる],
  [#strong[遮断振動数]より低い振動数の電磁波は管を進めないことを示し、いろいろな形の波の遮断振動数を計算できる],
  [導波管の中の波を、壁のあいだを斜めに往復する2つの平面波の重ね合わせとみて、群速度 $c cos theta$ と、位相速度との関係 $v_"p" v_"g" = c^2$ を説明できる],
)

#prereq[第7節（完全導体での反射）、第3節（エバネッセント波）、第23巻第1・2・7節（電磁波の波動方程式、平面電磁波、群速度）、第22巻第4・8節（境界条件）、第20巻第3節（ファラデーの法則の微分形）、第11巻第5節（定在波と境界条件）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

レーダーや電子レンジでは、強いマイクロ波を、発生させる場所から使う場所まで、金属の管で送ります。

この管を導波管と呼びます。中は空っぽなのに、電磁波は管にそって、外にもれずに進みます。ところが、管が細すぎると、電磁波はまったく進めなくなります。

第7節で見たように、よい導体の壁は電磁波をほとんど反射し、壁の表面で電場の接線成分をほぼ0にします。

この節では、壁でのこの条件を満たす電磁波を、波動方程式から求めます。第11巻第5節で、両端を止めた弦の定在波の波長が、弦の長さで決まったのと同じことが、管の断面で起こります。

#recall(src: [第7節、第3節、第23巻第1・2・7節、第22巻第4・8節、第20巻第3節、第11巻第5節])[
  - 完全導体（第7節）：電気伝導度が限りなく大きい導体の中には、時間とともに変わる電場も磁場も入りません。表面のすぐ外では、境界条件（第22巻第4・8節）から、電場の接線成分と磁場の法線成分が0です。表面には電荷と電流があってよいので、電場の法線成分と磁場の接線成分は0でなくてかまいません。
  - 電磁波の波動方程式（第23巻第1節）：真空の中の電場の各成分 $E$ は
    $ nabla^2 E = 1 / c^2 (partial^2 E) / (partial t^2) $
    を満たし、さらに $op("div") bold(E) = 0$ です。磁場は、ファラデーの法則の微分形（第20巻第3節）
    $ op("rot") bold(E) = -(partial bold(B)) / (partial t) $
    から決まります。
  - 定在波（第11巻第5節）：両端 $x = 0$、$x = a$ を止めた弦の定在波は $sin(m pi x \/ a)$（$m = 1, 2, dots$）の形で、波数は $m pi \/ a$ に限られます。
  - 群速度（第23巻第7節）：角振動数 $omega$ と波数 $k$ の関係から、波のかたまり（とエネルギー）の進む速さは $v_"g" = upright(d) omega \/ upright(d) k$ で、山の進む速さ（位相速度）は $v_"p" = omega \/ k$ です。
  - エバネッセント波（第3節）：波数の成分が純虚数 $ii kappa$ になると、場は $ee^(-kappa z)$ で減り、波として進みません。
]

#part[管の中の電磁波]

#step(1, [壁の条件])[
  断面が $a times b$（$a >= b$）の長方形の管を考えます。管の中は真空で、壁は完全導体とし、$0 < x < a$、$0 < y < b$ が管の中、$z$ 軸が管の向きです。

  $z$ の向きに進む角振動数 $omega$ の波を、$ee^(ii (k_z z - omega t))$ の形で探します。壁の上では、電場の接線成分と磁場の法線成分が0でなければなりません。
]

#block(breakable:false)[
#step(2, [いちばん簡単な波])[
  電場が $y$ の向きだけを向き、$x$ だけによる形
  $ tilde(bold(E)) = E_0 sin((pi x) / a) dot upright(e)^(ii (k_z z - omega t)) bold(e)_y $
  を試します（チルダをつけた量は複素数の場で、実際の場はその実部です）。
  - $op("div") bold(E) = partial E_y \/ partial y = 0$ です（$E_y$ は $y$ によりません）。
  - $x = 0$ と $x = a$ の壁では、$E_y$ は接線成分ですが、$sin 0 = sin pi = 0$ なので0です。$y = 0$ と $y = b$ の壁では、$E_y$ は法線成分なので0でなくてかまいません。
  - 波動方程式に入れると、$partial^2 \/ partial x^2$ が $-(pi \/ a)^2$、$partial^2 \/ partial z^2$ が $-k_z^2$、$partial^2 \/ partial t^2$ が $-omega^2$ をかけるので
  $ -(pi / a)^2 - k_z^2 + omega^2 / c^2 = 0, quad k_z^2 = omega^2 / c^2 - (pi / a)^2 $
  です。$x$ の向きには、両端を止めた弦（第11巻第5節）と同じ定在波 $sin(pi x \/ a)$ が立ち、そのぶん $z$ の向きの波数が小さくなります。

  磁場は、ファラデーの法則 $op("rot") tilde(bold(E)) = ii omega tilde(bold(B))$ から決まります。
  $ op("rot")(E_y bold(e)_y) = (-(partial E_y) / (partial z), thin 0, thin (partial E_y) / (partial x)) $
  なので、$ii omega$ で割ると（$1 \/ ii = -ii$）
  $ tilde(B)_x = -k_z / omega E_0 sin((pi x) / a) dot upright(e)^(ii (k_z z - omega t)), quad tilde(B)_z = -ii pi / (omega a) E_0 cos((pi x) / a) dot upright(e)^(ii (k_z z - omega t)) $
  です。$x = 0$、$a$ の壁の法線成分 $B_x$ は $sin$ のおかげで0、$y$ の壁の法線成分 $B_y$ ははじめから0で、条件はすべて満たされます。

  電場は進む向きに垂直ですが、磁場には進む向きの成分 $B_z$ があります。このような波を TE 波（transverse electric）と呼び、この形を $"TE"_10$ 波と書きます（図8.1(a)）。
]
]

#zu("8.1", fig81, [(a) 長方形の導波管の断面です。青い矢印はある瞬間の $"TE"_10$ 波の電場です。電場は $y$ 方向を向き、大きさは $sin(pi x \/ a)$ に比例します。(b) 管を上から見た図です。壁の間を角 $theta$ で斜めに進む2つの平面波を重ねると、$"TE"_10$ 波になります。])

#step(3, [通れる振動数の下限])[
  $k_z$ が正の実数になるのは $omega > c pi \/ a$ のときだけです。等号のときは $k_z=0$ で、管に沿ってエネルギーを運びません。$omega < c pi \/ a$ では $k_z^2 < 0$ で、$k_z = ii kappa$、$kappa = sqrt((pi \/ a)^2 - omega^2 \/ c^2)$ です。場は $ee^(-kappa z)$ で減り、第3節のエバネッセント波と同じく、波として管を進めません。進めるかどうかの境は
  $ omega_"c" = (c pi) / a, quad f_"c" = c / (2 a) $
  です。真空の中の波長 $c \/ f$ が $2 a$ より短い、つまり、管の幅に半波長が入るときだけ、電磁波は管を進めます。
]

#definition(title: [定義　導波管と遮断振動数])[
  中が空で、まわりを導体の壁で囲んだ管の中を、電磁波を進ませるものを#strong[導波管]（waveguide）と呼びます。

  管を進む波には、それより低い振動数では進めなくなる下限があり、これを#strong[遮断振動数]（cutoff frequency）と呼びます。

  断面が $a times b$ の長方形の管の $"TE"_10$ 波では
  $ f_"c" = c / (2 a) $
  です。
]

#readeq[
  - #strong[意味]：管の中では、波数ベクトルの断面の成分が、壁の条件で $pi \/ a$ に決まってしまいます。残りの $z$ 成分は $sqrt(omega^2 \/ c^2 - (pi \/ a)^2)$ で、振動数が低いと実数になりません。
  - #strong[単位]：$c \/ (2 a)$ は (m/s)/m = 1/s で、振動数の単位です。
  - #strong[確かめ]：$a -> infinity$（壁がとても遠い）なら $f_"c" -> 0$ で $k_z -> omega \/ c$、真空の中の平面電磁波に戻ります。
]

#block(breakable:false)[
#step(4, [ほかの形の波])[
  $x$ と $y$ の両方の向きに定在波が立つ形もあります。整数 $m$、$p$（どちらも0以上で、両方とも0ではない）について
  $ tilde(E)_x = A cos((m pi x) / a) sin((p pi y) / b) dot upright(e)^(ii (k_z z - omega t)), quad tilde(E)_y = B sin((m pi x) / a) cos((p pi y) / b) dot upright(e)^(ii (k_z z - omega t)) $
  とおきます。$tilde(E)_x$ は $y = 0$、$b$ の壁の接線成分ですが $sin$ で0、$tilde(E)_y$ は $x = 0$、$a$ の壁で0です。両方の添字が正のときは $op("div") bold(E) = 0$ から $(m pi \/ a) A + (p pi \/ b) B = 0$ で、波動方程式から
  $ k_z^2 = omega^2 / c^2 - ((m pi) / a)^2 - ((p pi) / b)^2 $
  です。片方の添字が0なら電場の一方の成分が消え、残る成分だけで発散は0です。添字の $m$、$p$ は $x$ と $y$ の向きに並ぶ半波長の数で（ステップ2 は $m = 1$、$p = 0$）、この $"TE"_(m p)$ 波の遮断振動数は
  $ f_(m p) = c / 2 sqrt((m / a)^2 + (p / b)^2) $
  です。電場が進む向きの成分をもつ TM 波（transverse magnetic）も、同じ式の遮断振動数をもちます（$E_z$ はどの壁でも接線成分なので、$m$、$p$ は1以上です）。

  $a > b$ なら、いちばん低いのは $"TE"_10$ 波の $c \/ (2 a)$ です。
]
]

#example("read-18",split:false,title: [X バンドの導波管])[
  断面が $a = 22.86$~mm、$b = 10.16$~mm の導波管（レーダーなどで使う規格の1つ）の遮断振動数は
  $ f_10 = c / (2 a) approx 6.56 "GHz", quad f_20 = c / a approx 13.1 "GHz", quad f_01 = c / (2 b) approx 14.8 "GHz" $
  です。6.56 GHz から 13.1 GHz のあいだでは、$"TE"_10$ 波だけが進みます。1つの形の波だけを送れるので、この範囲（実際には 8〜12 GHz）で使われます。10 GHz では
  $ k_z = sqrt(((2 pi times 10^10) / (3.00 times 10^8))^2 - (pi / 0.02286)^2) approx sqrt(209.4^2 - 137.4^2) approx 158 "rad/m" $
  で、管の中の波長は $2 pi \/ k_z approx 39.8$~mm です。真空の中の波長 $30.0$~mm より長くなります。
]

#part[斜めに往復する平面波]

#block(breakable:false)[
#step(5, [2つの平面波に分ける])[
  $"TE"_10$ 波の $sin(pi x \/ a) = (ee^(ii pi x \/ a) - ee^(-ii pi x \/ a)) \/ (2 ii)$ を使うと
  $ sin((pi x) / a) dot upright(e)^(ii (k_z z - omega t)) = 1 / (2 ii) (ee^(ii (pi x \/ a + k_z z - omega t)) - ee^(ii (-pi x \/ a + k_z z - omega t))) $
  です。2つの項は、波数ベクトルが $(plus.minus pi \/ a, thin 0, thin k_z)$ の平面波です。その大きさは、分散関係から $sqrt((pi \/ a)^2 + k_z^2) = omega \/ c$ で、どちらも真空の中を速さ $c$ で進む平面電磁波です。

  2つの平面波は、$z$ 軸と角 $theta$（$cos theta = c k_z \/ omega$）をなし、壁ではね返るたびに、一方からもう一方へ入れかわります（図8.1(b)）。

  完全導体の壁での反射で電場が逆向きになる（第7節）ことが、2つの項の間のマイナスの符号です。
]
]

#step(6, [群速度と位相速度])[
  分散関係 $omega^2 = c^2 (k_z^2 + (pi \/ a)^2)$ を $k_z$ で微分すると、$2 omega thin upright(d) omega = 2 c^2 k_z thin upright(d) k_z$ なので
  $ v_"g" = (upright(d) omega) / (upright(d) k_z) = (c^2 k_z) / omega = c cos theta, quad v_"p" = omega / k_z = c / (cos theta), quad v_"p" v_"g" = c^2 $
  です。エネルギーは、斜めに往復する平面波とともに速さ $c$ で進みますが、管にそって進むのはその $cos theta$ 倍で、$c$ より遅くなります。

  遮断振動数に近づくと $theta -> 90 degree$ で、平面波は壁のあいだをまっすぐ往復するだけになり、$v_"g" -> 0$ です。

  #study-ref("read-18")[解説例「X バンドの導波管」]の幅22.86~mmの管に10~GHzの波を通すと、 $cos theta = c k_z \/ omega approx 158 \/ 209.4 approx 0.755$ で、$v_"g" approx 0.755 c$、$v_"p" approx 1.32 c$ です。
]

#stuck[
  #qa(
    [位相速度が $c$ をこえるのは、相対論に反しませんか。],
    [反しません。位相速度は、管にそって山の位置が動く速さで、エネルギーや信号を運ぶ速さではありません。海岸に斜めに打ち寄せる波で、波の山と岸の交わる点が、波そのものより速く岸にそって走るのと同じです。エネルギーや信号は群速度 $v_"g" = c cos theta < c$ で進みます（第23巻第7節）。],
  )
]

#misread[
  「中が空の管なので、どんな振動数の電磁波でも通る」は誤りです。管の幅 $a$ に対して、真空の中の波長が $2 a$ より長い電磁波（振動数が $c \/ (2 a)$ より低い電磁波）は、管の中で指数関数で減り、進めません。

  光が細い金属の管でも通りぬけるのは、波長が $10^(-6)$~m ほどととても短く、遮断振動数がずっと低いからです。
]

#summary[導波管の中では、壁の条件で断面に定在波が立ち、$k_z^2 = omega^2 \/ c^2 - (pi \/ a)^2$ となって、遮断振動数より下では進めません。波は斜めに往復する平面波で、$v_"p" v_"g" = c^2$ です。]

#exercise("E8-0", [1つの形だけが進む範囲],kind:[例題])[
完全導体の壁をもつ長方形の導波管の中は真空です。管の向きを $z$ 軸とし、断面の幅は $x$ 方向に30~mm、高さは $y$ 方向に20~mmです。

$"TE"_10$ 波だけが進める振動数の範囲を不等式で表してください。$c=3.00 times 10^8$~m/sとします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  中が真空で壁が完全導体の長方形導波管を考えます。管の向きを $z$ 軸とします。断面の幅と高さが順に $a = 22.86$~mm、$b = 10.16$~mm の導波管に、振動数 $12.0$~GHz のマイクロ波を通します（$c = 3.00 times 10^8$~m/s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　進めるのは、$"TE"_10$、$"TE"_20$、$"TE"_01$ 波のうちどれですか。],
    [(2)　$"TE"_10$ 波の $k_z$、管の中の波長、平面波が $z$ 軸となす角 $theta$、群速度、位相速度を求め、$v_"p" v_"g" = c^2$ を確かめなさい。],
  )
]

#exercise("s8.2", [8.2])[
  幅10~mで高さが幅より低いトンネルを、壁が完全導体で中が真空の長方形導波管とみなします。幅を $x$ 方向、奥を $+z$ 方向とし、$"TE"_10$ 波を考えます。$c=3.00 times 10^8$~m/sとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　いちばん低い遮断振動数を求めなさい。],
    [(2)　振動数 1 MHz の AM ラジオの電波の、減り方の定数 $kappa$ を求めなさい。トンネルを 100 m 進むと、振幅は何倍になりますか。80 MHz の FM ラジオの電波はどうですか。],
  )
]

#exercise("s8.3", [8.3])[
  幅 $a$、高さ $b$ の長方形導波管の両端を、$z = 0$ と $z = L$ の導体の壁でふさいで、箱にします。壁はすべて完全導体で、中は真空です。幅を $x$ 方向、高さを $y$ 方向とし、$c=3.00 times 10^8$~m/sとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$+z$ と $-z$ の向きに進む $"TE"_10$ 波を重ね、$z = 0$ と $z = L$ でも電場の接線成分が0になる条件から、$k_z = q pi \/ L$（$q = 1, 2, dots$）を導きなさい。],
    [(2)　この箱で電磁波が定在波として長く残る（共振する）振動数を求め、$a = L = 0.30$~m、$q = 1$ のときの値を答えなさい。],
  )
]

#deepdive[
  断面が円い導波管では、断面の定在波が、$sin$ や $cos$ のかわりにベッセル関数と呼ばれる関数になります。

  この関数は、第27巻第3節「ベッセル関数」で扱います。また、中に芯の導線を通した同軸ケーブルでは、電場と磁場の両方が進む向きに垂直な波（TEM 波）が進めて、遮断振動数がありません。

  そのため、低い振動数から高い振動数まで、1本のケーブルで送れます。光ファイバーは、金属の壁のかわりに、第3節の全反射で光をガラスの中に閉じこめて導きます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([壁の条件から $"TE"_10$ 波の形と分散関係を求められる], [ステップ1・2、図8.1(a)、確認問題8.3]),
  ([遮断振動数より低い振動数では進めないことを示し、いろいろな形の波の遮断振動数を計算できる], [ステップ3・4、定義、式を読む、#study-ref("read-18")[解説例「X バンドの導波管」]、よくある誤解、確認問題8.1(1)・8.2]),
  ([斜めに往復する2つの平面波とみて、$v_"g" = c cos theta$ と $v_"p" v_"g" = c^2$ を説明できる], [ステップ5・6、図8.1(b)、手が止まりやすいところ、確認問題8.1(2)]),
)

#nextsec([第25巻　複素関数論])[
  この巻では、複素数の指数関数 $ee^(ii (k z - omega t))$ を道具として使い、複素数の波数や屈折率から、減衰や吸収を読みとりました。

  次の巻では、複素数の関数そのものを調べ、微分できる複素関数（正則関数）の性質と、留数を使った積分の計算を学びます。

  第23巻第6節の複素誘電率の実部と虚部の結びつきのもとにある因果律（原因より前に応答が現れないこと）も、その道具で、応答関数の極の位置から確かめます。
]
]
