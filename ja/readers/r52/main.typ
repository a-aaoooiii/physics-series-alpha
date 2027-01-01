#import "/template/companion.typ": *
#let fit = json("fit.json")
#show regex("(読み物|本編|巻) 第"): it => it.text.replace(" ", "")
#show: book.with(kind: "reader", vol: "第52巻", title: "物性物理Ⅰ", subtitle: "同じ並びのくり返しは、固体の何を決めているのか", part: "第7部　発展編", total: 6)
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
