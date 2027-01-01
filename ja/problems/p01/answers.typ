#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "prob-ans", vol: "第1巻", title: "変化を数える", subtitle: "微分・積分と1次元の運動", part: "第1部　運動と変化")
#include "ans-front.typ"
#fitted(fit, "ans", "kihon")[
#level-start("kihon")
#include "kihon01-ans.typ"
#include "kihon02-ans.typ"
#include "kihon03-ans.typ"
#include "kihon04-ans.typ"
#include "kihon05-ans.typ"
#include "kihon06-ans.typ"
#include "kihon07-ans.typ"
#include "kihon08-ans.typ"
#include "kihon09-ans.typ"
#include "kihon10-ans.typ"
]
#fitted(fit, "ans", "hyojun")[
#level-start("hyojun")
#include "hyojun01-ans.typ"
#include "hyojun02-ans.typ"
#include "hyojun03-ans.typ"
#include "hyojun04-ans.typ"
#include "hyojun05-ans.typ"
#include "hyojun06-ans.typ"
#include "hyojun07-ans.typ"
#include "hyojun08-ans.typ"
#include "hyojun09-ans.typ"
#include "hyojun10-ans.typ"
]
#fitted(fit, "ans", "hatten")[
#level-start("hatten")
#include "hatten01-ans.typ"
#include "hatten02-ans.typ"
#include "hatten03-ans.typ"
#include "hatten04-ans.typ"
#include "hatten05-ans.typ"
]
#fitted(fit, "ans", "sogo")[
#level-start("sogo")
#include "sogo01-ans.typ"
#include "sogo02-ans.typ"
]
