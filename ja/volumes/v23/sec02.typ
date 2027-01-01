#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：z の向きに進む平面電磁波のある時刻の姿。z 軸を横に、x（電場の向き）を上に、y（磁場の向き）を左下へ斜めに描く。
// 電場（青）は x の向き、磁場（緑）は y の向きに、同じ位相 cos(kz) で振動する。進む向き（赤）は +z。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 7.2
  let lam = 4.0
  let Ea = 1.0
  let Ba = 0.85
  let oy = (-0.5, -0.32)
  let P(x, y, z) = (z + y * oy.at(0), x + y * oy.at(1))
  // 座標軸
  line(P(0, 0, -0.2), P(0, 0, L + 0.3), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content(P(0, 0, L + 0.45), anchor: "west", lab(size: 8pt)[$z$])
  line(P(0, 0, 0), P(1.35, 0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content(P(1.45, 0, 0), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  line(P(0, 0, 0), P(0, 1.5, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content(P(0, 1.62, 0), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$y$])
  // 電場と磁場の矢印
  let n = 24
  for i in range(n + 1) {
    let z = 0.15 + i * (L - 0.3) / n
    let ph = calc.cos(2 * calc.pi * z / lam)
    if calc.abs(ph) > 0.12 {
      line(P(0, 0, z), P(Ea * ph, 0, z), stroke: (paint: c.blue, thickness: 0.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.3))
      line(P(0, 0, z), P(0, Ba * ph, z), stroke: (paint: c.green, thickness: 0.6pt), mark: (end: "stealth", fill: c.green, scale: 0.3))
    }
  }
  // 包絡線
  curve(z => P(Ea * calc.cos(2 * calc.pi * z / lam), 0, z), 0.15, L - 0.15, n: 120, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(z => P(0, Ba * calc.cos(2 * calc.pi * z / lam), z), 0.15, L - 0.15, n: 120, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  content(P(Ea + 0.12, 0, 4.0), anchor: "south", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  content(P(0, Ba + 0.3, 4.0), anchor: "north-east", lab(size: 8pt, fill: c.green)[$bold(B)$])
  // 進む向き
  arr(P(1.45, 0, 5.4), P(1.45, 0, 6.9), color: c.red, w: 1.0pt, s: 0.5)
  content(P(1.6, 0, 6.15), anchor: "south", lab(size: 8pt, fill: c.red)[進む向き（速さ $c$）])
})

#opener(no: 2, title: [平面電磁波], subtitle: [電場と磁場は、進む向きに垂直で、互いに結びつく])

#goals(time: [80〜100分],
  [位置の1つの座標と時刻だけで決まる電磁波では、電場と磁場の進む向きの成分が（一定の値を除いて）0であること、つまり電磁波が#strong[横波]であることを示せる],
  [ファラデーの法則から $bold(B) = hat(bold(k)) times bold(E) \/ c$ を導き、#strong[平面電磁波]の電場・磁場・進む向きの関係を説明できる],
  [正弦波の平面電磁波で、電場から磁場を（磁場から電場を）求め、大きさの比 $E \/ B = c$ を使える],
)

#prereq[第1節（電磁波の波動方程式、#study-ref("read-2")[解説例「マクスウェル方程式を満たす波」]）、第11巻第3・10節（ダランベールの解、平面波と波数ベクトル）、第4巻第3節（外積、ベクトル三重積）、第11巻第5節（定在波）、第20巻第7節（回路の振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節の#study-ref("read-2")[解説例「マクスウェル方程式を満たす波」]では、電場が $y$ の向き、磁場が $z$ の向きに、同じ位相で振動しながら、波が $x$ の向きに進みました。これは偶然でしょうか。

遠くの電球や太陽から届く光は、届いた場所では、波面がほとんど平らな波になっています。この節では、波面が平らな電磁波を一般に調べ、電場と磁場の向きと大きさが、いつも第1節で調べた波と同じ関係にあることを示します。

#recall(src: [第1節、第11巻第3・10節、第4巻第3節])[
  - 真空のマクスウェル方程式（第1節）：$op("div") bold(E) = 0$、$op("div") bold(B) = 0$、$op("rot") bold(E) = -partial bold(B) \/ partial t$、$op("rot") bold(B) = (1 \/ c^2) partial bold(E) \/ partial t$ です（$mu_0 epsilon_0 = 1 \/ c^2$）。電場と磁場の各成分は、速さ $c$ の波動方程式を満たします。
  - ダランベールの解（第11巻第3節）：1次元の波動方程式 $partial^2 u \/ partial t^2 = c^2 partial^2 u \/ partial z^2$ の解 $f(z - c t) + g(z + c t)$ のうち、$f$ は形を変えずに $+z$ の向きへ、$g$ は $-z$ の向きへ、速さ $c$ で進みます。
  - 平面波と波数ベクトル（第11巻第10節）：$a cos(bold(k) dot bold(r) - omega t + phi)$ の形の波を平面波と呼び、$bold(k)$ を波数ベクトルと呼びます。$bold(k)$ の向きに進み、山の面（波面）は $bold(k)$ に垂直な平面です。波長は $2 pi \/ abs(bold(k))$ です。
  - 外積と三重積（第4巻第3節）：$bold(e)_x times bold(e)_y = bold(e)_z$、$bold(e)_y times bold(e)_z = bold(e)_x$、$bold(e)_z times bold(e)_x = bold(e)_y$ です。$bold(a) times bold(b)$ は $bold(a)$ にも $bold(b)$ にも垂直です。$bold(a) times (bold(b) times bold(c)) = bold(b) (bold(a) dot bold(c)) - bold(c) (bold(a) dot bold(b))$ です。
]

#part[$z$ の向きに進む波]

#step(1, [場が $z$ と $t$ だけで決まる])[
  電場と磁場が、$z$ と時刻 $t$ だけで決まり、$x$、$y$ によらないとします。$z$ が一定の平面の上では、どこでも場が同じなので、波面は $z$ 軸に垂直な平面です。

  $partial \/ partial x = partial \/ partial y = 0$ なので
  $ op("div") bold(E) = (partial E_z) / (partial z), quad op("rot") bold(E) = (-(partial E_y) / (partial z), thin (partial E_x) / (partial z), thin 0) $
  です。磁場でも同じ形です。
]

#step(2, [進む向きの成分は0])[
  $op("div") bold(E) = 0$ から、$E_z$ は $z$ によりません。アンペール-マクスウェルの法則の $z$ 成分は、$(op("rot") bold(B))_z = 0$ なので $partial E_z \/ partial t = 0$ で、$E_z$ は時刻にもよりません。

  $E_z$ は一定の値で、波ではない一様な電場です。これは別に重ね合わせればよいので、0とします。

  同じく、$op("div") bold(B) = 0$ とファラデーの法則の $z$ 成分から、$B_z$ も一定で、0とします。振動する電場と磁場は、進む向き（$z$）に垂直な向きにしかありません。
]

#step(3, [電場から磁場が決まる])[
  $+z$ の向きに進む波を考えます。電場の各成分は波動方程式を満たすので、ダランベールの解から $E_x = f(z - c t)$、$E_y = g(z - c t)$ と書けます。ファラデーの法則の $y$ 成分と $x$ 成分は
  $ (partial B_y) / (partial t) = -(partial E_x) / (partial z) = -f'(z - c t), quad (partial B_x) / (partial t) = (partial E_y) / (partial z) = g'(z - c t) $
  です。$partial f(z - c t) \/ partial t = -c f'(z - c t)$ なので、時刻で積分すると（時間によらない部分は0とします）
  $ B_x = -1 / c g(z - c t) = -E_y / c, quad B_y = 1 / c f(z - c t) = E_x / c $
  です。$bold(e)_z times (E_x, E_y, 0) = (-E_y, E_x, 0)$ なので、まとめて $bold(B) = bold(e)_z times bold(E) \/ c$ と書けます。

  アンペール-マクスウェルの法則も確かめます。$x$ 成分の左辺は $-partial B_y \/ partial z = -f' \/ c$、右辺は $(1 \/ c^2) partial E_x \/ partial t = (1 \/ c^2)(-c f') = -f' \/ c$ で、等しくなります。$y$ 成分も同じです。
]

#definition(title: [定義　平面電磁波と横波])[
  電場と磁場が、1つの向き $hat(bold(k))$ にそった位置 $hat(bold(k)) dot bold(r)$ と時刻だけで決まり、その向きに速さ $c$ で進む電磁波を、#strong[平面電磁波]（plane electromagnetic wave）と呼びます。

  振動の向きが、進む向きに垂直な波を、#strong[横波]（transverse wave）と呼びます。
]

#theorem(title: [定理　平面電磁波の電場と磁場])[
  単位ベクトル $hat(bold(k))$ の向きに進む平面電磁波では
  $ bold(E) dot hat(bold(k)) = 0, quad bold(B) dot hat(bold(k)) = 0, quad bold(B) = 1 / c hat(bold(k)) times bold(E) $
  が成り立ちます。平面電磁波は横波で、磁場は電場に垂直、大きさは電場の $1 \/ c$ 倍で、電場と同じ位相で振動します。
]

