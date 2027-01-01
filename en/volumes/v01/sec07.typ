#import "/en/template/physics.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── Figures ────────────────────────────────────────
// Figure 7.1
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let box2(x0, y0, w, h, name, col, colf) = {
    rect((x0, y0), (x0 + w, y0 + h), fill: colf, stroke: (paint: col, thickness: 0.9pt))
    content((x0 + w / 2, y0 + h / 2), lab(fill: col)[#name])
  }
  let y = 2.4
  line((0.0, y), (7.6, y), stroke: (paint: c.sub, thickness: 0.8pt))
  box2(2.2, y, 2.0, 1.2, [A (3 kg)], c.blue, c.blue-l)
  box2(4.2, y, 1.8, 0.9, [B (1 kg)], c.green, c.green-l)
  arr((0.15, y + 0.6), (2.15, y + 0.6), color: c.orange, w: 1.2pt)
  content((1.15, y + 0.72), anchor: "south", lab(fill: c.orange)[$F = 8$~N])
  content((6.1, y - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[smooth floor (right is positive)])
  let y2 = 0
  box2(2.2, y2, 2.0, 1.2, [A], c.blue, c.blue-l)
  arr((0.15, y2 + 0.6), (2.15, y2 + 0.6), color: c.orange, w: 1.2pt)
  content((1.15, y2 + 0.72), anchor: "south", lab(fill: c.orange)[$F$])
  arr((4.75, y2 + 0.6), (4.25, y2 + 0.6), color: c.red, w: 1.2pt)
  content((4.55, y2 + 0.72), anchor: "south", lab(fill: c.red)[$-N$])
  box2(8.6, y2, 1.8, 0.9, [B], c.green, c.green-l)
  arr((8.05, y2 + 0.45), (8.55, y2 + 0.45), color: c.red, w: 1.2pt)
  content((8.25, y2 + 0.57), anchor: "south", lab(fill: c.red)[$N$])
})

// Figure 7.2
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let desk(ox) = {
    rect((ox, 0), (ox + 3.4, 0.2), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
    rect((ox + 0.9, 0.2), (ox + 2.1, 0.75), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content((ox + 0.82, 0.5), anchor: "east", lab(size: 8pt, fill: c.blue)[book])
  }
  desk(0)
  arr((1.15, 0.2), (1.15, 1.45), color: c.green, w: 1.2pt)
  content((1.3, 1.3), anchor: "west", lab(size: 8pt, fill: c.green)[desk pushes book: $N$])
  arr((1.85, 0.475), (1.85, -0.775), color: c.orange, w: 1.2pt)
  content((2.0, -0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[Earth pulls book (gravity): $-m g$])
  content((1.7, -1.45), anchor: "north", lab(size: 8pt, fill: c.sub)[forces on the book (balanced)])
  let ox = 7.0
  desk(ox)
  arr((ox + 1.15, 0.2), (ox + 1.15, -1.05), color: c.green, w: 1.2pt)
  content((ox + 1.3, -0.9), anchor: "west", lab(size: 8pt, fill: c.green)[book pushes desk: $-N$ (acts on the desk)])
  content((ox + 1.7, 1.6), anchor: "south", lab(size: 8pt, fill: c.orange)[reaction to gravity: book pulls Earth, $+m g$])
  content((ox + 1.7, 1.25), anchor: "south", lab(size: 8pt, fill: c.orange)[(acts on the Earth, so not shown here)])
  content((ox + 1.7, -1.45), anchor: "north", lab(size: 8pt, fill: c.sub)[the reaction to each force])
})

#opener(no: 7, title: [The Laws of Motion], subtitle: [Force determines the acceleration])

#goals(
  [State the #strong[law of inertia] in the form “if the net force is 0, the velocity is constant,” and explain for which observers it holds],
  [Choose a positive direction, write the #strong[equation of motion] $m a = F$ in one dimension, and find accelerations and forces],
  [Use the #strong[law of action and reaction] to find the motion of objects that touch each other or are connected, with one equation of motion for each object],
)

#prereq[Section 4 (acceleration), Section 5 (a function whose derivative is 0 is a constant), and two topics from high school physics: forces and what they do, and the laws of motion (reviewed in the Background box below).]

#part[Context]

The results from Section 1 through Section 6 relate position, velocity, and acceleration. Given acceleration and initial conditions, integration determines position. The equation of motion determines acceleration from the net force.

The answer is the three laws of motion, which Newton put together. If we know the forces acting on an object, we know its acceleration. Suppose that we also know the forces as functions of time. Then, from the initial position and velocity (the initial conditions), we can calculate the future position and velocity with the integrals of Section 5. In this section we restate the laws precisely, and in the next section we use them to predict motions.

#recall(src: [high school physics])[
  - Force: a push or a pull on an object. Its unit is N (newton). The sum of all the forces acting on an object is called the net force.
  - Common forces: gravity is the force with which the Earth pulls an object. (The gravitational force on an object of mass $m$ has magnitude $m g$, where $g$ is about 9.8 m/s².) The normal force is the force with which a surface pushes an object in the direction perpendicular to the surface. The tension is the force with which a string pulls an object. Friction acts when two surfaces rub against each other.
  - Laws of motion: the law of inertia, the equation of motion $m a = F$, and the law of action and reaction. These laws admit a formulation in terms of derivatives and integrals.
]

#part[Writing forces in one dimension]

In this volume we consider objects that move only along one straight line (the $x$-axis). For the forces on an object, we also consider only those directed along this line. (We assume that the forces perpendicular to the line are balanced.) As we did for positions, we write each force as a number with a sign. A force in the positive direction is positive, and a force in the negative direction is negative. For example, take right as the positive direction, and suppose that a force of 6 N acts to the right and a force of 2 N acts to the left. The net force is
$ F = 6 + (-2) = 4 "N". $
If the net force is positive, the object is, overall, being pushed in the positive direction.

#part[The law of inertia and the equation of motion]

#step(1, [If the net force is 0, the velocity does not change])[
  A puck sliding on smooth ice keeps sliding at almost the same speed even after you stop pushing it. It slows down little by little because there is a small amount of friction with the ice, and there is air resistance. Now imagine the limit in which we make these forces smaller and smaller. In this limit, an object with no horizontal force acting on it keeps moving at the same velocity. (Gravity and the upward push of the ice are balanced.)
]

#theorem(title: [Law of inertia (Newton's first law)])[
  An object on which the net force is 0 either stays at rest or keeps moving along a straight line at constant velocity. This is called the #strong[law of inertia].
]

In the language of this volume, if the net force is 0, then $a = upright(d) v \/ upright(d) t = 0$. As we saw in Section 5, a function whose derivative is 0 everywhere is a constant, so the velocity $v$ is constant.

However, this law does not hold for every observer. Suppose that a box sits on the smooth floor of a bus (so smooth that we can ignore friction), and the bus brakes suddenly. The box starts to slide forward. Nothing is pushing the box forward, and yet a passenger on the bus sees the velocity of the box change. For a person standing on the ground, the box keeps moving at the same velocity the whole time, and it is the bus that slowed down. The laws of motion hold, to a good approximation, for an observer who is at rest relative to the ground or moving at constant velocity relative to the ground. (The rotation of the Earth has a very small effect on everyday motions, so we ignore it in this volume.) In this volume, we always look at a motion as an observer standing on the ground sees it.

#step(2, [For the same force, a heavier object is harder to accelerate])[
  When you push with the same force, an empty cart soon moves fast, but a loaded cart gains speed slowly. The quantity that tells us how hard it is to change the velocity of an object is its mass $m$ (in kg). Experiments show that the acceleration is proportional to the net force and inversely proportional to the mass.
]

