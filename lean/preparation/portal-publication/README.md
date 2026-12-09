# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Halliwell–Mawby’s sufficiency conjecture for polygon and three-time Leggett–Garg inequalities

## Original statement

    Let $n\ge 3$. For every $1\le i<j\le n$, let $p_{ij}(a,b)$ be a nonnegative, normalized probability table on $\{-1,1\}^2$. Assume the tables are compatible at each shared time. That is, there exist one-time marginals $m_i$ such that
    $$
    \sum_{b\in\{-1,1\}}p_{ij}(a,b)=m_i(a),
    \qquad
    \sum_{a\in\{-1,1\}}p_{ij}(a,b)=m_j(b)
    $$
    for every $i<j$ and every $a,b\in\{-1,1\}$. Define $C_{ij}=\sum_{a,b\in\{-1,1\}} ab\,p_{ij}(a,b)$.
    
    Assume that every $s\in\{-1,1\}^n$ satisfies the full-set $n$-gon inequality.
    $$
    n+2\sum_{1\le i<j\le n}s_i s_j C_{ij}\ \ge\
    \begin{cases}
    1 & \text{if } n \text{ is odd},\\
    0 & \text{if } n \text{ is even}.
    \end{cases}
    $$
    Assume also that every $1\le i<j<k\le n$ and every $a,b,c\in\{-1,1\}$ satisfy the three-time Leggett–Garg inequality.
    $$
    1+ab\,C_{ij}+ac\,C_{ik}+bc\,C_{jk}\ge 0.
    $$
    
    Must there exist a probability mass function $\mu$ on $\{-1,1\}^n$ such that, for every $i<j$ and every $a,b\in\{-1,1\}$,
    $$
    \sum_{\substack{x\in\{-1,1\}^n\\x_i=a,\ x_j=b}}\mu(x)=p_{ij}(a,b)?
    $$

## Source or original work

    J. J. Halliwell and C. Mawby, Fine’s theorem for Leggett-Garg tests with an arbitrary number of measurement times, Phys. Rev. A 100, 042103 (2019), DOI 10.1103/PhysRevA.100.042103, arXiv:1906.04865v2 (12 September 2019). §4.B, “Sufficient Conditions: A Conjecture,” p. 15, the paragraph introducing Eq. (4.10). The n-gon inequality is Eq. (4.3), §4.A, p. 13. Compatibility and the correlation definition are Eqs. (1.1)–(1.2), §1, p. 2.

## Definitions and assumptions

    The input specifies a real, nonnegative, normalized table for every pair $i<j$. The one-time marginals agree at shared times. The polygon inequality uses all $n$ times, and the three-time inequalities use every ordered triple $i<j<k$ and all choices of signs. For a nonnegative mass function matching the pair tables, summing the four marginal entries for any one pair gives total mass $1$.
