# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barczy–Páles’s Jensen convexity converse for doubly stochastic matrices of rank at least two

## Original statement

    Let $n$ be a positive integer, $I\subseteq\mathbb{R}$ a nonempty open interval, and $f:I\to\mathbb{R}$ an arbitrary function. Let $P=(p_{ij})$ be a real $n\times n$ matrix with nonnegative entries and with every row and column summing to $1$. Assume that $\operatorname{rank}_{\mathbb{R}}(P)\ge 2$.
    
    Suppose that for every $(x_1,\ldots,x_n)\in I^n$,
    $$
    f\!\left(\frac{1}{n}\sum_{j=1}^{n}x_j\right)\le \frac{1}{n}\sum_{i=1}^{n} f\!\left(\sum_{j=1}^{n} p_{ij}x_j\right).
    $$
    
    Must $f$ be Jensen convex on $I$, meaning that the following inequality holds for every $u,v\in I$?
    $$
    f\!\left(\frac{u+v}{2}\right)\le\frac{f(u)+f(v)}{2}.
    $$

## Source or original work

    Mátyás Barczy and Zsolt Páles, Jensen convex functions and doubly stochastic matrices, arXiv:2510.03715v1, 4 October 2025. Remark 2.2(i), final two sentences, p. 5. Theorem 2.1(i) and equation (2.1), p. 3. Definition 1.1 and the positive-integer convention, p. 2.

## Definitions and assumptions

    The interval $I$ can be unbounded, including $I=\mathbb{R}$. The arithmetic mean and each matrix row average belong to $I$ by convexity of the interval.
