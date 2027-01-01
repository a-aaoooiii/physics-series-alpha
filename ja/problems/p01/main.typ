#import "/template/companion.typ": *
#let fit = json("fit.json")
#show: book.with(kind: "prob", vol: "第1巻", title: "変化を数える", subtitle: "微分・積分と1次元の運動", part: "第1部　運動と変化")
#include "front.typ"
#fitted(fit, "main", "kihon")[
#level-start("kihon")
#include "kihon01.typ"
#include "kihon02.typ"
#include "kihon03.typ"
#include "kihon04.typ"
#include "kihon05.typ"
#include "kihon06.typ"
#include "kihon07.typ"
#include "kihon08.typ"
#include "kihon09.typ"
#include "kihon10.typ"
]
#fitted(fit, "main", "hyojun")[
#level-start("hyojun")
#include "hyojun01.typ"
#include "hyojun02.typ"
#include "hyojun03.typ"
#include "hyojun04.typ"
#include "hyojun05.typ"
#include "hyojun06.typ"
#include "hyojun07.typ"
#include "hyojun08.typ"
#include "hyojun09.typ"
#include "hyojun10.typ"
]
#fitted(fit, "main", "hatten")[
#level-start("hatten")
#include "hatten01.typ"
#include "hatten02.typ"
#include "hatten03.typ"
#include "hatten04.typ"
#include "hatten05.typ"
]
#fitted(fit, "main", "sogo")[
#level-start("sogo")
#include "sogo01.typ"
#include "sogo02.typ"
]
#fitted(fit, "main", "hint")[
#level-start("hint")
#include "hints.typ"
]
