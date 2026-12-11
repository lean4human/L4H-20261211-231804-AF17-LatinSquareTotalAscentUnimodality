# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mirzavaziri and Yaqubi’s conjecture on unimodality of Latin square ascent counts

## Original statement

    For every integer $n\ge 3$, is the sequence
    $$\bigl(T_n(m)\bigr)_{n+1\le m\le (n-1)^2-2}$$
    unimodal when its terms are ordered by increasing integer $m$? A nonempty sequence is unimodal if it is weakly increasing up to some index and weakly decreasing thereafter. The interval for $n=3$ is empty, and the empty sequence is taken to be unimodal.

## Source or original work

    Madjid Mirzavaziri and Daniel Yaqubi, Latin Eulerian Numbers, first version of the 2026 preprint. The unimodality assertion appears in Conjecture Four dot Fifteen on page ten and is singled out in the second item of Remark Four dot Sixteen on page eleven.

## Definitions and assumptions

    An order-$n$ Latin square is an $n\times n$ array $L$ with entries from $\{1,\ldots,n\}$, with each symbol appearing exactly once in each row and each column. An ascent in column $c$ is a pair of consecutive rows $i$ and $i+1$ such that $L(i,c)<L(i+1,c)$, where $1\le i<n$. Let $\Sigma(L)$ be the total number of these ascents across all columns. For each integer $m$, let $T_n(m)$ count all order-$n$ Latin squares $L$ satisfying $\Sigma(L)=m$.
