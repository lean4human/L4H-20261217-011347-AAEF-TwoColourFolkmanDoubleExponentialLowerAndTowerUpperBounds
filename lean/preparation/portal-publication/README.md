# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Double-exponential lower and tower upper bounds for the two-colour Folkman number

## Original statement

    For a positive integer $k$, let $F(k)$ be the least positive integer $N$ such that every colouring $\chi\colon [N]\to\{0,1\}$ admits a set $A\subseteq[N]$ with $|A|=k$ for which every sum $\sum_{a\in B}a$ over a nonempty subset $B\subseteq A$ lies in $[N]$ and has the same colour.
    
    Define the integer sequence $T$ by $T(0)=1$ and $T(i+1)=2^{3^{T(i)}}$ for every nonnegative integer $i$.
    
    The first two thresholds are $F(1)=1$ and $F(2)=9$. For every integer $k\geq 2$, the threshold satisfies
    
    $$2^{\,2^{k-1}/k}\leq F(k)\leq 2^{T(2(k-1))}$$

## Source or original work

    Goldbach Proofs, quantitative specification in issue 7766 and its fixed task record for Erdős Problem 531, 3 December 2026.

## Definitions and assumptions

    For each positive integer $N$, write $[N]=\{1,\ldots,N\}$. Each element of a subset contributes once to its sum. Distinct subsets may have equal sums.
