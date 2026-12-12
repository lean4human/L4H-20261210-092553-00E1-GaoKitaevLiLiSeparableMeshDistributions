# Gao–Kitaev–Li–Li’s fourteen mesh distributions on separable permutations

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