#theorem(title: [Equation of motion (Newton's second law)])[
  Let $F$ be the net force acting on an object of mass $m$, and let $a$ be the acceleration of the object. Then
  $ m a = F quad "that is," quad m (dif^2 x) / (dif t^2) = F. $
  This is called the #strong[equation of motion]. The unit of force, N, is defined by $1 "N" = 1 "kg" dot "m/s"^2$, so that the coefficient in this equation is exactly 1.
]

#readeq[
  - #strong[Meaning]: The net force determines acceleration, the rate of change of velocity.
  - #strong[Sign]: Since $m > 0$, the acceleration always has the same sign (the same direction) as the net force. It does not depend on the direction of the velocity.
  - #strong[Units]: The left-hand side is in $"kg" dot "m/s"^2$ and the right-hand side is in N, and by definition these are the same. A force of 1 N gives an object of mass 1 kg an acceleration of $1 space "m/s"^2$. This force is about as large as the gravitational force on an object of mass 100 g ($0.1 times 9.8 approx 1$~N).
  - #strong[Check]: If $F = 0$, then $a = 0$, and we are back to the law of inertia.
]

Why, then, do we state the law of inertia separately? The law of inertia tells us for which observers we may use the equation of motion. We use the equation of motion for an observer who sees an object with a net force of 0 move at constant velocity. In this volume, that is an observer standing on the ground.

#misread[
  “If an object is moving in some direction, a force is acting on it in that direction.” The equation of motion determines the acceleration, not the velocity. A ball thrown straight up is moving upward, but the only force acting on it is gravity, which points downward (if we ignore air resistance). This is exactly why the ball slows down as it rises.
]

