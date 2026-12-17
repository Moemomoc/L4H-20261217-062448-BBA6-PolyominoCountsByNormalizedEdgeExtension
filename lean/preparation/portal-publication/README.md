# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting square polyominoes by adding one cell

## Original statement

    Start with the origin cell. At each step adjoin any unoccupied edge neighbor, subtract the two coordinate minima and discard duplicates. After $k$ steps, prove that the size of the resulting set is $t(n)$. Replace each member by its set of normalized quarter turns, then separately by the union of that set with the turns of its mirror. Prove that the respective numbers of different sets are $c(n)$ and $f(n)$, with equal codes exactly for equivalent shapes.

## Source or original work

    TOPP asks for three counts. The recurrence gives an algorithmic answer for every positive order. It makes no efficiency or closed form claim.

## Definitions and assumptions

    Use $n=k+1$ distinct unit square cells of the integer lattice, connected across full edges. Holes are allowed. Count up to translation, up to translation and rotation, or up to all lattice isometries, respectively. Write $t(n),c(n),f(n)$ for these fixed, one-sided and free counts.
