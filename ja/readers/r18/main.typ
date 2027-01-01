#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "reader", vol: "第18巻", title: "静電場Ⅱ", subtitle: "電荷の並び方を知らないまま、電場はどうやって決まるのか", part: "第3部　電場と磁場", total: 5)
// 章扉と節の札では巻号の前の欧文空白を除く。
#show regex("(読み物|本編|巻) | 第"): it => it.text.replace(" ", "")
#include "front.typ"
#fitted(fit, "main", "intro")[#include "intro.typ"]
#fitted(fit, "main", "1")[#include "ch1.typ"]
#fitted(fit, "main", "2")[#include "ch2.typ"]
#fitted(fit, "main", "3")[#include "ch3.typ"]
#fitted(fit, "main", "4")[#include "ch4.typ"]
#fitted(fit, "main", "5")[#include "ch5.typ"]
#fitted(fit, "main", "outro")[#include "outro.typ"]
#include "words.typ"
