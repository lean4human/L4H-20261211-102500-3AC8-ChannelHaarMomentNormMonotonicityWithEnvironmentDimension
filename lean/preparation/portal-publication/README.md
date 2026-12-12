# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Channel-Haar moment norm monotonicity with environment dimension

## Original statement

    For positive integers $d,e,t,k$, let the system and environment be $\mathbb C^d$ and $\mathbb C^e$. Fix a pure environment state $\nu_e=|0\rangle\langle0|$ and draw $U$ from the normalized Haar probability measure $\mu_{de}$ on the unitary group $\mathrm U(de)$. Define the channel on system matrices by
    
    $$\Phi_U(X)=\operatorname{Tr}_{E}\!\left[U(X\otimes\nu_e)U^\dagger\right].$$
    
    The order-$t$ channel-Haar moment operator is the linear operator on matrices on $(\mathbb C^d)^{\otimes t}$ given by
    
    $$M_{d,e,t}=\int_{\mathrm U(de)}\Phi_U^{\otimes t}\,d\mu_{de}(U).$$
    
    For $k$ independently sampled channels composed in sequence, the moment operator is the matrix power $M_{d,e,t}^{k}$. Equip the space of system matrices on $t$ copies with the Hilbert–Schmidt inner product. For an operator $A$ on that space, put $\|A\|_{\mathrm{HS}}^2=\operatorname{Tr}(A^\dagger A)$, equivalently the sum of the squared absolute values of the entries of $A$ in the orthonormal matrix-unit basis.
    
    Is it true for every choice of positive integers $d,t,k,e,e'$ with $e'\ge e$ that
    
    $$\|M_{d,e',t}^{k}\|_{\mathrm{HS}}^2\le \|M_{d,e,t}^{k}\|_{\mathrm{HS}}^2?$$
    
    This question follows the explicit wording of Conjecture One on page thirty-two, which says the norm is monotonically non-increasing with environment dimension. The caption of Figure Ten on page thirty-three also describes decay with environment dimension. The left-hand inequality printed in Equation B ninety-three instead reads $\|M_{d,e',t}^k\|_{\mathrm{HS}}^2\ge\|M_{d,e,t}^k\|_{\mathrm{HS}}^2$ for $e'\ge e$. The source therefore contains a directional inconsistency. The question above records the non-increasing assertion stated in the prose.

## Source or original work

    Matthew Duschenes, Diego García-Martín, Zoë Holmes and M. Cerezo, Moments of Quantum Channel Ensembles, PRX Quantum 7, 033050 (2026). DOI 10.1103/grdp-jph9. ArXiv version two, dated September ninth, 2026. Appendix B, Conjecture One, page thirty-two, environment dimension clause in the prose immediately before Equation B ninety-three. The direction in that sentence agrees with the caption of Figure Ten on page thirty-three. The printed left-hand inequality of Equation B ninety-three has the opposite sign.

## Definitions and assumptions

    All system dimensions, environment dimensions, moment orders and concatenation counts in the assertion are arbitrary positive integers. In each comparison $d,t,k$ are held fixed, with $1\le e\le e'$. The Haar measure is normalized to total mass one. Each tensor power $\Phi_U^{\otimes t}$ uses the same draw of $U$ for its $t$ factors. Independent draws are used at the $k$ concatenation stages. The pure environment state can be chosen as the coordinate-zero state in each environment since the distribution is Haar invariant. The comparison concerns the full finite-dimensional moment operators and their squared Hilbert–Schmidt norms.

## Source attribution

Authors: Matthew Duschenes, Diego García-Martín, Zoë Holmes, M. Cerezo

Location: Appendix B, Conjecture One, page thirty-two, environment dimension clause in the prose immediately before Equation B ninety-three. Figure Ten caption, page thirty-three. See also the moment operator definitions on pages three, five and twenty-five.

The four authors explicitly conjectured that the norm is monotonically non-increasing with environment dimension. Figure Ten reports the same direction. The left-hand inequality in the displayed Equation B ninety-three has the reverse sign. This registration follows the prose assertion. The supplied fixed team refutation concerns a change of concatenation count at a fixed environment dimension.

Previous manuscript commit: `84188302eaf5ad284de052e1d9cd48f7d57d9be1`

## 中文题面

给定正整数 $d,e,t,k$，系统与环境的希尔伯特空间分别为 $\mathbb C^d$ 与 $\mathbb C^e$。固定环境纯态 $\nu_e=|0\rangle\langle0|$，按照酉群 $\mathrm U(de)$ 上归一化的 Haar 概率测度 $\mu_{de}$ 抽取酉矩阵 $U$，定义作用于系统矩阵的信道

$$\Phi_U(X)=\operatorname{Tr}_{E}\!\left[U(X\otimes\nu_e)U^\dagger\right].$$

cHaar 系综的 $t$ 阶矩算子是作用于 $(\mathbb C^d)^{\otimes t}$ 上矩阵的线性算子

$$M_{d,e,t}=\int_{\mathrm U(de)}\Phi_U^{\otimes t}\,d\mu_{de}(U).$$

将独立抽取的 $k$ 个信道依次拼接，所得矩算子为矩阵幂 $M_{d,e,t}^{k}$。在系统的 $t$ 重张量空间的矩阵空间上使用希尔伯特–施密特内积。对该矩阵空间上的算子 $A$，记 $\|A\|_{\mathrm{HS}}^2=\operatorname{Tr}(A^\dagger A)$，即在正交归一的矩阵单位基下算子各矩阵元的绝对值平方之和。

是否对任意满足 $e'\ge e$ 的正整数 $d,t,k,e,e'$，均有

$$\|M_{d,e',t}^{k}\|_{\mathrm{HS}}^2\le \|M_{d,e,t}^{k}\|_{\mathrm{HS}}^2?$$

此问取自原文第三十二页猜想一的明确文字描述，其中称范数随环境维数单调不增。第三十三页图十的图注也描述了随环境维数的单调衰减。公式 B 九十三左侧印出的不等式却是 $e'\ge e$ 时 $\|M_{d,e',t}^k\|_{\mathrm{HS}}^2\ge\|M_{d,e,t}^k\|_{\mathrm{HS}}^2$。原文存在方向冲突，本题登记正文明确提出的单调不增命题。