#readeq[
  - #strong[意味]：電場を決めれば、磁場は決まります。進む向き $hat(bold(k))$ がどの向きでも、座標軸を回して $hat(bold(k))$ を $bold(e)_z$ にとれば、ステップ1〜3と同じ計算になります。
  - #strong[向き]：$bold(E)$、$bold(B)$、$hat(bold(k))$ は、この順に右手系（$bold(e)_x$、$bold(e)_y$、$bold(e)_z$ と同じ並び）をつくります。$bold(E)$ から $bold(B)$ へ右ねじを回すと、ねじは進む向きに進み、$bold(E) times bold(B)$ は $hat(bold(k))$ の向きです。逆向きに進む波では、$bold(B)$ の向きが逆になります。
  - #strong[単位]：$E \/ c$ の単位は (V/m)/(m/s) = V·s/m² で、これは T です（V = J/C、J = N·m、C = A·s から、V·s/m² = N/(A·m)）。
  - #strong[確かめ]：第1節の#study-ref("read-2")[解説例「マクスウェル方程式を満たす波」]では、電場が $y$ の向きで、波は $x$ の向きに進みました。$bold(e)_x times bold(e)_y = bold(e)_z$ から $bold(B) = (E_y \/ c) bold(e)_z$ で、第1節の結果と一致します。逆に解くと、三重積の公式から $hat(bold(k)) times bold(B) = (1 \/ c)(hat(bold(k))(hat(bold(k)) dot bold(E)) - bold(E)) = -bold(E) \/ c$、つまり $bold(E) = -c hat(bold(k)) times bold(B)$ です。
]

