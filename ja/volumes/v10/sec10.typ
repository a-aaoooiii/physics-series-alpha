#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：減衰振動 θ(t) e^{−γt/2} cos ω0 t（上、ω0 = 10γ で描く）と、そのスペクトル（下、正の ω の山）
#let fig101 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 上：時間の波形（γ = 1、ω0 = 10）
  let sx = 0.62
  let sy = 0.75
  let y0 = 2.6
  line((-1.2 * sx, y0), (10.6 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 - 0.9), (0, y0 + 1.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.65 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, y0 + 1.18), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(t)$])
  line((-1.1 * sx, y0), (0, y0), stroke: (paint: c.blue, thickness: 1.0pt))
  curve(t => (sx * t, y0 + sy * calc.exp(-t / 2) * calc.cos(10 * t)), 0, 10, n: 600, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(t => (sx * t, y0 + sy * calc.exp(-t / 2)), 0, 10, n: 100, stroke: (paint: c.red, thickness: 0.5pt, dash: "dashed"))
  content((2.0 * sx + 0.05, y0 + sy * calc.exp(-1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[$upright(e)^(-gamma t \/ 2)$])
  // 下：スペクトル（ω0 = 10、γ = 1）
  let kx = 1.25
  let ky = 0.32
  let cx = 3.0
  line((cx - 3.1 * kx, 0), (cx + 3.3 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((cx + 3.35 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  curve(w => (cx + kx * w, ky * 1 / (w * w + 0.25)), -3, 3, n: 300, stroke: (paint: c.orange, thickness: 1.1pt))
  line((cx, -0.05), (cx, 0.05), stroke: st)
  content((cx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_0$])
  line((cx - 0.5 * kx, 2 * ky), (cx + 0.5 * kx, 2 * ky), stroke: (paint: c.red, thickness: 0.6pt),
    mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((cx + 0.5 * kx + 0.2, 2 * ky), anchor: "west", lab(size: 8pt, fill: c.red)[幅 $gamma$])
  content((cx - 0.08, 4 * ky + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$|tilde(f)(omega)|^2$])
})

// 図10.2：|t| < T/2 だけ続く振動のスペクトル（ω0 のまわり）。続く時間 T（青）と 2T（橙の破線）
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let kx = 0.42
  let ky = 0.38
  let S(w, T) = {
    let u = w * T / 2
    if calc.abs(u) < 1e-9 { T * T } else { calc.pow(2 * calc.sin(u) / w, 2) }
  }
  line((-8.4 * kx, 0), (8.8 * kx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 4.4 * ky * 1.05), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.85 * kx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega - omega_0$])
  // T = 1（青）、T = 2（橙）。縦は T² で割らずに描き、T = 2 の山は高さ4
  curve(w => (kx * w, ky * S(w, 1)), -8, 8, n: 400, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(w => (kx * w, ky * S(w, 2)), -8, 8, n: 400, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  for (m, t) in ((2, [$2 pi \/ T$]), (-2, [$-2 pi \/ T$])) {
    let w = m * calc.pi
    line((kx * w, -0.05), (kx * w, 0.05), stroke: st)
    content((kx * w, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue, t))
  }
  content((2.6 * kx, 1.0 * ky), anchor: "west", lab(size: 8pt, fill: c.blue)[$T$])
  content((1.6 * kx, 3.4 * ky), anchor: "west", lab(size: 8pt, fill: c.orange)[$2 T$])
})

#opener(no: 10, title: [時間と振動数], subtitle: [短く鳴る音ほど、振動数はぼやける])

#goals(time: [80〜100分],
  [時刻の関数の#strong[時間のフーリエ変換]を、複素表示の約束 $upright(e)^(-ii omega t)$ に合わせて書き、空間の変換との符号の違いを説明できる],
  [信号の#strong[スペクトル] $|tilde(f)(omega)|^2$ を求め、エネルギーが角振動数ごとに分かれること（パーセバルの等式の積分の形）を使える],
  [減衰振動や長さの限られた振動のスペクトルを求め、続く時間と角振動数の広がりが反比例することを説明できる],
)

#prereq[第4節（パーセバルの等式）、第5〜8節（フーリエ変換とその性質、デルタ関数）、第3巻第7節（複素表示）、第3巻第8節（減衰振動）、第3巻第10節（共鳴の幅、Q値）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

光をプリズムに通すと色に分かれ、音を分析する装置は、音の中にどの高さの音がどれだけ含まれているかをグラフにします。

どちらも、時刻とともに変わる量を、角振動数の成分に分けています。ここまでの節は、位置 $x$ の関数を波数 $k$ の成分に分けましたが、同じ計算は、時刻 $t$ の関数にも使えます。

ただし、振動の約束（第3巻第7節）では、角振動数 $omega$ の振動を $upright(e)^(-ii omega t)$ と書きました。時間の成分をこの形にそろえるために、フーリエ変換の指数の符号を逆にします。

この節では、時間のフーリエ変換を決め、信号のエネルギーが角振動数ごとにどう分かれるか（スペクトル）を調べます。

そして、第3巻で見た減衰振動の「減り方の速さ」と、強制振動の「共鳴の幅」が、同じ $gamma$ だった理由が、フーリエ変換で見えてきます。

#recall(src: [第4節・第5〜8節、第3巻第7節・第8節・第10節])[
  - 複素表示（第3巻第7節）：角振動数 $omega$ の振動を $x(t) = "Re"[A upright(e)^(-ii omega t)]$ と書きます。$upright(e)^(-ii omega t)$ を $t$ で微分すると $-ii omega$ がかかります。
  - 減衰振動と共鳴の幅（第3巻第8節・第10節）：$dif^2 x \/ upright(d) t^2 + gamma dif x \/ upright(d) t + omega_0^2 x = 0$ で $gamma < 2 omega_0$ なら、$x = a upright(e)^(-gamma t \/ 2) cos(omega_1 t - phi)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）です。同じ振動子を周期的な力で押すと、仕事率の平均が最大の半分以上になる角振動数の幅（共鳴の幅）は $gamma$ で、Q値は $omega_0 \/ gamma$ でした。
  - フーリエ変換とデルタ関数（第5〜8節）：$x$ の関数では $tilde(f)(k) = integral f upright(e)^(-ii k x) dif x$ でした。$integral upright(e)^(ii (k - k') x) dif x = 2 pi delta(k - k')$ です（$delta$ は偶関数）。
  - パーセバルの等式（第4節）：周期関数の2乗の平均は、成分ごとの2乗の平均の和でした。
]

#part[時間のフーリエ変換]

#step(1, [成分を $upright(e)^(-ii omega t)$ にそろえる])[
  時刻 $t$ の関数 $f(t)$ を、角振動数 $omega$ の振動 $upright(e)^(-ii omega t)$ の重ね合わせで
  $ f(t) = integral_(-infinity)^infinity tilde(f)(omega) upright(e)^(-ii omega t) (dif omega) / (2 pi) $
  と書きたいとします。第5節の逆変換の式で、$x$ を $t$ に、$k$ を $-omega$ に置きかえた形です。成分の量 $tilde(f)(omega)$ を取り出すには、第5節の変換の式でも同じ置きかえをして、共役の $upright(e)^(ii omega t)$ をかけて積分します。
  $ tilde(f)(omega) = integral_(-infinity)^infinity f(t) upright(e)^(ii omega t) dif t $
  変数の名前と符号を置きかえただけなので、第5〜9節で導いた性質は、すべて符号に気をつければそのまま使えます。
]

#definition(title: [定義　時間のフーリエ変換])[
  時刻の関数 $f(t)$ について
  $ tilde(f)(omega) = integral_(-infinity)^infinity f(t) upright(e)^(ii omega t) dif t, quad f(t) = integral_(-infinity)^infinity tilde(f)(omega) upright(e)^(-ii omega t) (dif omega) / (2 pi) $
  を、#strong[時間のフーリエ変換]（Fourier transform in time）とその逆変換と呼びます。
]

#readeq[
  - #strong[意味]：$tilde(f)(omega) dif omega \/ 2 pi$ は、角振動数が $omega$ と $omega + dif omega$ のあいだの振動 $upright(e)^(-ii omega t)$ の量です。
  - #strong[符号]：空間は $upright(e)^(-ii k x)$ で分けて $upright(e)^(ii k x)$ で戻し、時間は $upright(e)^(ii omega t)$ で分けて $upright(e)^(-ii omega t)$ で戻します。$x$ の正の向きに進む波を $upright(e)^(ii (k x - omega t))$ と書くとき（$k > 0$、$omega > 0$。実部 $cos(k x - omega t)$ の山は、$t$ とともに $x$ の正の向きへ動きます）、空間の成分は $upright(e)^(ii k x)$、時間の成分は $upright(e)^(-ii omega t)$ だからです。
  - #strong[性質の置きかえ]：微分 $dif f \/ upright(d) t$ の変換は $-ii omega tilde(f)$（複素表示の規則と同じ）、$f(t - t_0)$ の変換は $upright(e)^(ii omega t_0) tilde(f)$、$delta(t)$ の変換は1、$upright(e)^(-ii omega_0 t)$ の変換は $2 pi delta(omega - omega_0)$ です。
  - #strong[単位]：$tilde(f)$ の単位は、$f$ の単位に s をかけたものです。$omega$ の単位は rad/s です。
  - #strong[確かめ]：$f$ が実数なら、共役をとると $overline(tilde(f)(omega)) = tilde(f)(-omega)$ です。負の角振動数の成分は、正の角振動数の成分の共役で、2つ合わせて実数の振動になります。
]

#stuck[
  #qa(
    [時間の変換で $upright(e)^(ii omega t)$ をかけて積分すると、空間の変換とまちがえそうです。覚え方はありますか。],
    [「戻す式の成分が、物理の約束の形」と覚えます。時間の成分は振動の約束 $upright(e)^(-ii omega t)$、空間の成分は $upright(e)^(ii k x)$ です。分けるときは、成分の共役をかけて積分します（共役をとる内積で、係数を取り出すのと同じです）。],
  )
]

#part[スペクトル]

#step(2, [エネルギーを、角振動数ごとに分ける])[
  抵抗に電圧 $f(t)$ をかけると、発熱の割合は $f^2$ に比例します。$f$ が1回だけの信号なら、全部の発熱は $integral f^2 dif t$ に比例します。

  この量を、$tilde(f)$ で書きます。$f$ を複素数の値にも使えるように、$integral |f|^2 dif t = integral overline(f) f dif t$ を計算します。$f$ と $overline(f)$ を逆変換の式で書くと
  $ integral_(-infinity)^infinity |f(t)|^2 dif t = integral integral overline(tilde(f)(omega')) tilde(f)(omega) [integral_(-infinity)^infinity upright(e)^(ii (omega' - omega) t) dif t] (dif omega') / (2 pi) (dif omega) / (2 pi) $
  です。中の $t$ の積分は $2 pi delta(omega' - omega)$ なので、$omega'$ の積分で $omega' = omega$ の値が取り出され
  $ integral_(-infinity)^infinity |f(t)|^2 dif t = integral_(-infinity)^infinity |tilde(f)(omega)|^2 (dif omega) / (2 pi) $
  です。これは、第4節のパーセバルの等式を、周期のない信号に広げたものです。左辺の全部のエネルギーが、右辺では角振動数ごとの量の和（積分）に分かれています。
]

#definition(title: [定義　スペクトル])[
  信号 $f(t)$ の時間のフーリエ変換の大きさの2乗 $|tilde(f)(omega)|^2$ を、角振動数の関数として見たものを、$f$ の#strong[スペクトル]（spectrum）と呼びます。

  $|tilde(f)(omega)|^2 dif omega \/ 2 pi$ は、角振動数が $omega$ と $omega + dif omega$ のあいだにある分の $integral |f|^2 dif t$ です。
]

