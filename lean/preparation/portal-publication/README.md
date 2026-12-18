# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wang–Wang–Yang conjecture on the total edge count of layers avoiding the two-colored generalized triangle

## Original statement

    Let $n$ be a positive integer and $p\ge 2$ an integer. For each $i=1,\ldots,p$, let $H_i\subseteq\binom{[n]}{3}$, where $[n]=\{1,\ldots,n\}$. In the colored sum $H_1+\cdots+H_p$, each edge in $H_i$ contributes a copy of color $i$.
    
    The generalized triangle $F_5$ has five distinct vertices $a,b,c,d,e$ and edges $abc,abd,cde$. A copy of $F_5$ is two-colored if its three selected edge copies use exactly two distinct colors. If the colored sum has no such copy, the conjecture asserts that
    $$
    \sum_{i=1}^{p}|H_i|\le \max\left\{\binom{n}{3},\,p\left\lfloor\frac{n}{3}\right\rfloor\left\lfloor\frac{n+1}{3}\right\rfloor\left\lfloor\frac{n+2}{3}\right\rfloor\right\}.
    $$
    The left side counts each triple once for each layer containing it.

## Source or original work

    Jian Wang, Wenbin Wang, and Weihua Yang, Hypergraph Turán problem of the generalized triangle with bounded matching number. arXiv preprint, 2025, Section 5, Conjecture 5.2. The Electronic Journal of Combinatorics 33(4), 2026, article P4.18, Section 5, Conjecture 23.

## Definitions and assumptions

    The $p$ layers are sets of triples on a common set of $n$ vertices. A triple may occur in more than one layer. A forbidden copy consists of the three indicated triples on five distinct vertices with exactly two colors among the three selected edge copies.
