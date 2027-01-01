#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：動く帯電球のまわりのポインティングベクトル（赤）。右が z（v の向き）。S = ε0 E² v sinθ（−e_θ の向き）。
// 長さは見やすいように sinθ/r² に比例させた（本当は sinθ/r⁴）。球の横でいちばん大きく、軸の上で0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.8
  line((-3.4, 0), (3.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.66, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  // 電場（うすい破線、放射状）
  for k in range(12) {
    let th = k * 30deg
    if calc.rem(k, 6) != 0 {
      line((calc.cos(th) * (a + 0.05), calc.sin(th) * (a + 0.05)), (calc.cos(th) * 2.45, calc.sin(th) * 2.45), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.35))
    }
  }
  // S（θ は z 軸からの角。上半分と下半分）
  for sg in (1, -1) {
    for (r, ths) in ((1.15, (45deg, 90deg, 135deg)), (1.75, (30deg, 60deg, 90deg, 120deg, 150deg)), (2.3, (40deg, 75deg, 105deg, 140deg))) {
      for th in ths {
        let len = 1.5 * calc.sin(th) / (r * r) + 0.17
        // 弧にそって −θ の向きへ
        let dth = len / r * 1rad
        arc((0, 0), start: sg * (th + dth / 2), stop: sg * (th - dth / 2), radius: r, anchor: "origin", stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
      }
    }
  }
  circle((0, 0), radius: a, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.8pt))
  arr((-0.32, 0), (0.42, 0), color: c.ink, w: 1.4pt, s: 0.55)
  content((0.02, 0.09), anchor: "south", lab(size: 8.5pt)[$bold(v)$])
  content((0.16, 2.42), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$bold(S)$])
  content((2.45 * calc.cos(30deg) + 0.08, 2.45 * calc.sin(30deg)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  content((-2.75, -0.16), anchor: "north", lab(size: 8.5pt, fill: c.sub)[エネルギーが減る])
  content((2.6, -0.16), anchor: "north", lab(size: 8.5pt, fill: c.sub)[エネルギーが増える])
})

