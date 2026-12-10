# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and Lato’s question on multiple perfect state transfer between vertices unrelated by switching automorphisms

## Original statement

    Does there exist a finite simple unweighted oriented graph and a vertex subset $C$ with $|C|\geq 3$ such that for every ordered pair of distinct vertices $a,b\in C$, there is perfect state transfer from $a$ to $b$ at some real time and no switching automorphism sends $a$ to $b$?

## Source or original work

    Godsil and Lato’s final question in §8 (p. 16) of arXiv:2002.04666v2. Chris Godsil and Sabrina Lato, Perfect State Transfer on Oriented Graphs, arXiv:2002.04666v2 (2020). Journal publication in Linear Algebra and its Applications 604 (2020), 278–292, DOI 10.1016/j.laa.2020.06.025.

## Definitions and assumptions

    Each pair of distinct vertices admits at most one arc. The real skew-symmetric adjacency matrix $A$ has zero diagonal. For distinct vertices $x,y$, its entry $A_{xy}$ is $1$ for an arc from $x$ to $y$, $-1$ for the opposite arc, and $0$ without an edge. Set $U(t)=\exp(tA)$ for $t\in\mathbb R$ and write $e_a$ for the coordinate vector at $a$. Perfect state transfer from $a$ to $b$ at time $t$ means $U(t)e_a=\pm e_b$, equivalently $|U(t)_{ba}|=1$. The time may depend on the pair.
    
    A switching automorphism is a signed permutation matrix $M$ with $M^{\mathsf T}AM=A$. It sends $a$ to $b$ when $Me_a=\pm e_b$.
