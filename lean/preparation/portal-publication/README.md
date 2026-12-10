# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two centered abelian period lengths (Avgustinovich–Karhumäki–Puzynina, Problem 6.2)

## Original statement

    Fix an arbitrary positive integer $k$. Let $w=(w_i)_{i\in\mathbb{Z}}$ be a bi-infinite word on a finite nonempty alphabet. For $\ell>0$, the cut between $w_i$ and $w_{i+1}$ has a centered abelian $2k$-power of period length $\ell$ if the factor $w_{i-\ell k+1}\cdots w_{i+\ell k}$ is the concatenation of $2k$ consecutive blocks of length $\ell$, each with the same number of occurrences of every letter.
    
    Does there exist such a word $w$ and two positive integers $\ell_1,\ell_2$ such that every cut has a centered abelian $2k$-power of period length $\ell_1$ or $\ell_2$, and $w$ has no positive integer period $p$ satisfying $w_{n+p}=w_n$ for every $n\in\mathbb{Z}$?

## Source or original work

    Sergey Avgustinovich, Juhani Karhumäki, and Svetlana Puzynina, “On abelian versions of critical factorization theorem,” RAIRO – Theoretical Informatics and Applications 46(1) (2012), 3–15. DOI 10.1051/ita/2011121. §6, Open problem 6.2, printed p. 14 (PDF p. 12), centered powers.

## Definitions and assumptions

    The two candidate block lengths are fixed for the whole word. The choice between them can vary with the cut. The original definition uses nonempty powers, so the exponent and all realized block lengths are positive. If only one candidate can be used, the same positive length can be listed twice.
