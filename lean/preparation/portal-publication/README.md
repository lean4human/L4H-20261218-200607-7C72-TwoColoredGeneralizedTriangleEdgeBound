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

## Source attribution

Authors: Jian Wang, Wenbin Wang, Weihua Yang

Location: arXiv version 2, Section 5, Conjecture 5.2, page 17. Journal version, Section 5, Conjecture 23, page 22.

Trureturing's fixed-support theorem supplies an attaining two-layer family. Its documented application uses two copies of the full star on five vertices and disproves the entire conjecture.

Previous manuscript commit: `2c6b466c64746e923b03d261e6b2d1609ce32982`

## 中文题名

Wang–Wang–Yang 关于避开双色广义三角形的超图各层总边数的猜想

## 中文题面

设 $n$ 为正整数，$p\ge 2$ 为整数。对每个 $i=1,\ldots,p$，取 $H_i\subseteq\binom{[n]}{3}$，其中 $[n]=\{1,\ldots,n\}$。在带色和 $H_1+\cdots+H_p$ 中，$H_i$ 中的每条边贡献一个颜色为 $i$ 的副本。

广义三角形 $F_5$ 有五个互异顶点 $a,b,c,d,e$，三条边是 $abc,abd,cde$。若所选的三个边副本恰好使用两种不同的颜色，就称这一份 $F_5$ 为双色副本。若带色和中没有双色 $F_5$ 副本，猜想断言
$$
\sum_{i=1}^{p}|H_i|\le \max\left\{\binom{n}{3},\,p\left\lfloor\frac{n}{3}\right\rfloor\left\lfloor\frac{n+1}{3}\right\rfloor\left\lfloor\frac{n+2}{3}\right\rfloor\right\}.
$$
左边按层计数。同一个三元组属于几层，就计几次。

## 中文假设

这 $p$ 个层是同一组 $n$ 个顶点上的三元组集合。同一个三元组可属于多个层。禁形是在五个互异顶点上选出的三个指定三元组的边副本，其中恰好用了两种颜色。

## 中文来源说明

Jian Wang、Wenbin Wang、Weihua Yang，《匹配数有界的广义三角形超图图兰问题》。2025 年 arXiv 预印本第 5 节猜想 5.2。The Electronic Journal of Combinatorics 第 33 卷第 4 期，2026 年，文章 P4.18，第 5 节猜想 23。
