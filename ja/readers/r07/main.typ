#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "reader", vol: "第7巻", title: "回る世界", subtitle: "運動の法則は、回る世界でどう姿を変えるのか", part: "第1部　運動と変化", total: 5)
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
