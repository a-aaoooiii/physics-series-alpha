#import "/template/companion.typ": *
#let fit = json("fit.json")
#show regex("(読み物|本編|巻) 第"): it => it.text.replace(" ", "")
#show: book.with(kind: "reader", vol: "第48巻", title: "一般相対論Ⅰ", subtitle: "落ちている人から重力が消えるなら、重力とは何なのか", part: "第7部　発展編", total: 6)
#include "front.typ"
#fitted(fit, "main", "intro")[#include "intro.typ"]
#fitted(fit, "main", "1")[#include "ch1.typ"]
#fitted(fit, "main", "2")[#include "ch2.typ"]
#fitted(fit, "main", "3")[#include "ch3.typ"]
#fitted(fit, "main", "4")[#include "ch4.typ"]
#fitted(fit, "main", "5")[#include "ch5.typ"]
#fitted(fit, "main", "6")[#include "ch6.typ"]
#fitted(fit, "main", "outro")[#include "outro.typ"]
#include "words.typ"