#example(title: [Motion under gravity])[
  Near the ground, the gravitational force on an object of mass $m$ has magnitude $m g$. Take vertically upward as the positive direction. Then the gravitational force is $-m g$, so if no other force acts, the equation of motion is
  $ m a = -m g quad "so" quad a = -g. $
  The mass $m$ on both sides cancels, so heavy objects and light objects fall with an acceleration of the same magnitude, $g approx 9.8 space "m/s"^2$ (when we can ignore air resistance). This follows because the gravitational force is proportional to the mass.
]

#part[The law of action and reaction]

#step(3, [Forces act in pairs between two objects])[
  When you push a wall with your hand, the wall pushes your hand back. When you push the shore from a boat, the boat moves away from the shore. A force is always an interaction between two objects, and forces always appear in pairs.
]

#theorem(title: [Law of action and reaction (Newton's third law)])[
  When object A exerts a force $F_(B A)$ on object B, object B also exerts a force $F_(A B)$ on A. The two forces have equal magnitudes and opposite directions. In one dimension,
  $ F_(A B) = - F_(B A). $
  This is called the #strong[law of action and reaction]. Here $F_(B A)$ stands for “the force that A exerts on B” (the force acting on B). One of the two forces is called the action, and the other is called the reaction. (You may call either of them the action.)
]

Note that the action and the reaction act on different objects. The force $F_(B A)$ goes into the equation of motion of B, and the force $F_(A B)$ goes into the equation of motion of A. In the equation of motion of a single object, an action and its reaction never cancel each other.

#readeq[
  - #strong[Meaning]: Forces between two objects always appear in pairs. If one object pushes (or pulls) the other, then the other also pushes (or pulls) the first, with a force of the same magnitude.
  - #strong[Sign]: The forces $F_(A B)$ and $F_(B A)$ always have opposite signs. Whichever direction we take as positive, their sum $F_(A B) + F_(B A)$ is 0.
  - #strong[Units]: Both are forces, so the unit is N.
  - #strong[Check]: Treat A and B as one combined object, and add the equations of motion of the two objects. The forces between them disappear, because $F_(A B) + F_(B A) = 0$. We check this in the next example.
]

#example(title: [Two boxes being pushed])[
  Box A of mass 3 kg and box B of mass 1 kg stand side by side, touching each other, on a smooth floor (without friction). When we push A to the right with a force of 8 N, A and B move together. Take right as the positive direction. We find the acceleration and the force with which A and B push each other (Figure 7.1).

  Let $N$ be the force with which A pushes B. By the law of action and reaction, B pushes A with the force $-N$. (The italic $N$ is a symbol for a force. The upright N is the unit of force, the newton.) The boxes move together, so they have the same acceleration $a$. The equation of motion of A is $3 a = 8 - N$, and the equation of motion of B is $1 dot a = N$. When we add the two equations, $N$ cancels and we get $4 a = 8$, that is, $a = 2 space "m/s"^2$. The equation of B then gives $N = 2$~N. We check with the equation of A: $3 times 2 = 6 = 8 - 2$, so this equation holds too.
]

#zu([7.1], fig71, [Top: boxes A and B touch each other, and we push from the side of A. Bottom: A and B are drawn apart, with only the forces acting on each box. The force $N$ with which A pushes B and the force $-N$ with which B pushes A are an action–reaction pair.])

When we added the two equations in this example, the force $N$ between the boxes canceled. The reason is that an action and its reaction do not contribute to the net force when we treat A and B as one combined object. The only external force on this combined object (mass 4 kg) is 8 N, and $4 a = 8$ is its equation of motion.

#misread[
  “For a book on a desk, the gravitational force on the book and the force with which the desk pushes the book are an action–reaction pair.” Both of these forces act on the book. Their magnitudes are equal only because the book is at rest (its acceleration is 0). The reaction to the gravitational force is the force with which the book pulls the Earth, and it acts on the Earth. The reaction to the force with which the desk pushes the book is the force with which the book pushes the desk, and it acts on the desk. (See Figure 7.2. If we take upward as positive, the reaction to the gravitational force $-m g$ is $+m g$, and the reaction to $N$ is $-N$.)
]

#zu([7.2], fig72, [Forces written with signs, taking upward as the positive direction. Left: the two forces acting on the book. The book is at rest, so by the equation of motion they are balanced. Right: the reaction to each force. The reaction to the force with which the desk pushes the book is the force with which the book pushes the desk. The reaction to the gravitational force is the force with which the book pulls the Earth. Both reactions act on objects other than the book.])

