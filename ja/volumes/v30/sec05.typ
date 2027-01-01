#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：双曲線運動の世界線（単位c²/g）。x = √(1 + (ct)²) − 1（青）、ニュートン力学のx = (ct)²/2（橙の破線）、
// 漸近線x = ct − 1（灰色の破線）、原点を通る光の世界線x = ct（緑の点線）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (3.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 3.4 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ (c^2 \/ g)$])
  content((0, 3.45 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t \/ (c^2 \/ g)$])
  for k in (1, 2, 3) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  line((0, 0), (3.0 * s, 3.0 * s), stroke: (paint: c.green, thickness: 0.8pt, dash: "dotted"))
  content((3.0 * s + 0.05, 3.0 * s), anchor: "west", lab(size: 8pt, fill: c.green)[光$x = c t$])
  line((0, 1 * s), (2.3 * s, 3.3 * s), stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  content((0.2 * s, 2.95 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$x = c t - c^2 \/ g$])
  curve(q => (q * q / 2 * s, q * s), 0, 2.55, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((2.75 * s, 2.0 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[ニュートン力学])
  curve(q => ((calc.sqrt(1 + q * q) - 1) * s, q * s), 0, 3.3, stroke: 1.6pt + c.blue)
  content((2.45 * s, 3.3 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[双曲線運動])
})

#opener(no: 5, title: [相対論的な運動方程式], subtitle: [力は4元運動量を変え、一定の力でも光の速さは超えない])

#goals(time: [80〜100分],
  [#strong[4元力] $K^mu = upright(d) p^mu \/ upright(d) tau$を定義し、ふつうの力$bold(F) = upright(d) bold(p) \/ upright(d) t$との関係を導ける],
  [一定の力で止まった状態から加速する#strong[双曲線運動]を解き、速さが光の速さを超えないことを、時空図の双曲線で説明できる],
  [磁場の中の荷電粒子の円運動を、相対論の運動方程式で解き、半径と角振動数を求められる],
)

#prereq[第2・3節（4元速度、4元運動量、仕事率とエネルギー）、第2巻第7節（双曲線関数）、第19巻第2節（ローレンツ力、サイクロトロン運動）、第29巻第5節（時空図、世界線）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では$dif bold(p) \/ upright(d) t = bold(F)$を出発点にしました。慣性系を変えると、分母の時間も変わります。どうすれば、どの系でも同じ形で書けるでしょうか。

4元運動量を物体の時計が刻む固有時で微分し、空間成分と時間成分にどんな式が現れるかを調べます。

次に、一定の力を受ける物体と、一様な磁場の中で円運動をする粒子にこの式を使います。

#recall(src: [第2・3節、第2巻第7節、第19巻第2節、第29巻第5節])[
  - 4元速度と4元運動量（第2・3節）：$U^mu = gamma_u (c, bold(u))$、$p^mu = m U^mu = (E \/ c, bold(p))$、$E = gamma_u m c^2$、$dif t \/ upright(d) tau = gamma_u$、$U_mu U^mu = -c^2$です。$dif bold(p) \/ upright(d) t = bold(F)$なら$dif E \/ upright(d) t = bold(F) dot bold(u)$でした（第3節ステップ2）。
  - 双曲線関数（第2巻第7節）：$tanh theta = sinh theta \/ cosh theta$で
    $ cosh theta = (ee^theta + ee^(-theta)) / 2, quad sinh theta = (ee^theta - ee^(-theta)) / 2, quad cosh^2 theta - sinh^2 theta = 1 $
    です。微分すると$(cosh theta)' = sinh theta$、$(sinh theta)' = cosh theta$です。
  - ローレンツ力（第19巻第2節）：磁場$bold(B)$の中を速度$bold(u)$で動く電荷$q$には、$bold(F) = q bold(u) times bold(B)$がはたらきます。ニュートン力学では、一様な磁場に垂直に動く粒子は、半径$m u \/ (abs(q) B)$、角振動数$abs(q) B \/ m$のサイクロトロン運動をします。
  - 時空図（第29巻第5節）：縦軸に$c t$、横軸に$x$をとった図で、物体のたどるできごとの線が世界線です。光の世界線は傾き1の直線です。
]

#part[4元力]

#step(1, [4元運動量を固有時で微分する])[
  $p^mu$は4元ベクトルで、$dif tau$はどの慣性系でも同じ数なので、$dif p^mu \/ upright(d) tau$も4元ベクトルです。$dif t \/ upright(d) tau = gamma_u$を使ってふつうの時間の微分に直し、空間成分に$dif bold(p) \/ upright(d) t = bold(F)$、時間成分に$dif E \/ upright(d) t = bold(F) dot bold(u)$を入れると
  $ (dif p^mu) / (dif tau) = gamma_u ((dif E) / (c dif t), (dif bold(p)) / (dif t)) = gamma_u ((bold(F) dot bold(u)) / c, bold(F)) $
  です。右辺を力の4元ベクトルと考えれば、運動方程式は4元ベクトルの式になります。
]

#definition(title: [定義　4元力])[
  物体にはたらく力$bold(F)$から作った4元ベクトル
  $ K^mu = gamma_u ((bold(F) dot bold(u)) / c, thin bold(F)) $
  を#strong[4元力]（four-force）と呼びます。相対論の運動方程式は
  $ (dif p^mu) / (dif tau) = K^mu $
  で、空間成分は$dif bold(p) \/ upright(d) t = bold(F)$（$bold(p) = gamma_u m bold(u)$）、時間成分は仕事率の式$dif E \/ upright(d) t = bold(F) dot bold(u)$です。
]

