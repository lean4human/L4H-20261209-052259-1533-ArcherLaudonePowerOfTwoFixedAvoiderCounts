# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone Conjecture 5.9 on fixed-avoider counts for power-of-two iterates

## Original statement

    For a permutation $\pi\in S_n$, put each cycle in a form starting with its largest element, list the cycles in increasing order of their largest elements, and erase the parentheses. The resulting one-line permutation is $\theta(\pi)$, where $\theta$ is the fundamental bijection. Write $f_n^k(\sigma)$ for the number of permutations $\pi\in S_n$ whose one-line notation avoids $\sigma$ and which satisfy $\theta^k(\pi)=\pi$, where $\theta^k$ denotes $k$ successive applications of $\theta$.
    
    The conjecture asserts that for every $i,j\ge 2$, every $n\ge 1$, and every $\sigma\in S_3$,
    $$f_n^{2^i}(\sigma)=f_n^{2^j}(\sigma).$$

## Source or original work

    Kassie Archer and Robert P. Laudone, Pattern avoidance and the fundamental bijection, arXiv:2407.06338v1 (8 July 2024), Conjecture 5.9, p. 19.

## Definitions and assumptions

    The integers $i,j$ are at least $2$ and $n$ is at least $1$. Here $S_n$ is the set of permutations of $\{1,\ldots,n\}$. The pattern $\sigma$ ranges over all six elements of $S_3$. Avoidance means that the one-line notation of $\pi$ contains no subsequence of three entries with the same relative order as $\sigma$.