#readeq[
  - #strong[意味]：スペクトルは、信号のエネルギー（に比例する量）が、角振動数にどう分かれているかを表します。$f$ が実数なら $|tilde(f)(-omega)| = |tilde(f)(omega)|$ なので、正の角振動数の側だけを見て、2倍すれば十分です。
  - #strong[位相は消える]：$|tilde(f)|^2$ には $tilde(f)$ の位相が入りません。信号を時間 $t_0$ だけ遅らせても、変換には大きさ1の $upright(e)^(ii omega t_0)$ がかかるだけなので、スペクトルは変わりません。
  - #strong[確かめ]：$f(t) = delta(t)$（瞬間の打撃）なら、$tilde(f) = 1$ で、スペクトルはすべての角振動数で同じ高さです。打撃には、あらゆる角振動数の成分が同じだけ含まれます。
]

#example("read-20",title: [減衰振動のスペクトル])[
  時刻0にたたかれて鳴り始め、だんだん小さくなる鐘の振動を、複素表示で
  $ f(t) = theta(t) upright(e)^(-gamma t \/ 2) upright(e)^(-ii omega_0 t) $
  とします（実際の振動は、この実部 $theta(t) upright(e)^(-gamma t \/ 2) cos omega_0 t$ です。図10.1の上）。$gamma$ が $omega_0$ より十分小さいとして、ここでは角振動数の変化（$omega_1$ と $omega_0$ の違い）を気にしません。変換は
  $ tilde(f)(omega) = integral_0^infinity upright(e)^(-gamma t \/ 2) upright(e)^(ii (omega - omega_0) t) dif t = 1 / (gamma \/ 2 - ii (omega - omega_0)) $
  です（$t -> infinity$ で $upright(e)^(-gamma t \/ 2) -> 0$ です）。スペクトルは
  $ |tilde(f)(omega)|^2 = 1 / ((omega - omega_0)^2 + gamma^2 \/ 4) $
  で、$omega = omega_0$ に山があり、$omega - omega_0 = plus.minus gamma \/ 2$ で高さが半分になります。山の高さが半分以上の角振動数の幅は $gamma$ です（図10.1の下）。

  これは、第3巻第10節の共鳴の幅 $gamma$ と同じです。自由に鳴る振動が $upright(e)^(-gamma t \/ 2)$ で減る（エネルギーなら $upright(e)^(-gamma t)$ で減る）ことと、スペクトルや共鳴の山の幅が $gamma$ であることは、フーリエ変換で結びついた、同じ1つの性質です（第11節で確かめます）。

  長く鳴り続ける鐘（$gamma$ が小さい、Q値が大きい）ほど、音の高さは鋭く決まります。

  パーセバルの等式でも確かめます。左辺は、$|f|^2 = upright(e)^(-gamma t)$（$t > 0$）を積分して $1 \/ gamma$ です。右辺は、$u = omega - omega_0$、$b = gamma \/ 2$ とおいて
  $ integral_(-infinity)^infinity 1 / (u^2 + b^2) (dif u) / (2 pi) = 1 / (2 pi) times pi / b = 1 / gamma $
  で、一致します（$u = b tan phi$ と置換すると、積分は $pi \/ b$ です）。
]