#readeq[
  - #strong[どの慣性系でも同じ形]：$K^mu$が4元ベクトルになるように力$bold(F)$が変わるなら、両辺が4元ベクトルなので、1つの慣性系で成り立てば、どの慣性系でも成り立ちます。電磁気の力がそう変わることには、深追い注意で触れます。
  - #strong[遅いとき]：$gamma_u approx 1$で、空間成分は$m bold(a) = bold(F)$に戻ります。
  - #strong[時間成分は新しい式ではない]：$p_mu p^mu = -m^2 c^2$は一定なので、$tau$で微分すると$p_mu K^mu = 0$です。これから$K^0$は空間成分で決まり、時間成分は空間成分の式から出てきます。
  - #strong[力と加速度]：$bold(p) = gamma_u m bold(u)$の$gamma_u$も時間で変わるので、加速度$bold(a)$は、一般には力$bold(F)$と同じ向きになりません（確認問題5.1）。
]

#part[双曲線運動]

#step(2, [一定の力で加速し続ける])[
  時刻0に原点で止まっていた質量$m$の物体に、$x$の向きに一定の大きさ$F$の力がはたらき続けるとします。

  初めの運動量は0です。$dif p \/ upright(d) t = F$を積分すると$p = F t$です。$g = F \/ m$とおけば$gamma_u u = g t$です。これを$gamma_u^2 c^2 - (gamma_u u)^2 = c^2$に代入すると、$gamma_u = sqrt(1 + (g t \/ c)^2)$です。したがって速さは
  $ u = (g t) / gamma_u = (g t) / sqrt(1 + (g t \/ c)^2) $
  です。分母は常に$g t \/ c$より大きいので、$u$は$c$に達しません。
  #block(breakable:false)[
    初期条件$x(0)=0$を使って速度を積分すると、位置が求まります。
  $ x = c^2 / g (sqrt(1 + (g t \/ c)^2) - 1) $
  ]
  右辺を微分すると$u$に戻ります。$g t << c$では$u approx g t$、$x approx g t^2 \/ 2$です。
]

#step(3, [世界線は双曲線])[
  ステップ2の$x$の式を変形すると
  $ (x + c^2 / g)^2 - (c t)^2 = (c^2 / g)^2 $
  です。時空図に描くと双曲線になります（図5.1）。この曲線は直線$x = c t - c^2 \/ g$に近づきます。縦軸が$c t$なので、運動中の傾きは$c \/ u$です。速さが$c$に届かない限り、傾きは1を上回ります。

  固有時を使うと、式はもっと簡単になります。$U^0 = c cosh phi$、$U^1 = c sinh phi$とおくと、$U_mu U^mu = -c^2$が満たされ、$gamma_u = cosh phi$、$u = c tanh phi$です。運動方程式の空間成分は$m dif U^1 \/ upright(d) tau = m c cosh phi dif phi \/ upright(d) tau = gamma_u F = F cosh phi$なので$dif phi \/ upright(d) tau = g \/ c$で、$tau = 0$で止まっている（$phi = 0$）ので$phi = g tau \/ c$です。

  $tau = 0$で$t=x=0$として、4元速度の時間成分と空間成分をそれぞれ固有時で積分します。
  $ c t = c^2 / g sinh (g tau) / c, quad x = c^2 / g (cosh (g tau) / c - 1), quad u = c tanh (g tau) / c $
]

#definition(title: [定義　双曲線運動])[
  止まった状態から、運動の向きに一定の大きさの力$F$を受け続ける運動を、#strong[双曲線運動]（hyperbolic motion）と呼びます。

  $g = F \/ m$として、世界線は時空図の双曲線$(x + c^2 \/ g)^2 - (c t)^2 = (c^2 \/ g)^2$で、固有時$tau$を使うと$u = c tanh (g tau \/ c)$です。
]

