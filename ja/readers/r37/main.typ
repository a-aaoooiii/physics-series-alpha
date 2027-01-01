#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "reader", vol: "第37巻", title: "相転移", subtitle: "隣とそろうだけで、なぜ全体がいっせいに変わるのか", part: "第5部　熱と統計", total: 5)
#include "front.typ"
#fitted(fit, "main", "intro")[#include "intro.typ"]
#fitted(fit, "main", "1")[#include "ch1.typ"]
#fitted(fit, "main", "2")[#include "ch2.typ"]
#fitted(fit, "main", "3")[#include "ch3.typ"]
#fitted(fit, "main", "4")[#include "ch4.typ"]
#fitted(fit, "main", "5")[#include "ch5.typ"]
#fitted(fit, "main", "outro")[#include "outro.typ"]
#include "words.typ"