#solution([2], level: "sogo", title: [動く帯電球は、場も一緒に運ぶ], aim: [動く電荷の場の運動量を、場の和・磁場のエネルギー・球を止めたときの力積の3つの道で調べ、同じ係数 $m'$ に着くこと。], fuda: "21", back: [第2節の変位電流、第4節のポインティングの定理、第5節の電磁場の運動量の密度、第6・7節のポテンシャルとゲージの条件])[
  #plan[
    電場は、形を変えずに速さ $v$ で動くので、時間での変化を $z$ での変化に置きかえられます。(2)(3)(6) は、どれもこの置きかえで進みます。

    (4) と (5) は、どちらも $E^2 sin^2 theta$ の空間全体での和に帰着するので、積分は1回で済みます。(7) は、ポテンシャルで書いた電場 $-nabla phi - partial bold(A) \/ partial t$ の2つの項を分けて、球全体の電荷で足します。
  ]
  #solve[
    #strong[(1)]　平面の上に、$z$ 軸を中心とする円をとり、その円を縁とする平らな円板を考えます。円板を通る電流は0ですが、球の電場は円板を通り抜けています。球が近づくと、円板を見る立体角が大きくなり、円板を通る電場の流束が増えます。つまり、円板を変位電流が通っています。

    アンペール-マクスウェルの法則では、磁場の線積分は、電流と変位電流の和で決まります。そのため、電流が通らない平面の上にも、円にそって回る磁場があります。流束は $z$ の向きに増えるので、磁場は、$z$ の向きに電流が流れているときと同じ向きに回ります。$bold(v) times bold(E)$ の向きと合っています。

    #kotae[球が近づくと、平面の円板を通る電場の流束が増える。この変位電流のまわりに、磁場ができる。]

    #strong[(2)]　$bold(v) = v bold(e)_z$ なので、磁場の成分は
    $ bold(B) = v / c^2 (-E_y, E_x, 0) $
    です。電場は、各時刻では静電場と同じ形なので、$op("rot") bold(E) = bold(0)$、$op("div") bold(E) = rho \/ epsilon_0$ です。また、電場は形を変えずに $z$ の向きに速さ $v$ で動くので、$z - v t$ の形で $z$ と $t$ が入ります。そのため、時間での偏微分は、$z$ での偏微分で書けます。
    $ (partial bold(E)) / (partial t) = -v (partial bold(E)) / (partial z) $

    #strong[磁場の発散]　$op("rot") bold(E)$ の $z$ 成分が0なので、磁場の発散も0です。
    $ op("div") bold(B) = v / c^2 (-(partial E_y) / (partial x) + (partial E_x) / (partial y)) = -v / c^2 (op("rot") bold(E))_z = 0 $

    #strong[アンペール-マクスウェルの法則]　$op("rot") bold(B)$ の $x$、$y$ 成分は、$B_z = 0$ なので
    $ -(partial B_y) / (partial z) = -v / c^2 (partial E_x) / (partial z) = 1 / c^2 (partial E_x) / (partial t), quad (partial B_x) / (partial z) = -v / c^2 (partial E_y) / (partial z) = 1 / c^2 (partial E_y) / (partial t) $
    です。$bold(J)$ の $x$、$y$ 成分は0なので、これで合っています。$z$ 成分は
    $ (partial B_y) / (partial x) - (partial B_x) / (partial y) = v / c^2 ((partial E_x) / (partial x) + (partial E_y) / (partial y)) = v / c^2 (op("div") bold(E) - (partial E_z) / (partial z)) = v / c^2 rho / epsilon_0 + 1 / c^2 (partial E_z) / (partial t) $
    です。$1 \/ (c^2 epsilon_0) = mu_0$ なので、第1項は $mu_0 rho v = mu_0 J_z$ です。3つの成分を合わせると、$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ が、近似なしで成り立ちます。

    #strong[ファラデーの法則]　左辺は $op("rot") bold(E) = bold(0)$ です。右辺は、$bold(B)$ も形を変えずに動くので
    $ -(partial bold(B)) / (partial t) = v (partial bold(B)) / (partial z) = v / c^2 bold(v) times (partial bold(E)) / (partial z) $
    で、大きさは $abs(partial bold(E) \/ partial z)$ の $v^2 \/ c^2$ 倍以下です。0ではありませんが、電場の空間での変化に比べて $(v \/ c)^2$ 倍なので、$v \/ c$ の1次まででは0とみなせます。

    #kotae[$op("rot") bold(E) = bold(0)$、$op("div") bold(E) = rho \/ epsilon_0$、$partial \/ partial t = -v partial \/ partial z$ から、$op("div") bold(B) = 0$ とアンペール-マクスウェルの法則はちょうど成り立つ。ファラデーの法則のずれは $(v \/ c)^2$ の大きさ。]

    #strong[(3)]　#strong[流れの式]　$bold(S) = bold(E) times bold(B) \/ mu_0$ に磁場を入れ、$1 \/ (mu_0 c^2) = epsilon_0$ を使います。そのあと、ベクトル三重積の公式 $bold(a) times (bold(b) times bold(c)) = bold(b) (bold(a) dot bold(c)) - bold(c) (bold(a) dot bold(b))$ でほどきます。
    $ bold(S) = epsilon_0 bold(E) times (bold(v) times bold(E)) = epsilon_0 (E^2 bold(v) - (bold(E) dot bold(v)) bold(E)) $

    #strong[図]　電場は $hat(bold(r))$ の向きなので、かっこの中は $E^2$ と「$bold(v)$ から $hat(bold(r))$ の向きの成分を除いたもの」の積です。$bold(S)$ は $hat(bold(r))$ に垂直で、$theta$ の減る向き、つまり球の後ろから横を通って前へ回りこむ向きです。大きさは $epsilon_0 E^2 v sin theta$ で、球の横（$theta = pi \/ 2$）でいちばん大きく、$z$ 軸の上では0です（図1）。

    #zu([1], fig1, [動く帯電球のまわりのポインティングベクトル（赤）と電場（青の破線）。エネルギーは、球の後ろから横を通って前へ流れる。矢印の長さは、遠くでも見えるように、本当の減り方よりゆるやかにしてある。])

    #strong[エネルギーの保存]　磁場のエネルギー密度は、電場のものの $(v \/ c)^2$ 倍以下なので、$v \/ c$ の1次までは $u = epsilon_0 E^2 \/ 2$ です。$E^2$ は $1 \/ r^4$ に比例するので、$partial u \/ partial r = -4 u \/ r$ です。$u$ も形を変えずに動きます。$r$ の、$z$ での偏微分は $cos theta$ なので、合成関数の微分で次のようになります。
    $ (partial u) / (partial t) = -v (partial u) / (partial z) = -v cos theta (partial u) / (partial r) = (4 u v cos theta) / r = (2 epsilon_0 E^2 v cos theta) / r $

    $bold(S)$ は、$theta$ の向きの成分 $S_theta = -epsilon_0 E^2 v sin theta$ だけをもちます。球座標の発散の式を使うと（$E^2$ は $theta$ によりません）
    $ op("div") bold(S) = 1 / (r sin theta) (partial (sin theta S_theta)) / (partial theta) = -(epsilon_0 E^2 v) / (r sin theta) dot 2 sin theta cos theta = -(2 epsilon_0 E^2 v cos theta) / r $
    です。足すと0になります。

    $cos theta > 0$ の前の側では場のエネルギーが増え、$cos theta < 0$ の後ろの側では減ります。球が進むにつれて、後ろの場のエネルギーが、球の横を通って前へ送られています。

    #kotae[$bold(S) = epsilon_0 (E^2 bold(v) - (bold(E) dot bold(v)) bold(E))$ は、球の後ろから横を通って前へ回る（図1）。\ $partial u \/ partial t = 2 epsilon_0 E^2 v cos theta \/ r = -op("div") bold(S)$。]

    #strong[(4)]　運動量の密度は $epsilon_0 bold(E) times bold(B) = bold(S) \/ c^2$ です。電場は $z$ 軸のまわりに対称なので、足すと $z$ 成分だけが残ります。$bold(S)$ の $z$ 成分は、(3) の式で $bold(E) dot bold(v) = E v cos theta$、$E_z = E cos theta$ とすると
    $ S_z = epsilon_0 E^2 v (1 - cos^2 theta) = epsilon_0 E^2 v sin^2 theta $
    です。球の中では0なので、$r > a$ で足します。
    $ P = (epsilon_0 v) / c^2 integral E^2 sin^2 theta dif V $

    積分を、向きと距離に分けます。体積要素は $2 pi r^2 sin theta dif theta dif r$ です。向きの部分は、$w = cos theta$ とおくと
    $ 2 pi integral_0^pi sin^3 theta dif theta = 2 pi integral_(-1)^1 (1 - w^2) dif w = (8 pi) / 3 $
    です。距離の部分は
    $ integral_a^infinity (q / (4 pi epsilon_0 r^2))^2 r^2 dif r = q^2 / (16 pi^2 epsilon_0^2) integral_a^infinity (dif r) / r^2 = q^2 / (16 pi^2 epsilon_0^2 a) $
    です。2つをかけると、空間全体の和 $integral E^2 sin^2 theta dif V$ は $q^2 \/ (6 pi epsilon_0^2 a)$ になります。したがって、$1 \/ (epsilon_0 c^2) = mu_0$ から
    $ P = (epsilon_0 v) / c^2 times q^2 / (6 pi epsilon_0^2 a) = (mu_0 q^2) / (6 pi a) v $
    で、向きは $bold(v)$ と同じです。

    #kotae[$bold(P) = mu_0 q^2 \/ (6 pi a) bold(v)$。]

    #strong[(5)]　$abs(bold(v) times bold(E)) = v E sin theta$ なので、$B = v E sin theta \/ c^2$ です。磁場のエネルギー $U_"m"$ は
    $ U_"m" = integral B^2 / (2 mu_0) dif V = v^2 / (2 mu_0 c^4) integral E^2 sin^2 theta dif V $
    で、(4) と同じ積分が出てきます。$1 \/ (mu_0 c^2) = epsilon_0$ を使って、(4) の途中の式と見比べると
    $ U_"m" = v / 2 times (epsilon_0 v) / c^2 integral E^2 sin^2 theta dif V = 1 / 2 P v = 1 / 2 dot (mu_0 q^2) / (6 pi a) v^2 $
    です。$m' v^2 \/ 2$ と比べて、$m' = mu_0 q^2 \/ (6 pi a)$ です。(4) の $bold(P)$ は、ちょうど $m' bold(v)$ になっています。磁場のエネルギーと場の運動量は、質量 $m'$ の物体の運動エネルギーと運動量と、同じ形をしています。

    #kotae[$m' = mu_0 q^2 \/ (6 pi a)$ で、$U_"m" = m' v^2 \/ 2$、$bold(P) = m' bold(v)$。]

    #strong[(6)]　$bold(v)$ は一定なので、$op("div") (phi bold(v)) = bold(v) dot nabla phi = v partial phi \/ partial z$ です。$phi$ も形を変えずに動くので、$partial phi \/ partial t = -v partial phi \/ partial z$ です。したがって
    $ op("div") bold(A) + 1 / c^2 (partial phi) / (partial t) = v / c^2 (partial phi) / (partial z) - v / c^2 (partial phi) / (partial z) = 0 $
    で、ローレンツゲージの条件を満たします。

    磁場は、$A_z = v phi \/ c^2$ だけなので、$op("rot") bold(A)$ の成分は
    $ op("rot") bold(A) = ((partial A_z) / (partial y), -(partial A_z) / (partial x), 0) = v / c^2 ((partial phi) / (partial y), -(partial phi) / (partial x), 0) = v / c^2 (-E_y, E_x, 0) $
    です。最後に $bold(E) = -nabla phi$ を使いました。これは (2) の最初の式の $bold(B)$ と同じです。なお、このポテンシャルの電場は $-nabla phi - partial bold(A) \/ partial t$ ですが、2つめの項は $(v \/ c)^2$ の大きさなので、$v \/ c$ の1次までは、もとの電場と一致します。

    #kotae[$partial phi \/ partial t = -v partial phi \/ partial z$ から条件が成り立ち、$op("rot") bold(A) = (v \/ c^2) (-E_y, E_x, 0) = bold(B)$。]

    #strong[(7)]　球の電荷が受ける力を、クーロンゲージで $bold(E) = -nabla phi - partial bold(A)_"C" \/ partial t$ と分けて考えます。

    1つめの項の $phi$ は、クーロンゲージでは、同じ時刻の電荷から静電場と同じ式で決まるので、球対称です。球面の上の力は、どの点でも外向きに同じ大きさで、足すと0です。球の電荷は磁場の力も受けますが、この力は速度 $bold(v)$ に垂直で、$z$ 軸のまわりに対称なので、やはり足すと0です。

    残るのは2つめの項です。$bold(A)_"C"$ は、球の表面のどこでも同じ値なので、球全体が受ける力 $bold(F)$ は
    $ bold(F) = -q (partial bold(A)_"C") / (partial t) = -(mu_0 q^2) / (6 pi a) (upright(d) bold(v)) / (upright(d) t) $
    です。速度が $bold(v)$ から $bold(0)$ になるまで積分すると、力積は
    $ integral bold(F) dif t = -(mu_0 q^2) / (6 pi a) (bold(0) - bold(v)) = (mu_0 q^2) / (6 pi a) bold(v) = bold(P) $
    で、(4) の場の運動量に等しくなります。

    球が遅くなるとき、この力は前向き（$bold(v)$ の向き）です。球を止めると、磁場が消え、場の運動量は0になります。ゆっくり止めるので、遠くへ広がって出ていく場は無視できます。なくなった運動量は、ちょうど同じ大きさの前向きの力積として、球が受けとっています。

    だから、球を止めるには、球の運動量のほかに、場の運動量 $bold(P)$ の分だけ余計に、後ろ向きの力積を加えなければなりません。動きだすときは逆で、余計に加えた力積が、場の運動量としてたくわえられます。

    #kotae[球の受ける力は $-q partial bold(A)_"C" \/ partial t$ だけが残り、力積は $q bold(A)_"C" = bold(P)$。\ 止めると、場にあった運動量が、前向きの力積として球に返ってくる。]

    #strong[(8)]　表面のすぐ外の電場と $m'$ は、次の値です。
    $ E &= (9.0 times 10^9 times 1.0 times 10^(-6)) / 0.10^2 = 9.0 times 10^5 "V/m" \
      m' &= (1.26 times 10^(-6) times (1.0 times 10^(-6))^2) / (6 pi times 0.10) approx 6.7 times 10^(-19) "kg" $
    ふつうの大きさの球では、球の質量に比べて、まったく気づかない大きさです。

    半径は、$m' = mu_0 q^2 \/ (6 pi a)$ を $a$ について解いて
    $ a = (mu_0 q^2) / (6 pi m') = (1.26 times 10^(-6) times (1.6 times 10^(-19))^2) / (6 pi times 9.1 times 10^(-31)) approx 1.9 times 10^(-15) "m" $
    です。原子の大きさ（約 $10^(-10)$~m）の、約5万分の1です。

    #kotae[$E = 9.0 times 10^5$~V/m、$m' approx 6.7 times 10^(-19)$~kg。電子の質量と同じになる半径は、約 $1.9 times 10^(-15)$~m。]
  ]
  #verify(
    unit: [$mu_0 q^2 \/ a$ の単位は、$mu_0$ が $"N/A"^2$、$q^2$ が $"A"^2"·s"^2$ なので、N·s²/m $=$ kg です。$m'$ は、たしかに質量の単位をもちます。],
    limit: [$v -> 0$ では、磁場も $bold(S)$ も $bold(P)$ も0で、止まった球の静電場に戻ります。$a -> 0$（点電荷）では $m' -> infinity$ です。点電荷のまわりの場のエネルギーが、限りなく大きくなることの表れです。],
    number: [$v = 3.0 times 10^6$~m/s（$c$ の1%）なら、無視した量は、残した量の $(v \/ c)^2 = 10^(-4)$ 倍です。球の横（$theta = pi \/ 2$、$r = a$）の磁場は、(8) の球で $v E \/ c^2 = 3.0 times 10^(-5)$~T です。電荷 $q$、速度 $bold(v)$ の点電荷の磁場の式 $(mu_0 \/ 4 pi) q v \/ a^2$ で計算しても、$3.0 times 10^(-5)$~T になります。],
  )
  #pitfall[
    - #set par(justify: false)
      (4) で、$bold(S)$ の第2項を忘れて $S_z = epsilon_0 E^2 v$ を足す誤り：$sin^2 theta$ の分がなくなり、$P$ は正しい値の1.5倍の $mu_0 q^2 v \/ (4 pi a)$ になります。(8) の数値では $m' = 1.0 times 10^(-18)$~kg です。(5) の磁場のエネルギーから出した $m'$ と合わないことで気づけます。
    - (7) で、クーロンゲージの代わりに (6) の $bold(A) = phi bold(v) \/ c^2$ を使い、$phi$ の項の力は0のままにする誤り：表面の $bold(A)$ は $mu_0 q bold(v) \/ (4 pi a)$ なので、力積が $bold(P)$ の1.5倍になります。速度が変わるとき、ローレンツゲージの $phi$ は球対称でなくなり、$-nabla phi$ の力も残るからです。(4) の $bold(P)$ と合わないことで気づけます。
    - (1) で、球の外には電流がないから、磁場もないとする誤り：円板を、動く球を横切るまで後ろへふくらませた面では、電流が通ります。同じ縁をもつ2つの面で答えが変わってしまうことで気づけます。
  ]
  #further[
    止まった球の静電エネルギー $U = q^2 \/ (8 pi epsilon_0 a)$ と比べると、$m' = (4 \/ 3) U \/ c^2$ です。相対論から期待される $U \/ c^2$ と違うのは、反発し合う電荷を球の形にまとめている力の分を、数えていないからです。エネルギーの流れと運動量を相対論の形でまとめ直す話は、第31巻第9節「電磁場のラグランジアン」にあります。
  ]
]
