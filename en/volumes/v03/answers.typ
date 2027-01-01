#import "/en/template/physics.typ": *
#let fit = json("fit.json")
#show: book.with(vol: "Volume 3", title: "Solving the Equation of Motion", subtitle: "Differential Equations and Oscillations with One Degree of Freedom", part: "Part 1: Motion and Change", total: 11, kind: "ans")
#include "ans-cover.typ"
#fitted(fit, "ans", "front")[#include "ans-front.typ"]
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
#fitted(fit, "ans", "back")[#include "ans-back.typ"]