#zu("10.1", fig101, [上：時刻0から鳴る減衰振動（青）と、振れ幅 $upright(e)^(-gamma t \/ 2)$（赤の破線）。下：そのスペクトル $|tilde(f)(omega)|^2$（正の角振動数の山）。$omega_0$ に山があり、高さが半分になる幅は $gamma$。])

#part[続く時間と、角振動数の広がり]

#step(3, [長さの限られた振動])[
  時間 $T$ のあいだだけ続く振動 $f(t) = upright(e)^(-ii omega_0 t)$（$|t| < T \/ 2$、ほかで0）の変換は
  $ tilde(f)(omega) = integral_(-T \/ 2)^(T \/ 2) upright(e)^(ii (omega - omega_0) t) dif t = (2 sin ((omega - omega_0) T \/ 2)) / (omega - omega_0) $
  です。第5節で変換した四角い山は$|x| < a$で1、ほかで0でした。その変換$2 sin(k a) \/ k$の$k$を$omega - omega_0$に、$a$を$T \/ 2$に置きかえると、上の式になります。

  スペクトルは $omega_0$ に山があり、最初に0になるのは $(omega - omega_0) T \/ 2 = plus.minus pi$ のところです。山の幅（0から0まで）は $4 pi \/ T$ です（図10.2）。

  振動数 $omega \/ 2 pi$ で言いかえると、山の幅は $2 \/ T$ で、続く時間 $T$ と振動数の広がりの積は2で、1と同じくらいの大きさの数になります。

  第7節の幅の反比例関係を、時間と振動数で言いかえたものです。
]

