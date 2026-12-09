# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen–Dey Question 5 on the naive orthostochastic equations at order five

## Original statement

    Let $A=(a_{ij})$ be a real $5\times5$ doubly stochastic matrix. Suppose that for every pair $1\le i<j\le 5$ there exist signs $\varepsilon_k\in\{-1,1\}$ for $1\le k\le5$ such that
    $$
    \sum_{k=1}^{5}\varepsilon_k\sqrt{a_{ki}a_{kj}}=0,
    $$
    and there exist signs $\eta_k\in\{-1,1\}$ for $1\le k\le5$ such that
    $$
    \sum_{k=1}^{5}\eta_k\sqrt{a_{ik}a_{jk}}=0.
    $$
    These are the naive column and row equations $C_{i,j}=0$ and $R_{i,j}=0$ in their signed radical form. The signs can be chosen independently for each equation and each pair.
    
    Must every such $A$ be orthostochastic? That is, must there be a single real orthogonal matrix $U=(u_{ij})$ such that $a_{ij}=u_{ij}^{\,2}$ for all $i,j$?

## Source or original work

    Justin Chen and Papri Dey, The 4 × 4 orthostochastic variety, arXiv:2001.10691v1 (29 January 2020). §3, Question 5, p. 4 (cf. [7], Remark 3.4), restricted to n = 5 as stated in the last paragraph of §5, p. 7.

## Definitions and assumptions

    Doubly stochastic means that every entry is nonnegative and every row and column sums to one. The two signed sums must vanish for every pair of distinct indices, each with its own choice of signs.
