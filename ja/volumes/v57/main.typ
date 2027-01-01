#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第57巻", title: "素粒子物理", subtitle: "対称性とゲージ原理で、物質と力を整理する", part: "第7部　発展編", total: 12)
#set page(margin: (x: 18.2mm, top: 20mm, bottom: 20mm))
#show regex("[一二三四五六七八九十]つ|ずつ|この巻|この節|何個|何倍|次元|成分|方向|ステップ[0-9]+([・〜][0-9]+)*|[0-9]+分の[0-9]+|ラジアン"): it => box(it)
#show math.equation.where(block:false): it => box(inset:(x:1.1pt),it)
#show regex("[ぁ-ん]{2,5}。$|[SU]+（[123]）|クォーク|レプトン|陽子|中性子|陽電子|電子|光子|ゲージ場|運動量|エネルギー|ボソン|アイソスピン|パリティ|スピン|ニュートリノ|ヒッグス|相互作用|伝搬関数|断面積|自由度|結合定数|重項|種類"): it => box(it)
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
#fitted(fit, "main", "11")[#include "sec11.typ"]
#fitted(fit, "main", "12")[#include "sec12.typ"]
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
#fitted(fit, "ans", "11")[#include "sec11-ans.typ"]
#fitted(fit, "ans", "12")[#include "sec12-ans.typ"]
#include "ans-back.typ"

#include "review-ans.typ"
