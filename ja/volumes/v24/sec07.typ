#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：よい導体の中の電場（ある時刻）。表面 z = 0 から入り、e^{−z/δ} cos(z/δ − ωt) の形（ωt = 0 の時刻）。
// 灰の破線は振幅 e^{−z/δ}（下側の −e^{−z/δ} は、目盛りの 2 に重なるので描かない）。横軸は z/δ。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 1.3
  rect((-1.1, -1.25), (0, 1.25), fill: c.gray-l, stroke: none)
  xy-axes(x0: 0, x1: 4.2, y0: -1, y1: 1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [$z \/ delta$], yl: [$E$])
  fplot(u => calc.exp(-u), 0, 4.1, sx: sx, sy: sy, n: 80, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(u => calc.exp(-u) * calc.cos(u * 1rad), 0, 4.1, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.1pt))
  content((-0.55, 0.9), lab(size: 8pt)[真空])
  content((2.6 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt)[導体])
  content((1.05 * sx, 0.42 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$ee^(-z \/ delta)$])
})

#opener(no: 7, title: [導体中の電磁波], subtitle: [電流の流れる物質の中では、電磁波は表面の近くで減っていく])

#goals(time: [80〜100分],
  [オームの法則 $bold(J) = sigma bold(E)$ を入れたマクスウェル方程式から、導体を複素誘電率 $epsilon + ii sigma \/ omega$ の物質とみなせることを示し、#strong[導体中の電磁波]の波数を求められる],
  [よい導体（$sigma >> epsilon omega$）では、電磁波が深さ $delta = sqrt(2 \/ (mu sigma omega))$ で減ること（#strong[表皮効果]）を導き、銅の $delta$ を振動数ごとに計算できる],
  [導体の中の電場と磁場の位相と大きさの比を求め、金属の面で電磁波がほとんど反射される理由を、インピーダンスの比で説明できる],
)

#prereq[第2節（電磁波のインピーダンス、垂直に当たる光の反射）、第23巻第5・6節（誘電体中の電磁波、複素誘電率）、第22巻第8節（物質中のマクスウェル方程式）、第19巻第1節（オームの法則の局所形）、第15巻第9節（連続の式）、第2巻第7節（複素指数関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

鏡の裏には、銀やアルミニウムの薄い膜がついています。金属は、光も電波もよくはね返します。電子レンジの金属の壁は、中の電磁波を外に出しません。

一方、交流の電流は、導線の中をどこでも同じように流れるわけではなく、振動数が高いほど、導線の表面の近くに集まります。

第23巻第6節では、原子に縛られた電子の振動から、複素誘電率と光の吸収を導きました。この節では、電子が自由に動いて電流が流れる物質（導体）の中の電磁波を、オームの法則を入れたマクスウェル方程式から求めます。

#recall(src: [第2節、第23巻第5・6節、第22巻第8節、第19巻第1節、第15巻第9節、第2巻第7節])[
  - 物質中のマクスウェル方程式（第22巻第8節）：
    $ op("div") bold(D) = rho_"f", quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(H) = bold(J)_"f" + (partial bold(D)) / (partial t) $
    です。線形で等方な物質では $bold(D) = epsilon bold(E)$、$bold(B) = mu bold(H)$ です。
  - オームの法則の局所形（第19巻第1節）：多くの導体の中では $bold(J) = sigma bold(E)$ です。$sigma$ は電気伝導度（単位 S/m、$"S" = "A/V"$）で、銅では約 $6.0 times 10^7$~S/m です。
  - 連続の式（第15巻第9節）：電荷が保存されるので、$partial rho \/ partial t + op("div") bold(J) = 0$ です。
  - 複素誘電率（第23巻第5・6節）：角振動数 $omega$ の成分（$ee^(-ii omega t)$）について、誘電率を複素数の $epsilon(omega) = epsilon_0 epsilon_"r" (omega)$ に置きかえると、平面波 $ee^(ii (k z - omega t))$ の波数は $k^2 = mu epsilon(omega) omega^2$ で、$k$ の虚部が振幅の減り方を表します。
  - 電磁波のインピーダンス（第2節）：$bold(H) = (1 \/ Z) hat(bold(k)) times bold(E)$。垂直に当たる光の電場の反射の振幅の比は $(Z_2 - Z_1) \/ (Z_1 + Z_2)$ です。
  - 複素指数関数（第2巻第7節）：$ii = ee^(ii pi \/ 2)$ なので、$sqrt(ii) = ee^(ii pi \/ 4) = (1 + ii) \/ sqrt(2)$ です（2乗すると $ii$ に戻ります）。
]