#zu("2.1", fig21, [$z$ の向きに進む平面電磁波の、ある時刻の姿。電場（青）は $x$ の向き、磁場（緑の破線）は $y$ の向きに、同じ位相で振動する。矢印の先をつないだ形が、そのまま速さ $c$ で $+z$ の向きへ進む。])

#part[正弦波の平面電磁波]

#block(breakable:false)[
#step(4, [正弦波で書く])[
  いちばんよく使うのは、正弦波の平面電磁波です。一定のベクトル $bold(E)_0$ を使って
  $ bold(E) = bold(E)_0 cos(bold(k) dot bold(r) - omega t + phi) $
  とおきます。$bold(k) dot bold(r) = abs(bold(k)) (hat(bold(k)) dot bold(r))$ なので、場は $hat(bold(k))$ にそった位置と時刻だけで決まります。定理から、マクスウェル方程式の解である条件は
  $ bold(k) dot bold(E)_0 = 0, quad omega = c abs(bold(k)) $
  で、磁場は
  $ bold(B) = 1 / c hat(bold(k)) times bold(E)_0 cos(bold(k) dot bold(r) - omega t + phi) = 1 / omega bold(k) times bold(E)_0 cos(bold(k) dot bold(r) - omega t + phi) $
  です。電場と磁場は、どの場所でも、どの時刻でも、同じ位相の $cos$ で振動します（図2.1）。
]
]

#example("read-4",split:false,title: [光の磁場の大きさ])[
  電場の振幅が $E_0 = 1.0 times 10^3$~V/m の光（太陽の光くらい）の、磁場の振幅を求めます。
  $ B_0 = E_0 / c = (1.0 times 10^3) / (3.00 times 10^8) approx 3.3 times 10^(-6) "T" $
  です。地球の磁場（日本では約 $4.6 times 10^(-5)$~T）の 14 分の1 ほどです。

  速さ $v$ の電子が磁場から受ける力は、速度が磁場に垂直なときに最も大きくなります。そのとき、磁場と電場から受ける力の大きさの比は $e v B_0 \/ (e E_0)=v \/ c$ です。

  原子の中の電子の速さ（$10^6$~m/s ほど）でも、比は最大でも $3 times 10^(-3)$ ほどです。ゆっくり動く電荷にとって、光の力は、ほとんど電場からの力です。
]

#misread[
  「電磁波では、電場が最大のとき磁場は0で、電場と磁場の位相が90度ずれている」は誤りです。回路の振動（第20巻第7節）では、エネルギーが電場と磁場を交互に行き来し、電荷が最大のとき電流は0でした。

  進む平面電磁波では常に $bold(B) = hat(bold(k)) times bold(E) \/ c$ です。たとえば電場が1つの軸に沿って振動する波では、電場と磁場の大きさは同時に最大になり、同時に0になります。

  位相が90度ずれるのは、逆向きに進む2つの波を重ねた定在波のときです（確認問題2.3）。
]

