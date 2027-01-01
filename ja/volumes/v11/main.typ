#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第11巻", title: "粒子から場へ", subtitle: "弦の波動方程式と波の性質", part: "第2部　振動から場へ", total: 11)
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
#include "ans-back.typ"

#include "review-ans.typ"
