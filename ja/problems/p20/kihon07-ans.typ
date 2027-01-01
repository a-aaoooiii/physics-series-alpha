#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：コイルの電流（左）と R' の電流（右）。t < 0 は 3.0 A と 0.061 A、t > 0 は ±3.0 e^{−t/τ}（τ = 1.0 ms）
#let k07-axes() = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (0.85, 0.62)
  line((-1.25 * sx, 0), (4 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.3 * sy), (0, 3.3 * sy + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$ (ms)])
  for k in (1, 2, 3, 4) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
  }
  for k in (-3, 3) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
  }
}
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 0.62)
  // コイルの電流
  k07-axes()
  for k in (1, 2, 3, 4) { content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$]) }
  content((-0.1, 3 * sy + 0.08), anchor: "south-east", lab(size: 8pt)[3.0])
  content((0, 3.3 * sy + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[コイルの電流 (A)])
  line((-1.2 * sx, 3 * sy), (0, 3 * sy), stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(t => 3 * calc.exp(-t), 0, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, 3 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // R' の電流
  group({
    translate((6.6, 0))
    k07-axes()
    for k in (1, 2, 3, 4) { content((k * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$#k$]) }
    content((-0.1, -3 * sy), anchor: "east", lab(size: 8pt)[$-3.0$])
    content((0, 3.3 * sy + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$R'$ の電流 (A)])
    line((-1.2 * sx, 0.061 * sy), (0, 0.061 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
    line((0, 0.061 * sy), (0, -3 * sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dotted"))
    fplot(t => -3 * calc.exp(-t), 0, 4, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt))
    content((-0.12, 0.16), anchor: "south-east", lab(size: 8pt, fill: c.orange)[0.061])
  })
})

#solution([7], level: "kihon", title: [スイッチを切ると、電池よりずっと高い電圧], aim: [スイッチを切った瞬間に、変わらないもの（コイルの電流）と、変わるもの（抵抗の電流と両端のポテンシャルの差）を区別すること。残った回路の方程式を立て、エネルギーのゆくえを追うこと。], fuda: "20-5, 20-6", back: [第5節の自己誘導の起電力と回路の方程式、時定数、第6節のコイルのエネルギー])[
  #plan[電流が一定のあいだは、コイルの自己誘導の起電力は0で、コイルはただの抵抗 $r$ と同じです。スイッチを切ると、電池は回路から外れ、コイルと $R'$ だけの1つの輪が残ります。コイルの電流は一瞬では変われないので、切った直後も $I_0$ のままです。この電流が、行き場を求めて $R'$ を通ることに注目します。]
  #solve[
    #strong[(1)]　電流が一定なので、コイルの自己誘導の起電力 $-L thin upright(d) I \/ upright(d) t$ は0です。コイルの両端にも、$R'$ の両端にも、電池の 6.0 V がそのままかかっています。
    $ I_0 = 6.0 / 2.0 = 3.0 "A", quad 6.0 / 98 approx 0.061 "A" $
    #kotae[コイルは $I_0 = 3.0$~A、$R'$ は 0.061 A。]

    #strong[(2)]　もしコイルの電流が一瞬で変わると、$upright(d) I \/ upright(d) t$ の大きさが限りなく大きくなり、限りなく大きな起電力が要ることになります。そのようなことは起こらないので、切った直後のコイルの電流は、$I_0 = 3.0$~A のままです。

    スイッチが切れると、電流の通る道は、コイルを上から下へ通り、$R'$ を下から上へ通って戻る、1つの輪だけです。この輪を、電流の向きに1周します。自己誘導の起電力が、2つの抵抗に電流を流しているので
    $ -L (dif I) / (dif t) = (r + R') I $
    です。$L$ で割ると、$upright(d) I \/ upright(d) t = -I \/ tau$、$tau = L \/ (r + R')$ の形になります。$t = 0$ で $I = I_0$ となる解は、次のとおりです。
    $ I(t) = I_0 ee^(-t \/ tau), quad tau = 0.10 / (2.0 + 98) = 1.0 times 10^(-3) "s" $

    $R'$ には、コイルと同じ電流が、下から上へ流れます。上から下が正なので、$R'$ の電流は $-I_0 ee^(-t \/ tau)$ です。切った瞬間に、$+0.061$~A から $-3.0$~A へ、向きを変えて跳びます（図2）。

    #zu([2], fig-k07a, [左：コイルの電流。時刻0でつながっていて、時定数 $tau = 1.0$~ms で減っていく（破線は時刻0での接線）。右：$R'$ の電流。時刻0に、小さな正の値から $-3.0$~A へ跳ぶ。])

    切った直後の $R'$ の両端のポテンシャルの差の大きさは
    $ R' I_0 = 98 times 3.0 = 294 "V" $
    で、電池の $294 \/ 6.0 = 49$ 倍です。この 49 は、$R' \/ r = 98 \/ 2.0$ と同じ数です。電池の起電力は $r I_0$ に等しいので、比をとると $I_0$ が約分されるからです。
    #kotae[$I(t) = I_0 ee^(-t \/ tau)$、$tau = L \/ (r + R') = 1.0$~ms。グラフは図2。\ 切った直後のポテンシャルの差は 294 V で、電池の起電力の 49 倍。]

    #strong[(3)]　切ったときのコイルのエネルギーは、次のとおりです。
    $ 1 / 2 L I_0^2 = 1 / 2 times 0.10 times 3.0^2 = 0.45 "J" $
    電流が0になるまでに、このエネルギーは、$r$ と $R'$ ですべて熱に変わります。2つには、どの時刻にも同じ電流が流れているので、熱は抵抗の大きさの比 $r : R'$ に分かれます。
    $ 0.45 times 98 / (2.0 + 98) approx 0.44 "J" $

    $R'$ がないと、スイッチを切ったときに、コイルの電流の行き場がなくなります。電流はごく短い時間に0へ減らされるので、$upright(d) I \/ upright(d) t$ の大きさが非常に大きくなり、自己誘導の起電力も非常に大きくなります。

    この起電力が、開きかけたスイッチのせまいすき間にかかります。すき間の空気の中で放電が起こり、電流は火花になってすき間を渡ります。コイルにたくわえられていたエネルギーは、この火花で熱や光に変わります。
    #kotae[コイルのエネルギーは 0.45 J、そのうち $R'$ で 0.44 J が熱になる。\ $R'$ がないと、電流が急に減って大きな起電力が生まれ、すき間で放電が起こるから。]
  ]
  #verify(
    limit: [$R' = r$ なら、切った直後の差は $r I_0 = 6.0$~V で、電池と同じです。$R'$ を大きくしていくと、差 $R' I_0$ は限りなく大きくなります。これは、「$R'$ をつながない」ときに火花が飛ぶことと合っています。],
    number: [$R'$ での熱を、電流の式から直接足し合わせます。$ee^(-2 t \/ tau)$ を0から $infinity$ まで積分すると $tau \/ 2$ なので、$R' I_0^2 times tau \/ 2 = 98 times 9.0 times 0.50 times 10^(-3) approx 0.44$~J で、(3) と一致します。],
  )
  #pitfall[
    - 切った直後の $R'$ の両端の差も 6.0 V だと考える→$R'$ の電流が 0.061 A のまま続くと思っています。続くのは、コイルの電流のほうです。→コイルと $R'$ は1つの輪になっているので、同じ大きさの電流が流れるはずです。コイルの 3.0 A と合わないことで気づけます。
    - 時定数を $L \/ r = 50$~ms とする→スイッチを切ったあとの電流は、$R'$ も通ります。→このまま $R'$ の熱を計算すると $98 times 9.0 times 0.025 approx 22$~J になり、たくわえられていた 0.45 J をこえるので、(3) で気づけます。
    - $R'$ の電流の向きを、切る前と同じに描く→コイルの電流は、上から下への向きを保ちます。1つの輪なので、$R'$ では下から上になります。→「コイルから流れ出た電流が、どこを通って戻るか」を、図1の上でたどると気づけます。
  ]
  #further[$R'$ を10倍の $980 thin Omega$ にすると、切った直後の差も10倍の 2940 V になり、時定数はほぼ $1 \/ 10$ の 0.10 ms になります。たくわえたエネルギーは同じなので、高い電圧が出る時間は、それだけ短くなります。電池から、短い時間だけ高い電圧を作る装置は、このしくみを使っています。]
]
