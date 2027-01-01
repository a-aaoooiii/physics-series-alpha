#import "/template/physics.typ": *
#import "@preview/cjk-spacer:0.2.1": pre-latin-ghost, post-latin-ghost

// 単位の計算が行末で割れないよう箱に入れ、和文とのあいだの四分アキは cjk-spacer と同じ見えない欧文字で保つ（本冊 sec09.typ と同じ部品）
#let nb(body) = pre-latin-ghost + box(body) + post-latin-ghost

#ans-chapter([第9節　連続の式と拡散方程式])

#answer("s9.1", [9.1], aim: [流れの密度 $j$ が「単位面積・単位時間あたりに通り抜ける量」であることを、面と単位で言えること。連続の式を具体的な関数で確かめること。速度がどこでも同じなら、$bold(j) = rho bold(v)$ の流れで、密度の分布が形を変えずに速さ $v$ で運ばれること。])[
  #strong[(1)]　$j$ は、$x$ 軸に垂直な面を、1 m² あたり・1秒あたりに、$x$ の正の向きへ通り抜ける質量です。単位は #nb[(kg/m³) $times$ (m/s) = kg/(m²·s)] です。短い時間 $Delta t$ のあいだに面を通り抜けるのは、面から上流側へ距離 $v Delta t$ 以内にあった物質で、面積 1 m² あたりの質量は $rho v Delta t$ です。$Delta t$ で割ると、1秒あたり $rho v$ になります。

  #strong[(2)]　$X = (x - v t)^2 \/ a^2$ とおくと $rho = rho_0 upright(e)^(-X)$ です。合成関数の微分で
  $ (partial X)/(partial t) = (2 (x - v t))/a^2 dot (-v), quad (partial X)/(partial x) = (2 (x - v t))/a^2 $
  なので
  $ (partial rho)/(partial t) = -rho (partial X)/(partial t) = (2 v (x - v t))/a^2 rho, quad (partial rho)/(partial x) = -(2 (x - v t))/a^2 rho $
  です。$j = rho v$ で $v$ は定数なので、$partial j \/ partial x = v thin partial rho \/ partial x = -2 v (x - v t) rho \/ a^2$ です。足すと
  $ (partial rho)/(partial t) + (partial j)/(partial x) = (2 v (x - v t))/a^2 rho - (2 v (x - v t))/a^2 rho = 0 $
  で、連続の式が成り立ちます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　密度は $x - v t$ だけの関数です。時刻 $t$ の分布は、時刻0の分布 $rho_0 upright(e)^(-x^2 \/ a^2)$ の $x$ を $x - v t$ に置きかえたもの、つまり、$x$ の正の向きに $v t$ だけ平行移動したものです。$upright(e)^(-X)$ は $X = 0$ でいちばん大きいので、山の頂上（$x - v t = 0$）は $x = v t$ にあります。山は形を変えずに、速さ $v$ で $x$ の正の向きへ動いていきます。物質が速度 $v$ で運ばれていることと、ぴったり合っています。
  ]
]

#pagebreak(weak:true)
#answer("s9.2", [9.2], aim: [連続の式の導き方（ステップ2〜5）を、熱を出すものがある場合にも、自分で組み立てられること。フーリエの法則と組み合わせて、温度が従う方程式を導けること。])[
  #strong[(1)]　ヒーターは、$V$ の中で1秒間に $integral_V q dif V$ の熱を出します。表面 $S$ からは、1秒間に $integral.surf_S (bold(j) dot hat(bold(n))) dif S$ の熱が出ていきます（$hat(bold(n))$ は外向き）。$U$ は、ヒーターが出す熱の分だけ増え、表面から出ていく熱の分だけ減るので
  $ (dif U)/(dif t) = -integral.surf_S (bold(j) dot hat(bold(n))) dif S + integral_V q dif V $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　左辺は、ステップ3と同じく $integral_V (partial u \/ partial t) dif V$ です。右辺の面積分は、ステップ4と同じくガウスの定理で $integral_V (op("div") bold(j)) dif V$ になります。すべてを左辺に集めると
  $ integral_V ((partial u)/(partial t) + op("div") bold(j) - q) dif V = 0 $
  です。これがどんな領域 $V$ でも成り立つので、ステップ5と同じ理由で、かっこの中はどの点でも0です。
  $ (partial u)/(partial t) + op("div") bold(j) = q $
  ここに、$partial u \/ partial t = C thin partial T \/ partial t$ と、フーリエの法則から出る $op("div") bold(j) = -kappa nabla^2 T$ を入れると
  $ C (partial T)/(partial t) - kappa nabla^2 T = q $
  です。$kappa nabla^2 T$ を右辺へ移し、両辺を $C$ で割ると
  $ (partial T)/(partial t) = D nabla^2 T + q/C, quad D = kappa/C $
  が得られます。$q = 0$ なら、拡散方程式 $partial T \/ partial t = D nabla^2 T$ に戻ります。$q \/ C$ の単位は #nb[(W/m³) $div$ (J/(m³·K)) = K/s] で、左辺の単位とそろっています。
  ]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [凹凸が消えるまでの時間が波長の2乗に比例することを、式から読むこと。拡散の時間 $L^2 \/ D$ で桁を見積もり、身のまわりの現象を説明すること。])[
  #strong[(1)]　$lambda = 2 pi \/ k$ なので、波長を半分にすると $k$ は2倍になり、$k^2$ は4倍になります。時間 $1 \/ (D k^2)$ は $k^2$ に反比例するので、$1 \/ 4$ 倍になります。

  #strong[(2)]　$L = 5$~cm $= 5 times 10^(-2)$~m なので、$L^2 = 2.5 times 10^(-3)$~m² です。
  - 鉄：$2.5 times 10^(-3) \/ (2 times 10^(-5)) approx 1 times 10^2$~s（2分ほど）。
  - 木：$2.5 times 10^(-3) \/ (1 times 10^(-7)) = 2.5 times 10^4$~s（7時間ほど）。

  鉄の熱拡散率は、木のおよそ200倍です。だから、熱が柄の先まで届く時間は、鉄では木のおよそ200分の1ですみます。

  お茶を飲むあいだの数分で、鉄の柄は先まで熱くなりますが、木の柄の先はほとんど温まりません。
]
]
