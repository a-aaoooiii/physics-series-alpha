#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第53巻", title: "物性物理Ⅱ", subtitle: "電子とバンド、半導体", part: "第7部　発展編", total: 10)
#set page(margin: (x: 18.2mm, top: 20mm, bottom: 20mm))
#show regex("[一二三四五六七八九十]つ|ずつ|この巻|この節|何個|何倍|次元|成分|方向|ステップ[0-9]+([・〜][0-9]+)*|[0-9]+分の[0-9]+|ラジアン"): it => box(it)
#show math.equation.where(block:false): it => box(inset:(x:1.1pt),it)
#show regex("逆格子|単位胞|原子|波数|電子|正孔|有効質量|電流|密度|電場|磁場|半導体|振動数|エネルギー|整数倍|種類|pn接合|[np]型"): it => box(it)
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