#readeq[
  - #strong[$g$の意味]：$dif U^mu \/ upright(d) tau = g (sinh phi, cosh phi)$の自分自身との内積は$g^2$で、どの慣性系でも同じです。その瞬間に物体と同じ速度で動く慣性系では$U^mu = (c, 0, 0, 0)$なので、$U_mu U^mu = -c^2$を$tau$で微分した$U_mu dif U^mu \/ upright(d) tau = 0$から$dif U^0 \/ upright(d) tau = 0$です。この系では$gamma_u = 1$のまま変わらず$dif tau = upright(d) t$なので、空間成分はこの系で測った加速度そのもので、大きさは$g$です。乗った人が感じる加速度は、いつも$g$です。
  - #strong[地上で見た加速度]：$u$を$t$で微分すると、$dif u \/ upright(d) t = g \/ gamma_u^3$です。速くなるほど、加速度は小さく見えます。
]

#zu("5.1", fig51, [双曲線運動の世界線（$c^2 \/ g$を単位にする）。物体（青）は光の世界線（緑の点線）より傾きが大きいままで、直線$x = c t - c^2 \/ g$（灰色の破線）に近づく。ニュートン力学の等加速度運動（橙の破線）は、$c t > c^2 \/ g$で光より速くなってしまう。])

#example("read-11",split:false,title: [地上の重力と同じ加速度で進むロケット])[
  乗っている人が感じる加速度が、いつも$g = 9.8 space "m/s"^2$のロケットが、地球から出発します。ロケットの時計で$tau = 1.0$~年（$3.16 times 10^7$~s）たったときは
  $ (g tau) / c = (9.8 times 3.16 times 10^7) / (3.0 times 10^8) approx 1.03 $
  です。$c \/ g approx 0.97$~年、$c^2 \/ g approx 0.97$~光年なので
  $ u = c tanh 1.03 approx 0.77 c, quad t = c / g sinh 1.03 approx 1.2 med "年" $
  $ x = c^2 / g (cosh 1.03 - 1) approx 0.56 med "光年" $
  です。地球の時計では、約1.2年たっています。
]

#part[磁場の中の円運動]

#step(4, [磁場から受ける力は速さを変えない])[
  一様な磁場$bold(B)$に垂直に、電荷$q$の粒子が動くとします。力$q bold(u) times bold(B)$は速度と垂直なので、$dif E \/ upright(d) t = bold(F) dot bold(u) = 0$で、エネルギー$gamma_u m c^2$、つまり速さ$u$は変わりません（光を出して失うエネルギーは、小さいとして考えません）。$gamma_u$が一定なので、運動方程式は
  $ gamma_u m (dif bold(u)) / (dif t) = q bold(u) times bold(B) $
  となります。$gamma_u$は一定なので、ニュートン力学の円運動の式で$m$を$gamma_u m$に置き換えられます。電荷の符号を変えると回転の向きが逆になります。半径と角振動数は
  $ r = (gamma_u m u) / (abs(q) B) = p / (abs(q) B), quad omega = (abs(q) B) / (gamma_u m) $
  です。
]

#readeq[
  - #strong[運動量を測る]：$p = abs(q) B r$なので、磁場の中の飛跡の曲がり具合から、粒子の運動量がわかります。粒子の検出器は、この関係を使っています。
  - #strong[角振動数が下がる]：速くなると$gamma_u$が大きくなり、回る角振動数は$abs(q) B \/ m$より小さくなります。一定の振動数の電場で粒子を加速し続ける装置（サイクロトロン）は、粒子が速くなると、電場とのタイミングがずれていきます。
]

#example("read-12",split:false,title: [大きな加速器の陽子])[
  エネルギー$E = 7.0$~TeVの陽子は、$E$が静止エネルギー0.94~GeVよりずっと大きいので、$p c approx E$です（$1 "TeV" = 10^12 "eV"$）。運動量は
  $ p approx (7.0 times 10^12 times 1.60 times 10^(-19)) / (3.0 times 10^8) "kg" dot "m/s" approx 3.7 times 10^(-15) "kg" dot "m/s" $
  で、$B = 8.3$~Tの磁場で曲げると
  $ r = p / (abs(q) B) approx (3.7 times 10^(-15)) / (1.60 times 10^(-19) times 8.3) "m" approx 2.8 times 10^3 "m" $
  です。陽子を円の上に保つには、半径が数kmの大きな装置が必要です。
]

