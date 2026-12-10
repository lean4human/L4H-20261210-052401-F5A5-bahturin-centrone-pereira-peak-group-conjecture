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

## Source attribution

Authors: Yuri Bahturin, Lucio Centrone, Kauê Pereira

Location: §4.5, Conjecture 31, pp. 12–13. The definition of a peak group is in §4, p. 7. Definition 28 and the proof of Corollary 29 on p. 11 define the Frobenius complement and Fitting subgroup, respectively.

Registration kind: `written-result`

Yuri Bahturin, Lucio Centrone and Kauê Pereira posed Conjecture 31. Their Proposition 30, together with the complement and Fitting facts on pages 11–12, implies a counterexample to the literal statement. TrureTuring formalized a separate disproof using a central direct factor.

Previous manuscript commit: `f418b0677991bf1a7587f8ee869e5c3a29bec43b`

## 中文题面

对有限群 $G$，记 $d(G)$ 为其不可约复特征标的次数集合。若存在 $d\in d(G)$，使每个 $e\in d(G)$ 都满足 $e\mid d$，则称 $G$ 为**峰群**。

猜想断言，每个有限峰群 $G$ 都恰好满足以下两项中的一项。

1. $G$ 可解。
2. $G$ 是 Frobenius 群，并且存在一个 Frobenius 补群 $H$，使得 $H/\operatorname{Fit}(H)$ 有正规子群 $H_0$，满足 $H_0\cong\operatorname{SL}(2,5)\times T$，其中 $T$ 是有限群。$T$ 的每个 Sylow 子群都是循环群，且 $2$、$3$、$5$ 均不整除 $|T|$。

这里，若子群 $H$ 满足 $\{1\}\subsetneq H\subsetneq G$，且对每个 $g\in G\setminus H$，都有 $H\cap gHg^{-1}=\{1\}$，则称其为 Frobenius 补群。$\operatorname{Fit}(H)$ 是 $H$ 的 Fitting 子群，即最大的正规幂零子群。$\operatorname{SL}(2,5)$ 是 $\mathbb{F}_5$ 上行列式为 $1$ 的 $2\times 2$ 矩阵所成的群。

## Mathematical value

Proposition 18 characterizes finite group algebras over an algebraically closed field of characteristic zero that admit regular quantum commutative decompositions. The conjecture asks for the stated Frobenius structure in the nonsolvable case.

## 中文价值说明

命题 18 证明，在代数闭的零特征域上，有限群的群代数具有正则量子交换分解当且仅当该群是峰群。该猜想问不可解的峰群是否必须具有题面所述的 Frobenius 群结构。
