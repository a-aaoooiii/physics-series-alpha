#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第56巻", title: "原子核物理", subtitle: "陽子と中性子の量子力学で、結合と崩壊を読む", part: "第7部　発展編", total: 10)
#set page(margin: (x: 18.2mm, top: 20mm, bottom: 20mm))
#show regex("[一二三四五六七八九十]つ|ずつ|この巻|この節|何個|何倍|次元|成分|方向|ステップ[0-9]+([・〜][0-9]+)*|[0-9]+分の[0-9]+|ラジアン"): it => box(it)
#show math.equation.where(block:false): it => box(inset:(x:1.1pt),it)
#show regex("[ぁ-ん]{2,5}。$"): it => box(it)
#show regex("原子核|原子|核子|陽子|中性子|重陽子|陽電子|電子|光子|準位|エネルギー|スピン|パリティ|半減期|核融合|核分裂|崩壊|質量数|魔法数|放射能|ニュートリノ|ガモフ|クーロン|ポテンシャル"): it => box(it)
#include "front.typ"


#fitted(fit, "main", "1")[#include "sec01.typ"]
#fitted(fit, "main", "2")[#include "sec02.typ"]
#fitted(fit, "main", "3")[#include "sec03.typ"]
#fitted(fit, "main", "4")[#include "sec04.typ"]
#fitted(fit, "main", "5")[#include "sec05.typ"]
#fitted(fit, "main", "6")[#include "sec06.typ"]
#fitted(fit, "main", "7")[#include "sec07.typ"]
#fitted(fit, "main", "8")[#include "sec08.typ"]
#fitted(fit, "main", "9")[#include "sec09.typ"]
#fitted(fit, "main", "10")[#include "sec10.typ"]
#include "back.typ"

#include "review.typ"
#include "examples-ans.typ"

#include "ans-front.typ"
#fitted(fit, "ans", "1")[#include "sec01-ans.typ"]
#fitted(fit, "ans", "2")[#include "sec02-ans.typ"]
#fitted(fit, "ans", "3")[#include "sec03-ans.typ"]
#fitted(fit, "ans", "4")[#include "sec04-ans.typ"]
#fitted(fit, "ans", "5")[#include "sec05-ans.typ"]
#fitted(fit, "ans", "6")[#include "sec06-ans.typ"]
#fitted(fit, "ans", "7")[#include "sec07-ans.typ"]
#fitted(fit, "ans", "8")[#include "sec08-ans.typ"]
#fitted(fit, "ans", "9")[#include "sec09-ans.typ"]
#fitted(fit, "ans", "10")[#include "sec10-ans.typ"]
#include "ans-back.typ"

#include "review-ans.typ"