#stuck[
  #qa(
    [ステップ3で、時間によらない部分を0としてよいのはなぜですか。],
    [時刻で積分して残る部分は、$z$ によってもよさそうですが、波の部分だけでアンペール-マクスウェルの法則が成り立つので、残りの部分の回転は0で、ステップ1の形から一様な磁場とわかります。一様な磁場は、それだけでマクスウェル方程式を満たし、方程式は線形なので、波に重ねても解です。いま知りたいのは、波として進む部分だけなので、一様な部分は別にして0とおきました。光が地球の磁場の中を進んでも、光の部分の関係 $bold(B) = hat(bold(k)) times bold(E) \/ c$ は変わりません。],
  )
]

#summary[平面電磁波は横波で、磁場は $bold(B) = hat(bold(k)) times bold(E) \/ c$ と電場で決まります。\ $bold(E)$、$bold(B)$、$hat(bold(k))$ はこの順に右手系をつくり、電場と磁場は同じ位相で振動します。]

#exercise("E2-0", [磁場の測定から電場を求める],kind:[例題])[
真空を $-x$ 向きに進む1つの平面電磁波を考えます。ある点で、ある瞬間の磁場の成分 $(B_x,B_y,B_z)$ は $(0,3,4)$~nT でした。

その瞬間の電場を成分で求め、外積 $bold(E) times bold(B)$ の向きも答えてください。$1$~nT は $10^(-9)$~T、$c=3.00 times 10^8$~m/s とします。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  真空の中の電場 $bold(E) = E_0 cos(k z + omega t) bold(e)_x$について、$E_0,k>0$、$omega=c k$ とします。時間によらない磁場はありません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この波は、どちらの向きに進みますか。],
    [(2)　ファラデーの法則から磁場を求め、定理（逆向きの波）と合うことを確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  真空を、向き $hat(bold(k)) = (bold(e)_x + bold(e)_y) \/ sqrt(2)$ に進む平面電磁波の電場が、$bold(E) = E_0 cos(bold(k) dot bold(r) - omega t) bold(e)_z$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁場を成分で求め、$bold(E) dot bold(B) = 0$ と $abs(bold(B)) = abs(bold(E)) \/ c$ を確かめなさい。],
    [(2)　同じ向きに進む平面電磁波の電場の振動の向きとして、$(bold(e)_x - bold(e)_y) \/ sqrt(2)$ はとれますか。$(bold(e)_x + bold(e)_y) \/ sqrt(2)$ はどうですか。],
  )
]

#exercise("s2.3", [2.3])[
  真空で $+z$ の向きに進む $bold(E)_1 = E_0 cos(k z - omega t) bold(e)_x$ と、$-z$ の向きに進む $bold(E)_2 = -E_0 cos(k z + omega t) bold(e)_x$ を重ねます。$E_0,k>0$、$omega=c k$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　重ねた電場を、$z$ の関数と $t$ の関数の積で表しなさい。$z = 0$ の電場はいくらですか。],
    [(2)　それぞれの波の磁場を定理から求め、重ねた磁場を積で表しなさい。],
    [(3)　電場と磁場の位相の関係を、進む平面電磁波と比べて説明しなさい。],
    [(4)　(2) の $bold(B)_2$ から、$bold(E) = -c hat(bold(k)) times bold(B)$ で $bold(E)_2$ を求め直しなさい。],
  )
]

#deepdive[
  小さなアンテナから出る電磁波は、遠くでは球面に近い波面で広がりますが、十分遠くの狭い範囲では平面電磁波とみなせ、電場と磁場には、アンテナから遠ざかる向きの単位ベクトル $hat(bold(r))$ を使って、$bold(B) = hat(bold(r)) times bold(E) \/ c$ の関係が成り立ちます。

  この放射の場は、第28巻第3節「双極子放射の場」で導きます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([1つの座標と時刻だけで決まる電磁波が横波であることを示せる], [ステップ1・2、定義、確認問題2.2]),
  ([$bold(B) = hat(bold(k)) times bold(E) \/ c$ を導き、電場・磁場・進む向きの関係を説明できる], [ステップ3、定理、式を読む、図2.1、よくある誤解、手が止まりやすいところ、確認問題2.1・2.3]),
  ([正弦波の平面電磁波で、電場と磁場を互いに求め、$E \/ B = c$ を使える], [ステップ4、#study-ref("read-4")[解説例「光の磁場の大きさ」]、確認問題2.1〜2.3]),
)

#nextsec([第3節　偏光])[
  平面電磁波の電場は、進む向きに垂直な面の中の、どの向きにも振動できます。次の節では、電場の振動の向きのようす（偏光）を、複素表示を使って調べます。
]
]
