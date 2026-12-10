# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Etienne's OEIS A183409 conjecture on sorted width-two binary arrays

## Original statement

    Let $a(n)$ be the number of admissible $n\times 2$ binary arrays defined in the assumptions. Etienne conjectured that, for every positive integer $n$,
    $$
    a(n)=\frac{2n^3+11n^2+31n+27+(n^2+n+5)(-1)^n}{32}.
    $$
    Prove this identity. Equivalently, prove the integral identity obtained by multiplying both sides by $32$.

## Source or original work

    R. H. Hardin, OEIS A183409, created 4 January 2011. Luce Etienne, conjecture in FORMULA (18 November 2014). https://oeis.org/A183409

## Definitions and assumptions

    Let $n\geq 1$ be an integer and let $M=(m_{r,c})$ be an $n\times 2$ array with entries in $\{0,1\}$. An array is admissible when:
    
    - Its row words are weakly increasing in lexicographic order $00<01<10<11$.
    - Its first column word is lexicographically less than or equal to its second, reading from top to bottom with $0<1$.
    - For all integers $1\leq i\leq n$ and $1\leq j\leq 2$, the top-left rectangle satisfies
    $$
    2\sum_{r=1}^{i}\sum_{c=1}^{j}m_{r,c}\leq ij.
    $$
    Repeated rows and equal columns are allowed. Entries occupy labeled positions.
