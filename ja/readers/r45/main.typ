#import "/template/companion.typ": *
#let fit = json("fit.json")
#show regex("(本編|読み物|問題集|巻) 第"): it => it.text.replace(" ", "")
#show: book.with(kind: "reader", vol: "第45巻", title: "量子統計", subtitle: "番号のない粒を数えると、世界はどう変わるのか", part: "第6部　量子の世界", total: 6)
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
