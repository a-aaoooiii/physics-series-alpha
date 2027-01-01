#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "reader", vol: "第10巻", title: "フーリエ解析", subtitle: "込み入った形を波に分けると、何が見えてくるのか", part: "第2部　振動から場へ", total: 5)
#show regex("(読み物|本編|巻) 第"): it => it.text.replace(" ", "")
#include "front.typ"
#fitted(fit, "main", "intro")[#include "intro.typ"]
#fitted(fit, "main", "1")[#include "ch1.typ"]
#fitted(fit, "main", "2")[#include "ch2.typ"]
#fitted(fit, "main", "3")[#include "ch3.typ"]
#fitted(fit, "main", "4")[#include "ch4.typ"]
#fitted(fit, "main", "5")[#include "ch5.typ"]
#fitted(fit, "main", "outro")[#include "outro.typ"]
#include "words.typ"
