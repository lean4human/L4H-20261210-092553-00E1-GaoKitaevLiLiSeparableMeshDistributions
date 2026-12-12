# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gao–Kitaev–Li–Li’s fourteen mesh distributions on separable permutations

## Original statement

    Determine the occurrence distributions of the fourteen classes of length-two mesh patterns left open in §5. As in the paper, use the increasing pattern $(12,R)$ in the first pair of each frame as its representative. The cells of its shading mask $R$ are listed below, with $ab$ denoting the cell $(a,b)$.
    
    $$
    \begin{array}{c|lc|l}
    \mathrm{S3} & 00,02,11,20,22 & \mathrm{S4} & 01,10,12,21\\
    \mathrm{S6} & 00,02,20,22 & \mathrm{S7} & 11\\
    \mathrm{S8} & \varnothing & \mathrm{S15} & 10,12\\
    \mathrm{S81} & 00,11,12,20 & \mathrm{S85} & 00,11,20\\
    \mathrm{S89} & 00,12,20 & \mathrm{S93} & 00,20\\
    \mathrm{S97} & 01,10,11,21 & \mathrm{S101} & 01,10,21\\
    \mathrm{S105} & 10,11 & \mathrm{S109} & 10
    \end{array}
    $$
    
    For each listed $R$, let $A_R(n,k)$ be the number of separable permutations of length $n$ with exactly $k$ occurrences of $(12,R)$. Thus the distribution is the ordinary bivariate series $\sum_{n\ge 1}\sum_{k\ge 0}A_R(n,k)x^nt^k$.
    
    The Lean target asks for an exact coefficient enumeration by the following finite recurrence. A state records zero, one or two marked points, their order when there are two, and the set of cells occupied by unmarked points. There is one zero-mark state, whose only occupied cell is $(0,0)$. A vector records a nonnegative integer count per state. For $n>0$ let $V_n$ consist of the vectors with totals $\binom{n}{d}$ over states with $d$ marks, for $d=0,1,2$. Let $V_0=\varnothing$.
    
    For a direct sum ($s=+$) with $a$ marks on the left and $b$ on the right, leave the left occupied cells in place and shift the right cells by $(a,a)$. For a skew sum ($s=-$), shift the left cells by $(0,b)$ and the right cells by $(a,0)$. Take the union of the shifted occupied cells. Keep the order of both marks if they lie in the same block, and use the sum sign to determine their order if they lie in different blocks. Omit state pairs with more than two marks in total. The vector $T_s(u,v)$ sums the products $u(q)v(q')$ of counts over the state pairs producing each output state.
    
    Let $D(n,z)$ be one when $n=1$ and $z$ is the singleton vector, and zero otherwise. The singleton vector counts one unmarked choice and one single marked choice with no occupied cells. Let $L_R(z)$ sum the counts in $z$ over states with two increasing marks and no occupied cell in $R$. Use brackets for indicators, and write $-s$ for the opposite sign.
    
    $$
    \begin{aligned}
    H(n,z)&=D(n,z)+H_+(n,z)+H_-(n,z),\\
    H_s(n,z)&=\sum_{0<i<n}\ \sum_{u\in V_i}\ \sum_{v\in V_{n-i}}
    [T_s(u,v)=z]\,(D(i,u)+H_{-s}(i,u))\,H(n-i,v),\\
    B_R(n,k)&=\sum_{z\in V_n}[L_R(z)=k]\,H(n,z).
    \end{aligned}
    $$
    
    Show that there exist signed histograms $H_+,H_-$ satisfying the recurrence and giving $B_R(n,k)=A_R(n,k)$ for every listed $R$ and every $n,k\ge 0$. In particular, the recurrence gives every coefficient in arbitrary size, including zero at $n=0$.

## Source or original work

    Alice L. L. Gao, Sergey Kitaev, Ya-Xing Li and Yun Li, Distributions of Mesh Patterns of Short Lengths on Separable Permutations, arXiv:2610.08865v1 (5 October 2026), doi:10.48550/arXiv.2610.08865. §5, p. 35, final sentence, “Enumerating the remaining 14 classes … remains an open problem.” The fourteen unreferenced frames are in Tables 3–5, pp. 11–13. The definitions are on pp. 2–3 and the choice of the representative is on p. 16 (§4).

## Definitions and assumptions

    A separable permutation is a nonempty permutation avoiding the classical patterns $2413$ and $3142$. An occurrence of $(12,R)$ in $\pi$ is a pair of positions $i<j$ with $\pi_i<\pi_j$ such that every other point lies outside the cells in $R$. The cell of another point is indexed first by the number of chosen positions strictly to its left and second by the number of chosen values strictly below it. The paper excludes the empty permutation, so $A_R(0,k)=0$ for every $k\ge 0$.

## Source attribution

Authors: Alice L. L. Gao, Sergey Kitaev, Ya-Xing Li, Yun Li

Location: §5, p. 35, final sentence, “Enumerating the remaining 14 classes … remains an open problem.” The fourteen unreferenced frames are in Tables 3–5, pp. 11–13. The definitions are on pp. 2–3 and the choice of the representative is on p. 16 (§4).

Gao, Kitaev, Li and Li posed the fourteen enumerations in the cited version. The fixed TrureTuring theorem proves a finite coefficient recurrence for every increasing length-two mask on nonempty separable permutations. S105 also follows from the pointwise identity reported by Galehenbek et al. and the left-to-right-minimum series of Chen, Kitaev and Zhang. The pointwise identity is credited to Gao, Kitaev, Li and Zhanseitov’s alternating-permutation preprint.

Previous manuscript commit: `4db7472369dc4ed982c4f82a3477a37661958159`

## 中文题面

求出第 5 节所列十四类长度为 2 的网格模式出现次数的分布。按原文的选取方式，每个边框取第一对模式中的递增模式 $(12,R)$ 为代表。其阴影格集合 $R$ 见下表，其中 $ab$ 表示格子 $(a,b)$。

$$
\begin{array}{c|lc|l}
\mathrm{S3} & 00,02,11,20,22 & \mathrm{S4} & 01,10,12,21\\
\mathrm{S6} & 00,02,20,22 & \mathrm{S7} & 11\\
\mathrm{S8} & \varnothing & \mathrm{S15} & 10,12\\
\mathrm{S81} & 00,11,12,20 & \mathrm{S85} & 00,11,20\\
\mathrm{S89} & 00,12,20 & \mathrm{S93} & 00,20\\
\mathrm{S97} & 01,10,11,21 & \mathrm{S101} & 01,10,21\\
\mathrm{S105} & 10,11 & \mathrm{S109} & 10
\end{array}
$$

对每个所列的 $R$，记 $A_R(n,k)$ 为长度为 $n$ 且恰有 $k$ 次 $(12,R)$ 出现的可分排列数。所求分布由二元普通生成级数 $\sum_{n\ge 1}\sum_{k\ge 0}A_R(n,k)x^nt^k$ 给出。

Lean 目标采用以下有限递推精确枚举各项系数。每个状态记录零个、一个或两个标记点，有两个标记点时记录它们的相对次序，并记录未标记点所占据的格子集合。零标记状态只有一个，其唯一占据的格子是 $(0,0)$。向量为每个状态记录一个非负整数计数。对 $n>0$，令 $V_n$ 由满足下列条件的向量组成。对每个 $d=0,1,2$，所有含 $d$ 个标记的状态的计数之和为 $\binom{n}{d}$。令 $V_0=\varnothing$。

若左块有 $a$ 个标记、右块有 $b$ 个标记，直和（$s=+$）保留左块占据的格子，把右块格子平移 $(a,a)$。斜和（$s=-$）把左块格子平移 $(0,b)$，把右块格子平移 $(a,0)$。取平移后格子的并集。两个标记同属一块时保留其相对次序，分属两块时由和的符号决定其相对次序。略去标记总数超过两个的状态对。对每个输出状态，向量 $T_s(u,v)$ 的对应分量是产生该状态的所有状态对的计数乘积 $u(q)v(q')$ 之和。

当 $n=1$ 且 $z$ 为单点向量时，令 $D(n,z)=1$，其余情况为零。单点向量计入一次零标记选择和一次单标记且无占据格子的选择。令 $L_R(z)$ 为 $z$ 中满足两个标记递增且占据格子与 $R$ 不相交的状态计数之和。方括号表示指示函数，$-s$ 表示相反的符号。

$$
\begin{aligned}
H(n,z)&=D(n,z)+H_+(n,z)+H_-(n,z),\\
H_s(n,z)&=\sum_{0<i<n}\ \sum_{u\in V_i}\ \sum_{v\in V_{n-i}}
[T_s(u,v)=z]\,(D(i,u)+H_{-s}(i,u))\,H(n-i,v),\\
B_R(n,k)&=\sum_{z\in V_n}[L_R(z)=k]\,H(n,z).
\end{aligned}
$$

证明存在满足此递推的 $H_+,H_-$，使得对每个所列的 $R$ 和所有 $n,k\ge 0$，均有 $B_R(n,k)=A_R(n,k)$。因此递推给出任意长度的全部系数，并在 $n=0$ 时给出零。