#zu("10.2", fig102, [$|t| < T \/ 2$ だけ続く振動のスペクトル。続く時間 $T$（青）の山は幅 $4 pi \/ T$ で、$2 T$（橙の破線）にすると、山の幅は半分になり、高さは4倍になる。])

#misread[
  「振動数は、振動の続く時間によらず、いつもはっきり1つに決まる」は誤りです。時間 $T$ だけ続く振動には、$2 pi \/ T$ ほどの角振動数の広がりが必ずあります。

  たとえば、0.010 s だけ鳴る音には、100 Hz ほどの振動数の広がりがあり、短い「プツッ」という音には、はっきりした高さが聞き取れません。どんなに精密な測定器でも、この広がりは消せません。
]

#summary[時間のフーリエ変換は $tilde(f)(omega) = integral f upright(e)^(ii omega t) dif t$、スペクトル $|tilde(f)|^2$ はエネルギーの角振動数の分布です。減衰の速さがスペクトルの幅になります。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  $gamma > 0$ として、$f(t) = theta(t) upright(e)^(-gamma t \/ 2)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　時間のフーリエ変換 $tilde(f)(omega)$ とスペクトル $|tilde(f)(omega)|^2$ を求め、高さが半分になる角振動数の幅を答えなさい。],
    [(2)　$integral |f|^2 dif t$ と $integral |tilde(f)|^2 dif omega \/ 2 pi$ を計算して、等しいことを確かめなさい。],
  )
]

