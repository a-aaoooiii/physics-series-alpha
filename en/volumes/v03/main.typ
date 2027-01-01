#import "/en/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "Volume 3", title: "Solving the Equation of Motion", subtitle: "Differential Equations and Oscillations with One Degree of Freedom", part: "Part 1: Motion and Change", total: 11)
#fitted(fit, "main", "front")[#include "front.typ"]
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
#fitted(fit, "main", "back")[#include "back.typ"]
