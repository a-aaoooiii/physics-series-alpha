#import "/template/companion.typ": *

#cover(
  kind: "prob-ans", vol: "第25巻", title: "複素関数論", subtitle: "正則関数と留数、平面の場と振動への応用", part: "第4部　複素関数・放射・相対論",
  outcomes: (
    [全25問。問題と同じ番号順],
    [基本・標準・発展・総合の4段階],
    [各問にねらいと本編の参照先を掲載],
  ),
  info: (
    [本編第25巻に対応],
    [2026年12月　第1版],
  ),
)

#chapter(kind: "front", title: [解説の項目], lead: [各問の解説は次の5項目です。])

見出しには段階、番号、題を示します。本編の参照先は巻・節と手法の名称です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 7pt, y: 6pt),
  fill: (_, y) => if calc.odd(y) { c.gray-l } else { none },
  text(weight: "bold", fill: c.blue)[方針], [何に注目し、どの道具を、なぜその順で使うか。ほかの道すじがあれば、それも1行で書いてあります。],
  text(weight: "bold")[解き方], [小問ごとに、手順をすべて書いてあります。式変形は1行ずつで、操作の前にその理由があります。小問の終わりの、左に線のある行が、その小問の答えです。],
  text(weight: "bold", fill: c.green)[確かめ], [答えの単位がそろうか、パラメータを0や無限大にしたときに知っている結果に戻るか、数を入れて大きさがもっともらしいか。],
  text(weight: "bold", fill: c.red)[よくある誤り], [誤りの例、原因と判別方法。],
  text(weight: "bold", fill: c.purple)[もう一歩], [条件を変えるとどうなるか、どんな一般化ができるか、先の巻のどこにつながるか。],
)
