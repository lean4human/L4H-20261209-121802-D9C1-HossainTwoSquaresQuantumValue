# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact quantum value of Hossain’s two squares sharing a vertex

## Original statement

    For the arrangement $H_8$ of two four-cycles sharing a single vertex, prove that the exact quantum value is $\Omega_{\mathrm Q}(H_8)=1+3\sqrt{3}$. Every admissible score is at most this value, and some admissible realization, state and odd signing attain it.

## Source or original work

    Tahmeed Hossain. Outerplanarity decides all-versus-nothing proofs of contextuality. First arXiv version, arXiv:2612.00315v1, 2026. The Discussion on page six names the two squares sharing one vertex among the examples in the open question about outerplanar arrangements without an even Hamiltonian cycle. Part C of Supplementary Proposition Eleven and its proof on page eleven give a two-qubit strategy attaining the proposed value. The final paragraph of Supplementary Section Six on page sixteen states the general question. The two-squares row of the fifth supplementary table and the moment-matrix bounds paragraph on page twenty-two report numerical evidence for equality. The Trureturing dossier isolates this case of the general question.

## Definitions and assumptions

    Use the cycles $0,1,2,3,0$ and $0,4,5,6,0$, with the shared vertex $0$. On any complex Hilbert space, assign each edge a bounded self-adjoint involution $A_e$. Observables on edges sharing a vertex must commute, and repeated observables are allowed. Let $S_v=\prod_{e\ni v}A_e$. For any normalized positive state $\omega$ on the bounded operators and any signs $\epsilon_v\in\{-1,1\}$ with $\prod_v\epsilon_v=-1$, the score is $\sum_{v=0}^{6}\epsilon_v\operatorname{Re}\omega(S_v)$. The quantum value is the supremum over the spaces, realizations, states and odd signings.

## Source attribution

Authors: Tahmeed Hossain

Location: Hossain, first arXiv version. The Discussion on page six identifies the two-squares case of the general open question. Part C of Supplementary Proposition Eleven on page eleven gives the attaining strategy. The final paragraph of Supplementary Section Six on page sixteen states the general question. The fifth supplementary table and moment-matrix bounds paragraph on page twenty-two locate the remaining exact upper bound.

Tahmeed Hossain identified the two-squares case and gave a two-qubit strategy attaining one plus three times the square root of three. The paper reports a numerical moment-matrix bound that agrees with this score. The later Trureturing theorem proves the exact upper bound for every admissible realization, state and odd signing and verifies attainment.

Previous manuscript commit: `622128d6f61327df81d3ff1060fbdd82eb3f29f0`

## 中文题面

设配置 $H_8$ 由两个仅共享一个顶点的四边形组成。证明其精确量子值为 $\Omega_{\mathrm Q}(H_8)=1+3\sqrt{3}$，即每个允许的分数都不超过该值，且存在允许的实现、状态与奇符号配置达到该值。

## 中文来源说明

Tahmeed Hossain（塔赫米德·侯赛因），《Outerplanarity decides all-versus-nothing proofs of contextuality》，二〇二六年 arXiv 第一版（arXiv:2612.00315v1）。第六页讨论段在没有偶长度哈密顿圈的外平面配置这一开放问题下，点名了共用一个顶点的两个四边形。第十一页补充命题十一第三部分及其证明给出达到候选值的双量子比特策略。第十六页补充材料第六节末段提出一般问题。第二十二页第五张补充表的双四边形行和矩矩阵上界段给出等式的数值证据。Trureturing 档案从一般问题中取出这一特例。
