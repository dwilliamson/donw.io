+++
date = "2016-10-15T21:45:31+01:00"
draft = false
title = "A Convenient Expression for Packed Circle Radius"
topic = "Mathematics & geometry"
summary = "In the Tammes problem, distributing points evenly on a sphere is important; the radius of circles placed at those points is often less considered."
thumbnail = "/img/CirclePacking/snapshot2.png"
tags = [ "math" ]
hasMath = true
+++

When you develop a solver for the Tammes problem you're usually concerned with [distributing points evenly on the sphere](http://paulbourke.net/geometry/circlesphere/#spherepoints), ensuring they are equidistant from each other. The radius of the circles you place at those points is generally not considered:

<!--more-->

<center>

![d](/img/CirclePacking/snapshot2.png)

</center>

There are known solutions for a [given number of circles](https://arxiv.org/abs/1509.01768) but there is no known solution for any number of points. Relaxation can be used in the general case.

Once the unit sphere is packed with circles, finding the radius can start with two circles and the planes they lie within:

<center>

![d](/img/CirclePacking/planes.png)

</center>

If the circle center points $$p_0$$ and $$p_1$$ are on the unit sphere, they can also be considered the normals of the planes they lie within. The acute angle $$\theta$$ between these two planes is called the *dihedral angle* and is easily calculated as:

\[\theta = acos(p_0 \cdot p_1)\]

The obtuse angle, $$\alpha$$, is called the *anhedral angle* and is thus:

\[\alpha = \pi - \theta\]

The adjacent/opposite sides of the triangle formed by the two planes and the line joining $$p_0$$ and $$p_1$$ will be the same size and can be considered the desired circle radius:

<center>

![d](/img/CirclePacking/triangle.png)

</center>

Using the [Law of Cosines](http://mathworld.wolfram.com/LawofCosines.html) an expression for $$d$$ and then $$r$$, can quickly be attained:

\[d^2 = r^2 + r^2 - 2r^2cos(\alpha)\]

\[d^2 = 2r^2(1 - cos(\alpha))\]

\[r = \sqrt{\frac{d^2}{2(1 - cos(\alpha))}}\]

This works well enough to get the radius you want but the overuse of transcendentals feels like it can be squeezed some more. Following the [Law of Sines](http://mathworld.wolfram.com/LawofSines.html) makes things even worse but there's a clue in the $$cos(\alpha)$$ term which expands to:

\[cos(\pi - \theta)\]

This can be reduced using a common trigonometric identity:

\[cos(\pi - \theta) = cos(\pi)cos(\theta) + sin(\pi)sin(\theta)\]

Given that $$cos(\pi)=-1$$, $$sin(\pi)=0$$ and $$\theta=acos(p_0 \cdot p_1)$$, this immediately reduces to:

\[cos(\pi - \theta) = -(p_0 \cdot p_1)\]

Leaving the substitution:

\[r = \sqrt{\frac{d^2}{2(p_0 \cdot p_1 + 1)}}\]

Finally, $$d$$ is the distance between two points on the unit sphere so its square comes out of the same dot product:

\[d^2 = |p_0 - p_1|^2 = p_0 \cdot p_0 - 2(p_0 \cdot p_1) + p_1 \cdot p_1 = 2 - 2(p_0 \cdot p_1)\]

Substitute that and the 2s cancel, leaving the radius as a function of the dot product:

\[r = \sqrt{\frac{1 - p_0 \cdot p_1}{1 + p_0 \cdot p_1}}\]

That takes it from two transcendentals to one.

This is the half-angle identity for the tangent so it's just $$r = tan(\theta / 2)$$, which you can also read straight off the geometry: the point where the two planes meet sits on the bisector between the centres and the tangent length from there is $$tan(\theta / 2)$$.

It's nice to know but not the way to compute it. Getting there means an $$acos$$ to find $$\theta$$ and then a $$tan$$, both far more expensive than a square root.
