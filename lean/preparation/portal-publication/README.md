# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do almost all relaxed square partitions admit a tiling?

## Original statement

    For each positive integer $n$, let $p(n,n)$ count the multisets of rectangle types that can tile the $n\times n$ square. Let $R_n$ count all multisets of total area $n^2$ of types $(a,b)$ with $1\le a\le b\le n$. Equivalently,
    $$R_n=[x^{n^2}]\prod_{1\le a\le b\le n}(1-x^{ab})^{-1},$$
    where $[x^{n^2}]$ extracts the coefficient of $x^{n^2}$. Is it true that
    $$\lim_{n\to\infty}\frac{p(n,n)}{R_n}=1?$$

## Source or original work

    Krystian Gajdzica, Robin Visser, Maciej Zakarczemny, and Błażej Żmija, Asymptotics for the Rectangle and Box Partition Functions, version one, November 27, 2026. Section Six, second item, the sentences on squares, page sixteen. Section Five, subsection Two, page fourteen defines the relaxed count of individually fitting pieces.

## Definitions and assumptions

    Each rectangle has positive integer side lengths. The type $(a,b)$ identifies a rectangle with its quarter-turn. A tiling uses axis-parallel rectangles with disjoint interiors whose union is the host square. Each multiset is counted once, regardless of how many placements realize it. Both counts include the multiset of $n^2$ unit squares.
