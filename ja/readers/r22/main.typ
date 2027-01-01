#import "/template/companion.typ": *
#let fit = json("fit.json")
#show regex("(読み物|本編|巻)\x20第"): it => it.text.replace(" ", "")
#show: book.with(kind: "reader", vol: "第22巻", title: "物質中の電磁場", subtitle: "物質の中では、電場と磁場の何が変わり、何が変わらないのか", part: "第3部　電場と磁場", total: 5)
#include "front.typ"
#fitted(fit, "main", "intro")[#include "intro.typ"]
#fitted(fit, "main", "1")[#include "ch1.typ"]
#fitted(fit, "main", "2")[#include "ch2.typ"]
#fitted(fit, "main", "3")[#include "ch3.typ"]
#fitted(fit, "main", "4")[#include "ch4.typ"]
#fitted(fit, "main", "5")[#include "ch5.typ"]
#fitted(fit, "main", "outro")[#include "outro.typ"]
#include "words.typ"