#part[導体の中の電磁波]

#step(1, [導体内部の余分な電荷はどうなるか])[
  一様な導体の中に、自由な電荷の密度 $rho_"f"$ があったとします。連続の式に $bold(J)_"f" = sigma bold(E)$ と $op("div") bold(E) = rho_"f" \/ epsilon$ を入れると
  $ (partial rho_"f") / (partial t) = -sigma op("div") bold(E) = -sigma / epsilon rho_"f" $
  なので、$rho_"f" (t)=rho_"f" (0) ee^(-sigma t \/ epsilon)$ です。銅で $epsilon approx epsilon_0$ とすると、密度が $1 \/ ee$ 倍になる時間は計算上 $epsilon \/ sigma approx 1.5 times 10^(-19)$~sです。これほど短い時間ではオームの法則をそのまま使えません。

  ここでは余分な電荷が表面に移ったあとの波を調べます。導体の内部では $rho_"f"=0$ とします。
]

#block(breakable:false)[
#step(2, [複素誘電率の物質とみる])[
  アンペール-マクスウェルの法則に $bold(J)_"f" = sigma bold(E)$ を入れます。
  $ op("rot") bold(H) = sigma bold(E) + epsilon (partial bold(E)) / (partial t) $
  角振動数 $omega$ の成分（$ee^(-ii omega t)$）では、$partial \/ partial t$ が $-ii omega$ になるので、複素振幅について
  $ op("rot") tilde(bold(H)) = (sigma - ii omega epsilon) tilde(bold(E)) = -ii omega (epsilon + ii sigma / omega) tilde(bold(E)) $
  です。電流のない物質の式 $op("rot") tilde(bold(H)) = -ii omega epsilon tilde(bold(E))$ と比べると、$epsilon$ が複素数の $epsilon + ii sigma \/ omega$ に置きかわっただけです。第23巻第6節では、単位のない $epsilon_"r" (omega)$ を複素誘電率と呼び、その虚部は縛られた電子の振動から来ました。

  ここでは、$epsilon_0 epsilon_"r"$ にあたる $epsilon + ii sigma \/ omega$（単位 F/m）を複素誘電率と呼び、虚部は電流から来ます。ほかの方程式（$op("div") tilde(bold(D)) = 0$、ファラデーの法則、$op("div") tilde(bold(B)) = 0$）は同じ形なので、第23巻第5節と同じ計算で、波数が決まります。
]
]

#theorem(title: [定理　導体中の電磁波])[
  誘電率 $epsilon$、透磁率 $mu$、電気伝導度 $sigma$ の一様な導体の中を進む平面電磁波 $ee^(ii (k z - omega t))$ は横波で、波数 $k$ は
  $ k^2 = mu omega^2 (epsilon + ii sigma / omega) $
  を満たす複素数です。これを#strong[導体中の電磁波]と呼びます。
]

#readeq[
  - #strong[意味]：$k$ の虚部があるので、$ee^(ii k z) = ee^(-(op("Im") k) z) ee^(ii (op("Re") k) z)$ の振幅は、奥へ進むと指数関数で減ります。電流が流れて、電磁波のエネルギーが熱に変わるからです。
  - #strong[単位]：$sigma \/ omega$ の単位は (A/V)/m $times$ s = A·s/(V·m) = F/m で、誘電率と同じです。
  - #strong[確かめ]：$sigma = 0$ なら $k^2 = mu epsilon omega^2$ で、第23巻第5節の誘電体中の電磁波に戻ります。
]