#exercise("s10.2", [10.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f$ はなめらかで、$|f|$ と $|dif f \/ upright(d)t|$ の実数全体での積分は有限とします。$f$ が $t -> plus.minus infinity$ で0になるとき、$dif f \/ upright(d) t$ の時間のフーリエ変換が $-ii omega tilde(f)(omega)$ になることを、部分積分で示しなさい。空間の変換では $dif f \/ upright(d) x$ の変換が $ii k tilde(f)(k)$ でした。符号が逆になる理由を、戻す式の成分の形から説明しなさい。],
    [(2)　$|t| < T \/ 2$で$upright(e)^(-ii omega_0 t)$、ほかで0の音を考えます。$omega_0 \/ (2 pi) = 440$~Hz、$T = 0.10$~sとします。440~Hzの山の両側で初めて大きさが0になる2点の間隔を、振動数（Hz）で答えなさい。],
  )
]

#exercise("s10.3", [10.3])[
  正の角振動数が近い2つの振動の和 $f(t) = cos omega_1 t + cos omega_2 t$を考えます。$0 < omega_1 < omega_2 < 2 omega_1$ とし、2つの差は $omega_1$ に比べて十分小さいとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f$ の時間のフーリエ変換を、デルタ関数で書きなさい。],
    [(2)　$f$ は、角振動数 $|omega_1 - omega_2|$ のうなりのように強弱をくり返します。それでも、角振動数 $|omega_1 - omega_2|$ の成分は、変換に含まれていますか。理由とともに答えなさい。],
  )
]

#exercise("s10.4", [10.4])[
  440 Hz のおんさの音を、$omega_0=2 pi times 440$~rad/s、$gamma>0$ として $f(t)=theta(t) upright(e)^(-gamma t \/ 2) upright(e)^(-ii omega_0 t)$ で表します。振れ幅が 2.0 s ごとに $1 \/ upright(e)$ 倍になって小さくなりました。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$gamma$ を求め、$|tilde(f)(omega)|^2$ の正の側の山で、高さが最大値の半分になる2点の間隔を、角振動数（rad/s）と振動数（Hz）で答えなさい。],
    [(2)　Q値 $omega_0 \/ gamma$ を求めなさい。],
  )
]

#deepdive[
  時間のフーリエ変換の符号の約束は、このシリーズでは振動の複素表示に合わせてあり、因果律（原因より前に結果が出ない）を満たす応答関数では、分母が0になる点が、複素数の $omega$ の平面の下半分に来ます（第25巻第12節「振動とフーリエ積分」）。

  原子が光を出すときのスペクトルの線の幅も、この節の#study-ref("read-20")[解説例「減衰振動のスペクトル」]と同じしくみで、励起された状態の寿命で決まります（第44巻第2節「フェルミの黄金律」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時間のフーリエ変換を書き、空間の変換との符号の違いを説明できる], [ステップ1、時間のフーリエ変換の定義、式を読む、手が止まりやすいところ、確認問題10.2・10.3]),
  ([スペクトルを求め、エネルギーが角振動数ごとに分かれることを使える], [ステップ2、スペクトルの定義、式を読む、#study-ref("read-20")[解説例「減衰振動のスペクトル」]、確認問題10.1・10.3]),
  ([減衰振動や長さの限られた振動のスペクトルを求め、続く時間と角振動数の広がりの関係を説明できる], [#study-ref("read-20")[解説例「減衰振動のスペクトル」]、ステップ3、図10.1・10.2、よくある誤解、確認問題10.2・10.4]),
)

#nextsec([第11節　線形応答])[
  この節で、信号を角振動数の成分に分けて、エネルギーの分け方を見ました。最後の節では、振動子に加える力を角振動数の成分に分けると、変位の成分は力の成分の何倍か（応答関数）で決まり、時間の世界では、瞬間の力への応答（インパルス応答）との畳み込みになることを示します。
]
]