#stuck[
  #qa(
    [An action and its reaction always have equal magnitudes and opposite directions. So when a horse pulls a cart, the cart pulls the horse back with the same force. Does this mean that they can never start moving?],
    [No, they can start moving. The force with which the horse pulls the cart and the force with which the cart pulls the horse act on different objects. Whether the cart starts to move depends only on the forces acting on the cart (the pull of the horse and the friction with the ground). What about the horse? The horse pushes the ground backward with its hooves, and as the reaction, the ground pushes the horse forward. If this push from the ground is larger than the force with which the cart pulls the horse back, the horse accelerates forward. Only forces acting on the chosen object enter its equation of motion.],
  )
]

#summary[If the net force is 0, the velocity is constant (law of inertia). If not, the velocity changes according to $m a = F$ (equation of motion). An action and its reaction are equal in magnitude and opposite in direction, and act on different objects.]

#part[Problems]

#exercise([7.1])[
  A car of mass 1500 kg starts from rest on a straight road. It moves with constant acceleration and reaches 20 m/s after 10 s.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the acceleration and the net force acting on the car.],
    [(2) The tires push the road backward, and as the reaction, the road pushes the car forward. Assume that this forward force is constant at 3600 N. How large is the force that holds the car back (the sum of the air resistance and the rolling resistance of the tires, which we also assume to be constant)?],
    [(3) At the instant when the car reaches 20 m/s, the force with which the road pushes the car forward is reduced to 600 N. Assume that the force that holds the car back stays at 600 N. What happens to the velocity of the car after that? Give a reason for your answer.],
    [(4) When this car brakes suddenly, a package on its smooth floor starts to slide forward inside the car. No force pushes the package forward. To use the equation of motion, should we look at the motion as an observer inside the car or as an observer standing on the ground? Give a reason for your answer.],
  )
]

#exercise([7.2])[
  A person of mass 60 kg is standing on a bathroom scale in an elevator. Use $g = 9.8 space "m/s"^2$, and take vertically upward as the positive direction.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the force $N$ with which the scale pushes the person when the acceleration of the elevator is $1.2 space "m/s"^2$ upward.],
    [(2) Find $N$ when the acceleration is $1.2 space "m/s"^2$ downward. Does the answer depend on whether the elevator is going up or going down?],
    [(3) Suppose that the cable breaks and the elevator falls under gravity alone. What is $N$? What does the person feel?],
  )
]

#exercise([7.3])[
  On a smooth floor, box P of mass 2 kg and box Q of mass 4 kg are connected by a light string (a string whose mass we can ignore). When we pull P forward with a force of 12 N, P and Q move together with the string stretched tight. Take forward as the positive direction.
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1) Find the acceleration and the force $T$ with which the string pulls Q (the tension).],
    [(2) Use the equation of motion of P to find the force with which the string pulls P. Compare its magnitude with $T$ from (1).],
    [(3) When we can ignore the mass of a string, the forces with which the string pulls at its two ends have equal magnitudes. Explain why, using the equation of motion of the string itself.],
  )
]

#deepdive[
  In general, how do we decide for which observers the law of inertia holds? The ground is in fact turning with the rotation of the Earth, so strictly speaking, an observer standing on the ground is not one of them. But for everyday motions this effect is very small, and we can ignore it. Section 5 of Volume 7, “Galilean Transformations and Relativity,” studies which observers can use the laws of motion without any change. For other observers, “fictitious forces” appear. Section 6 of Volume 7, “Accelerating Frames of Reference,” studies these forces. Section 8 of Volume 7, “Motion on the Earth,” studies the effect of the rotation of the Earth.
]

#part[Topics and references]

#clear-check(
  ([Write forces as numbers with signs, and find the net force], [Writing forces in one dimension, Problem 7.1]),
  ([State the law of inertia as “if the net force is 0, the velocity is constant,” and explain for which observers it holds], [Step 1, the law of inertia, the box on the bus, Problems 7.1(3) and 7.1(4)]),
  ([Choose a positive direction, write the equation of motion, and find accelerations and forces], [Step 2, the equation of motion, the example “Motion under gravity,” Problems 7.1 and 7.2]),
  ([Use the law of action and reaction to write one equation of motion for each object, and solve them], [Step 3, the example “Two boxes being pushed,” Figures 7.1 and 7.2, Problem 7.3]),
)

#nextsec([Section 8: Integrating the Equation of Motion])[
  Once the equation of motion gives us the acceleration, the integrals of Section 5 give us the velocity and the position. In the next section we take a constant force and a force that changes with time, integrate the equation of motion, and predict the motion.
]