#block(breakable:false)[
#step(3, [よい導体と表皮の深さ])[
  $sigma$ が $epsilon omega$ よりずっと大きい導体を、よい導体と呼びます。銅（$epsilon approx epsilon_0$）では、振動数が 1 GHz でも $sigma \/ (epsilon_0 omega) approx 10^9$ です。

  このとき $epsilon$ の項を落として、$k^2 approx ii mu sigma omega$ です。$sqrt(ii) = (1 + ii) \/ sqrt(2)$ なので、奥へ向かう波（実部が正）は
  $ k = sqrt(mu sigma omega) (1 + ii) / sqrt(2) = (1 + ii) / delta, quad delta = sqrt(2 / (mu sigma omega)) $
  です。導体の中の電場は
  $ tilde(E) ee^(ii k z) = tilde(E) ee^(-z \/ delta) ee^(ii z \/ delta) $
  で、深さ $delta$ ごとに振幅が $1 \/ ee$ 倍になり、同時に位相も1 rad ずつ進みます（図7.1）。

  振幅は、深さ $2 pi delta$ の1波長で、$ee^(-2 pi) approx 0.0019$ 倍まで減ります。
]
]

#zu("7.1", fig71, [よい導体の中のある時刻の電場です。表面 $z=0$ から深さ $delta$ 進むごとに振幅は $1 \/ ee$ 倍になり、1波長で初めの約0.19%になります。灰色の破線は振幅 $ee^(-z \/ delta)$ を示します。])

#definition(title: [定義　表皮効果])[
  よい導体（$sigma >> epsilon omega$）の中では、電磁波の振幅が、表面からの深さ $z$ とともに $ee^(-z \/ delta)$ で減ります。
  $ delta = sqrt(2 / (mu sigma omega)) $
  を表皮の深さ（skin depth）と呼び、電磁波や交流の電流が、導体の表面から深さ $delta$ くらいのところにしか入らないことを、#strong[表皮効果]（skin effect）と呼びます。
]

#readeq[
  - #strong[意味]：振動数が高いほど、電気伝導度が大きいほど、電磁波は浅いところで消えます。
  - #strong[単位]：$mu sigma omega$ の単位は (H/m)(S/m)(1/s) です。$"H" = "V" dot "s/A"$、$"S" = "A/V"$ なので $"H" dot "S" = "s"$ で、全体は $1 \/ "m"^2$ です。$delta$ は m です。
  - #strong[確かめ]：$sigma -> infinity$ では $delta -> 0$ で、電磁波はまったく入りません。$omega -> 0$ では $delta -> infinity$ で、ゆっくり変わる磁場ほど導体の奥まで入ります（銅やアルミニウムのように強磁性でない金属の中は、静磁場は素通りします）。
]

#example("read-16",split:false,title: [銅の表皮の深さ])[
  銅（$sigma = 6.0 times 10^7$~S/m、$mu = mu_0$）では
  $ delta = sqrt(2 / (4 pi times 10^(-7) times 6.0 times 10^7 times 2 pi f)) approx 0.065 / sqrt(f) "m" quad (f "は Hz で入れる") $
  です。家庭の交流（50 Hz）では約 $9.2$~mm、ラジオの 1 MHz では約 $65$~μm、1 GHz では約 $2.1$~μm です。

  太い導線でも、高い振動数の電流は、表面から $delta$ ほどの薄い層しか流れず、抵抗が大きくなります。

  高い振動数の回路では、その薄い層だけを、銅より少しよく電気を通す銀（約 $6.3 times 10^7$~S/m）でめっきして、抵抗を下げます。
]

#stuck[
  #qa(
    [第23巻第6節では、強度が $1 \/ ee$ になる距離 $L$ がありました。表皮の深さ $delta$ と同じものですか。],
    [違います。$delta$ は振幅が $1 \/ ee$ になる深さです。強度は振幅の2乗なので $ee^(-2 z \/ delta)$ で減り、強度が $1 \/ ee$ になるのは深さ $delta \/ 2$ です。第23巻の $L = 1 \/ (2 kappa k_0)$ も、$kappa k_0$ が $k$ の虚部なので、$k$ の虚部の逆数の半分で、同じ関係です。],
  )
]

