#import "/en/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "Volume 2", title: "Taylor Expansion and Approximation", subtitle: "Taylor Expansion, the Exponential Function, and Euler’s Formula", part: "Part 1: Motion and Change", total: 8)
#fitted(fit, "main", "front")[#include "front.typ"]
#fitted(fit, "main", "1")[#include "sec01.typ"]
#fitted(fit, "main", "2")[#include "sec02.typ"]
#fitted(fit, "main", "3")[#include "sec03.typ"]
#fitted(fit, "main", "4")[#include "sec04.typ"]
#fitted(fit, "main", "5")[#include "sec05.typ"]
#fitted(fit, "main", "6")[#include "sec06.typ"]
#fitted(fit, "main", "7")[#include "sec07.typ"]
#fitted(fit, "main", "8")[#include "sec08.typ"]
#fitted(fit, "main", "back")[#include "back.typ"]
