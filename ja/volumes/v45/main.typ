#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第45巻", title: "量子統計", subtitle: "フェルミ粒子とボース粒子", part: "第6部　量子の世界", total: 12)
#show regex("[一二三四五六七八九十]つ|ずつ|この巻|この節|何個|何倍|何割|温度|密度|[0-9]+重項|[0-9]+万倍|フェルミ粒子|ボース粒子|[0-9]+分の[0-9]+"): it => box(it)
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
