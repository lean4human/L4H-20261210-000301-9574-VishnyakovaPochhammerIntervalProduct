# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vishnyakova’s Open Problem 1.9 on multiplication preserving Pochhammer-transformed roots in the closed interval [-1,0]

## Original statement

    Let $a>0$ be real. For each nonnegative integer $k$, write
    $$
    (a)_k=\prod_{j=0}^{k-1}(a+j),\qquad x^{\underline{k}}=\prod_{j=0}^{k-1}(x-j).
    $$
    Both empty products are $1$. Every real polynomial $P$ has a unique expansion
    $$
    P(x)=\sum_{k=0}^{n} b_k\frac{x^{\underline{k}}}{(a)_k}.
    $$
    Vishnyakova’s linear operator is defined by
    $$
    \mathcal L_a(P)(x)=\sum_{k=0}^{n} b_k x^k.
    $$
    
    Let $P_1,P_2\in\mathbb R[x]$ be arbitrary nonzero polynomials. Suppose that for each $i\in\{1,2\}$ and every $z\in\mathbb C$,
    $$
    (\mathcal L_a(P_i))(z)=0
    \ \Longrightarrow\ \operatorname{Im}z=0\ \text{and}\ -1\le\operatorname{Re}z\le 0.
    $$
    Must $\mathcal L_a(P_1P_2)$ be nonzero and satisfy
    $$
    \forall z\in\mathbb C,\quad
    (\mathcal L_a(P_1P_2))(z)=0
    \ \Longrightarrow\ \operatorname{Im}z=0\ \text{and}\ -1\le\operatorname{Re}z\le 0
    $$
    for every such $a,P_1,P_2$?

## Source or original work

    Anna Vishnyakova, Polynomially Deformed Normalized Pochhammer Sequences Having Generating Functions With Only Real Non-positive Zeros, arXiv:2608.03723v1 (4 August 2026), DOI 10.48550/arXiv.2608.03723. §1, Open Problem 1.9, p. 7. The normalized basis and transform are in Definition 1.4, (8), p. 5.

## Definitions and assumptions

    The parameter ranges over all positive real numbers. For $a>0$, all $(a)_k$ are positive, so the normalized falling factorials form a basis and $\mathcal L_a$ is invertible. The zero polynomial has every complex number as a zero and cannot satisfy the root condition as stated. Nonzero constant polynomials of degree zero and repeated roots are allowed. Both endpoints $-1$ and $0$ are permitted. There is no restriction on the original factors’ root locations, degrees, or leading coefficient signs. The product $P_1P_2$ is ordinary polynomial multiplication.
