# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bahturin–Centrone–Pereira peak group conjecture (Conjecture 31)

## Original statement

    For a finite group $G$, let $d(G)$ be the set of degrees of its irreducible complex characters. Call $G$ a **peak group** if there is a $d\in d(G)$ such that every $e\in d(G)$ satisfies $e\mid d$.
    
    The conjecture asserts that for every finite peak group $G$, exactly one of the following holds.
    
    1. $G$ is solvable.
    2. $G$ is a Frobenius group with a Frobenius complement $H$ for which $H/\operatorname{Fit}(H)$ has a normal subgroup $H_0$ with $H_0\cong\operatorname{SL}(2,5)\times T$ for some finite group $T$. Every Sylow subgroup of $T$ is cyclic, and none of $2$, $3$, or $5$ divides $|T|$.
    
    Here a subgroup $H$ is a Frobenius complement if $\{1\}\subsetneq H\subsetneq G$ and every $g\in G\setminus H$ satisfies $H\cap gHg^{-1}=\{1\}$. The Fitting subgroup $\operatorname{Fit}(H)$ is the largest normal nilpotent subgroup of $H$, and $\operatorname{SL}(2,5)$ is the group over $\mathbb{F}_5$ of determinant-$1$ matrices of size $2\times 2$.

## Source or original work

    Yuri Bahturin, Lucio Centrone, and Kauê Pereira, Quantum Regularity of Finite Dimensional Semisimple Algebras, arXiv:2608.21936v1 (22 August 2026). §4.5, Conjecture 31, pp. 12–13. The definition of a peak group is in §4, p. 7. Definition 28 and the proof of Corollary 29 on p. 11 define the Frobenius complement and Fitting subgroup, respectively.

## Definitions and assumptions

    $G$ is finite, and $d(G)$ contains a greatest degree for the divisibility order. The Lean target realizes each degree as the dimension of a simple finite-dimensional complex representation.
