# Counting square polyominoes by adding one cell

## Original statement

Start with the origin cell. At each step adjoin any unoccupied edge neighbor, subtract the two coordinate minima and discard duplicates. After $k$ steps, prove that the size of the resulting set is $t(n)$. Replace each member by its set of normalized quarter turns, then separately by the union of that set with the turns of its mirror. Prove that the respective numbers of different sets are $c(n)$ and $f(n)$, with equal codes exactly for equivalent shapes.

## Source or original work

TOPP asks for three counts. The recurrence gives an algorithmic answer for every positive order. It makes no efficiency or closed form claim.

## Definitions and assumptions

Use $n=k+1$ distinct unit square cells of the integer lattice, connected across full edges. Holes are allowed. Count up to translation, up to translation and rotation, or up to all lattice isometries, respectively. Write $t(n),c(n),f(n)$ for these fixed, one-sided and free counts.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting Polyominoes

https://raw.githubusercontent.com/edemaine/topp/a60f0f12450cbb508a86c6608fe88c4dc8774553/Problems/P.000037

File SHA-256: 2adc145af6f3aa6d52bb409ae407edd5dd87185fa923755bccac5a376225549a

Problem 37, Statement, enumeration under three equivalences

How many polyominoes on $n$ squares are there?
A \emph{polyomino} is a connected interior-disjoint union of axis-aligned unit
squares joined edge-to-edge, in other words, an edge-connected union of
cells in the planar square lattice.
The \emph{order} of a polyomino is the number of unit squares forming it.
The problem asks for the number of polyominoes of order $n$.
The key constraint here is that polyominoes must be edge-connected.
There are three variations on the problem, depending on whether two polyominoes
are considered equivalent by factoring out just translations
(fixed polyominoes), rotations and translations (chiral polyominoes),
or reflections, rotations, and translations (free polyominoes).
