# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dekking–Keane Conjecture 4 on the one-letter frequency of the Thue–Morse two-block fixed point (v1)

## Original statement

    Let $\kappa_{\mathrm{TM}}$ be the two-block substitution from arXiv:2202.13548v1 given by
    $$\kappa_{\mathrm{TM}}(00)=001,\qquad \kappa_{\mathrm{TM}}(01)=010,\qquad \kappa_{\mathrm{TM}}(10)=101,\qquad \kappa_{\mathrm{TM}}(11)=110.$$
    Let $x=x^{(00)}=x_0x_1\cdots$ be its infinite binary fixed point with initial pair $00$, so that $x_0=x_1=0$ and, for every integer $n\ge 0$,
    $$x_{3n}=x_{2n},\qquad x_{3n+1}=x_{2n+1},\qquad x_{3n+2}=1-x_{2n+1}.$$
    Does the frequency of the letter $1$ exist and equal $1/2$? Equivalently, does the following limit hold?
    $$\lim_{N\to\infty}\frac{\#\{n\in\mathbb N:0\le n<N,\ x_n=1\}}{N}=\frac12.$$

## Source or original work

    Dekking and Keane, arXiv:2202.13548v1, §4, “Thue-Morse meets Kolakoski”, PDF p. 5 (substitution table, initial pair and recurrence), p. 6 (Conjecture 4).

## Definitions and assumptions

    The alphabet is $\{0,1\}$, the positions start at zero, and the substitution acts on consecutive disjoint pairs starting at position zero. The limit ranges over all positive integer prefix lengths $N$, with real-valued counting ratios. The specified substitution table is that of arXiv:2202.13548v1.
