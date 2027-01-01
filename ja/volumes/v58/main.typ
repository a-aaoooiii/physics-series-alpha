#set document(date: none)
#import "/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "第58巻", title: "宇宙物理・天体物理", subtitle: "星の一生と宇宙の歴史を、シリーズの道具で読み解く", part: "第7部　発展編", total: 12)
#set page(margin: (x: 18.2mm, top: 20mm, bottom: 20mm))
#show regex("[一二三四五六七八九十]つ|ずつ|この巻|この節|何個|何倍|次元|成分|方向|ステップ[0-9]+([・〜][0-9]+)*|[0-9]+分の[0-9]+|ラジアン"): it => box(it)
#show math.equation.where(block:false): it => box(inset:(x:1.1pt),it)
#show regex("[ぁ-ん]{2,5}。$|中性子星|白色矮星|ブラックホール|主系列|エネルギー|原子核|光子|陽子|中性子|電子|ヘリウム[34]?|核融合|暗黒物質|スケール因子|密度|質量|圧力|温度|光度|赤方偏移|年周視差|等級|太陽|[0-9]+[万億]年|[0-9]+秒角"): it => box(it)
#include "front.typ"


#fitted(fit, "main", "1")[#include "sec01.typ"]
#fitted(fit, "main", "2")[#include "sec02.typ"]
#fitted(fit, "main", "3")[#include "sec03.typ"]
#fitted(fit, "main", "4")[#include "sec04.typ"]
#fitted(fit, "main", "5")[#include "sec05.typ"]
#fitted(fit, "main", "6")[#include "sec06.typ"]
#fitted(fit, "main", "7")[#include "sec07.typ"]
#fitted(fit, "main", "8")[#include "sec08.typ"]
#fitted(fit, "main", "9")[#include "sec09.typ"]
#fitted(fit, "main", "10")[#include "sec10.typ"]
#fitted(fit, "main", "11")[#include "sec11.typ"]
#fitted(fit, "main", "12")[#include "sec12.typ"]
#include "back.typ"

#include "review.typ"
#include "examples-ans.typ"

#include "ans-front.typ"
#fitted(fit, "ans", "1")[#include "sec01-ans.typ"]
#fitted(fit, "ans", "2")[#include "sec02-ans.typ"]
#fitted(fit, "ans", "3")[#include "sec03-ans.typ"]
#fitted(fit, "ans", "4")[#include "sec04-ans.typ"]
#fitted(fit, "ans", "5")[#include "sec05-ans.typ"]
#fitted(fit, "ans", "6")[#include "sec06-ans.typ"]
#fitted(fit, "ans", "7")[#include "sec07-ans.typ"]
#fitted(fit, "ans", "8")[#include "sec08-ans.typ"]
#fitted(fit, "ans", "9")[#include "sec09-ans.typ"]
#fitted(fit, "ans", "10")[#include "sec10-ans.typ"]
#fitted(fit, "ans", "11")[#include "sec11-ans.typ"]
#fitted(fit, "ans", "12")[#include "sec12-ans.typ"]
#include "ans-back.typ"

#include "review-ans.typ"