#part[電場と磁場、そして反射]

#block(breakable:false)[
#step(4, [磁場は電場より遅れる])[
  ファラデーの法則 $omega tilde(bold(B)) = bold(k) times tilde(bold(E))$ から、$z$ の向きに進む波では $tilde(bold(H)) = k \/ (mu omega) bold(e)_z times tilde(bold(E))$ です。$k = (1 + ii) \/ delta = sqrt(2) ee^(ii pi \/ 4) \/ delta$ なので
  $ tilde(bold(H)) = (sqrt(2) ee^(ii pi \/ 4)) / (mu omega delta) bold(e)_z times tilde(bold(E)) $
  です。表面で $tilde(E)$ が正の実数 $E_0$ なら、電場は $E_0 cos omega t$、磁場の強さは $cos(omega t - pi \/ 4)$ に比例します。磁場の強さは、電場より $45 degree$（周期の8分の1）遅れて最大になります。

  第2節の $tilde(bold(H)) = (1 \/ Z) bold(e)_z times tilde(bold(E))$ と比べると、インピーダンスは
  $ Z = (mu omega delta) / (sqrt(2) ee^(ii pi \/ 4)) = ((1 - ii) mu omega delta) / 2, quad abs(Z) = abs(tilde(bold(E))) / abs(tilde(bold(H))) = (mu omega delta) / sqrt(2) = sqrt((mu omega) / sigma) $
  で、複素数です。大きさはとても小さく、銅の 1 GHz では約 $0.011 thin Omega$ で、真空の $377 thin Omega$ の3万分の1ほどです。
]
]

#step(5, [金属はよく反射する])[
  真空から、よい導体の平らな面に、電磁波が垂直に当たります。電流は深さ $delta$ ほどの層を流れ、境目に面電流はないので、第2節の結果が使えます。

  導体のインピーダンスを $Z$ とすると、電場の反射の振幅の比は $r = (Z - Z_0) \/ (Z + Z_0)$ です。$zeta = Z \/ Z_0$ とおくと、$abs(zeta)$ は1よりずっと小さいので
  $ r = -(1 - zeta) / (1 + zeta) approx -(1 - zeta)(1 - zeta) approx -(1 - 2 zeta) $
  です（$zeta$ の2乗の項は落としました）。$r approx -1$ で、電磁波はほとんどすべて反射し、反射波の電場は逆向きになります。

  表面では入射波と反射波の電場が打ち消し合い、電場の接線成分はほぼ0です。反射率は
  $ R = abs(r)^2 approx abs(1 - 2 zeta)^2 approx 1 - 4 op("Re") zeta = 1 - (4 op("Re") Z) / Z_0 $
  です。ステップ4 から $Z = (1 - ii) mu omega delta \/ 2$ なので $op("Re") Z = mu omega delta \/ 2$ です。残りの $1 - R$ のわずかな割合が、導体に入って熱になります。
]

#misread[
  「導体の中には電場がないので、電磁波は導体に少しも入らない」は誤りです。導体の中の電場が0になるのは、電荷が動き終わった静電場のとき（静電平衡）です。

  時間とともに変わる場は、深さ $delta$ くらいまで入ります。家庭の交流の 50 Hz なら、銅の中に 9 mm ほど入るので、直径 2 cm ほどの棒でも、中まで電流が流れます。

  導体の中に入らないのは、$sigma$ が限りなく大きい（完全導体の）ときだけです。
]

#summary[導体は複素誘電率 $epsilon + ii sigma \/ omega$ の物質で、よい導体では電磁波は深さ $delta$ で減ります。\ インピーダンスがとても小さいので、金属は電磁波をほとんど反射します。]

#exercise("E7-0", [深さを変えて発熱を比べる],kind:[例題])[
一様なよい導体が平面 $z=0$ から $z>0$ の側に広がっています。中を $+z$ 向きに進む平面波の表皮の深さは40~μmです。

表面のすぐ内側と深さ60~μmで、単位体積あたりの発熱を1周期で平均して比べます。深い方は表面の何倍ですか。