#stuck[
  #qa(
    [$bold(F) = gamma_u m bold(a)$ではないのですか。],
    [$dif bold(p) \/ upright(d) t$には、$gamma_u$が変わる分の項も入ります。力が速度に垂直なら$gamma_u$は変わらず、$bold(F) = gamma_u m bold(a)$です。力が速度と同じ向きなら$bold(F) = gamma_u^3 m bold(a)$です（確認問題5.1）。],
  )
  #qa(
    [一定の力で加速し続けると、エネルギーはどこまでも増えるのですか。],
    [増えます。$E = gamma_u m c^2 = m c^2 cosh (g tau \/ c)$は限りなく大きくなります。速さは$c$に近づくだけで、限りなく増えていくのは$gamma_u$です。],
  )
]

#misread[
  「力が一定なら、加速度も一定」は誤りです。双曲線運動では、地上で見た加速度は$g \/ gamma_u^3$で、速くなるほど小さくなります。

  一定なのは、運動量の増える割合$dif p \/ upright(d) t = F$と、乗っている人が感じる加速度$g$です。
]

#summary[運動方程式$dif p^mu \/ upright(d) tau = K^mu$は、どの慣性系でも同じ形です。\ 一定の力の双曲線運動でも、速さは$c$を超えません。]

#exercise("E5-0", [力を加えた時間と進んだ距離],kind:[例題])[
実験室で時刻0に原点に静止していた質量$m$の物体に、$+x$向きに一定の力$F=m g$を加え続けます。$g>0$です。

運動量の大きさが$3m c \/ 4$になったときの実験室の時刻、速さ、位置を求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  力$bold(F)$がはたらく、速度$bold(u)$の物体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif bold(p) \/ upright(d) t = bold(F)$と$dif E \/ upright(d) t = bold(F) dot bold(u)$から、$bold(p) = E bold(u) \/ c^2$を使って、次の式を示しなさい。
      $ bold(a) = 1 / (gamma_u m) (bold(F) - ((bold(F) dot bold(u)) bold(u)) / c^2) $],
    [(2)　力が速度と同じ向きのときと、垂直なときの、力と加速度の関係を求めなさい。],
    [(3)　$u = 0.80 c$の物体に同じ大きさの加速度を与えるとき、運動の向きに押す力は、横から押す力の何倍ですか。],
  )
]

#exercise("s5.2", [5.2])[
  地球の時刻0に静止状態から出発したロケットが、乗っている人が感じる加速度を一定の$g = 9.8 space "m/s"^2$に保って直進します（$c \/ g = 0.97$~年、$c^2 \/ g = 0.97$~光年とします）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ロケットの時計で2.0年たったときの、速さ、地球の時計の時刻、地球からの距離を求めなさい。],
    [(2)　地球から時刻$t_e$に光の信号を送ります。図5.1を使って、信号がロケットに追いつくための$t_e$の条件を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  運動エネルギー$1.0$~MeVの電子（$m c^2 = 0.511$~MeV、運動量$1.42$~MeV$\/c$）が、$B = 0.010$~Tの一様な磁場に垂直に入ります（$e = 1.60 times 10^(-19)$~C、$m = 9.1 times 10^(-31)$~kg）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円運動の半径を求めなさい。],
    [(2)　角振動数を求め、ニュートン力学の$abs(q) B \/ m$と比べなさい。],
  )
]

#deepdive[
  電場と磁場の中の電荷にはたらく力（電場からの力も含めたローレンツ力）も、ここでの$dif bold(p) \/ upright(d) t = bold(F)$の右辺にそのまま入ります。

  その4元力が、電場と磁場をまとめた量を使ってどう書けるかは、第31巻第3節「電磁場テンソル」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([4元力を定義し、ふつうの力との関係を導ける], [ステップ1、定義（4元力）、式を読む、手が止まりやすいところ、確認問題5.1、第3節ステップ2・3]),
  ([双曲線運動を解き、速さが光の速さを超えないことを時空図で説明できる], [ステップ2・3、定義（双曲線運動）、式を読む、図5.1、#study-ref("read-11")[解説例「地上の重力と同じ加速度で進むロケット」]、よくある誤解、確認問題5.2、第29巻第5節]),
  ([磁場の中の円運動の半径と角振動数を求められる], [ステップ4、式を読む、#study-ref("read-12")[解説例「大きな加速器の陽子」]、確認問題5.3、第3節ステップ2・3]),
)

#nextsec([第6節　光子とコンプトン散乱])[
  光には4元速度を定義できません。次の節では、光のエネルギーと運動量から光子の4元運動量を作り、電子と衝突したときの波長の変化を求めます。
]
]