電流密度は $bold(J)=sigma bold(E)$ で、電気伝導度 $sigma$ は一定です。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  海水は、電気伝導度 $sigma = 4.0$~S/m、比誘電率 80、$mu = mu_0$ の導体とみなせます。$epsilon_0=8.85 times 10^(-12)$~F/m、$mu_0=4 pi times 10^(-7)$~H/mとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動数 10 kHz と 1 MHz で、複素誘電率 $epsilon + ii sigma \/ omega$ の虚部と実部の比 $sigma \/ (epsilon omega)$ を求め、よい導体とみなせることを確かめなさい。],
    [(2)　それぞれの振動数で、表皮の深さを求めなさい。],
    [(3)　海の中にもぐった潜水艦と通信するのに、とても低い振動数の電波が使われる理由を説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  一様なよい導体を $+z$ 向きに進む平面波を考えます。電場は $x$ 方向、磁場は $y$ 方向で、時間因子は $ee^(-ii omega t)$ です。銅では $sigma=6.0 times 10^7$~S/m、$epsilon=8.85 times 10^(-12)$~F/mとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動数 1 GHz のとき、表面で$E_x$ が正の最大値をとってから、$H_y$ が次に正の最大値になるまでの時間を求めなさい。],
    [(2)　磁場のエネルギー密度と電場のエネルギー密度の時間平均の比 $chevron.l mu abs(bold(H))^2 chevron.r \/ chevron.l epsilon abs(bold(E))^2 chevron.r$ が $sigma \/ (epsilon omega)$ であることを示しなさい。銅の 1 GHz では、どちらのエネルギーが大きいですか。],
  )
]

#exercise("s7.3", [7.3])[
  振動数 10 GHz のマイクロ波が、真空から十分厚い銅（$sigma = 6.0 times 10^7$~S/m）の平らな面に垂直に当たります。$mu=mu_0=4 pi times 10^(-7)$~H/m、$Z_0=377 thin Omega$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　表皮の深さ $delta$ と、$op("Re") Z = mu_0 omega delta \/ 2$ を求めなさい。],
    [(2)　銅に入って熱になる割合 $1 - R$ を見積もりなさい。],
  )
]

#deepdive[
  電気伝導度 $sigma$ そのものを、金属の中の自由な電子の運動から導くと、第23巻第6節「分散と吸収」のローレンツ模型で、ばねの力を0にしたものと同じ形になります。

  この模型（ドルーデ模型）は、第53巻第1節「自由電子模型と電気伝導」で扱います。ドルーデ模型では、電子は $10^(-14)$~s ほどごとに原子とぶつかり、$bold(J) = sigma bold(E)$ は、それよりゆっくり変わる場でだけ成り立ちます。

  銅で計算した $epsilon \/ sigma$ は電子の衝突間隔よりずっと短いので、この値から実際の電荷の移動時間は決められません。

  周期が $2 times 10^(-15)$~s ほどの目に見える光にも、$sigma$ を定数とするこの節の計算は、そのままは使えません。

  超伝導体が弱い静磁場を内部から排除する現象と表皮効果の違いは、第54巻第4節「超伝導の現象」で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([導体を複素誘電率 $epsilon + ii sigma \/ omega$ の物質とみなし、導体中の電磁波の波数を求められる], [ステップ1・2、定理、式を読む、確認問題7.1(1)]),
  ([表皮の深さ $delta$ を導き、振動数ごとに計算できる], [ステップ3、図7.1、定義、#study-ref("read-16")[解説例「銅の表皮の深さ」]、手が止まりやすいところ、よくある誤解、確認問題7.1]),
  ([導体の中の電場と磁場の関係を求め、金属がよく反射する理由を説明できる], [ステップ4・5、確認問題7.2・7.3]),
)

#nextsec([第8節　導波管])[
  よい導体の壁は、電磁波をほとんど反射し、表面で電場の接線成分を0にします。次の節では、金属の壁で囲んだ管の中を電磁波が進むようすを調べ、管の太さで決まる、通れる振動数の下限を導きます。
]
]
