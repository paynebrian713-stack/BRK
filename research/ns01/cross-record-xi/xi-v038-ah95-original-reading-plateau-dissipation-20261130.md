# Ξ v0.38 AH95 原定义与首达平台的同父耗散

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main b4d38df4b6fe3120cf4113ef8e0eb96e493b13a8。接续 [Ξ v0.37 的宽度与坐标审查](xi-v037-mild-frame-rigidity-pressure-first-moment-20261130.md) 和 [Ξ v0.36 的物理间隙估计](xi-v036-gaussian-variance-endpoint-background-20261129.md)。

本轮读回 AH95 原文中缺失的 \(W_n=v_n-a_n,\ |a_n|=1\)。用原 AH60／95 的首达上界，证明各切片中原速度在足够大的高斯球内接近 \(a_n\)，而全空间有限能量迫使这种近常速度区域支付耗散。这个下界与 AH95 原文的介观宽度结论冲突，排除了该原始 fixed-gap good-D 分支。推导还辨认了只令高斯加权耗散趋零时必须付出的全空间耗散。

## 1. 本次新恢复的原式

证据来自 2026-11-28 本项目的 AH95–96 读回记录（同一会话在当日留存的工具输出，第 1347 行的 AH95 HEAD 段）。此前保存的恢复卡省略了定义行。这次核对下列原文范围。行号从 AH95 标题算起，换行统一为 LF，指纹以各范围的可见原文计算。

| 原段落 | 读取内容 | SHA-256 |
| --- | --- | --- |
| 39–91 | KNSS 过去速度界、\(W_n=v_n-a_n\)、\(\lvert a_n\rvert=1\)、AH90 速度约束及 AH95 (3) | d879749212b76ee8bf5f26107152a6b816240a66898ec95822fce9d54f475f6c |
| 190–214 | 同父物理梯度换算及 \(\mathfrak d_n=(M_n/\sqrt{B_n})\mu_u(I_n)\) | 8fbc318e8ebf1412dc02fe5cc1dbe3feed1b8dbfd73621d90c8636d9d605a130 |
| 221–334 | AH95 (8)–(11)、同一首达上界及 \(L_n\mathfrak d_n\gtrsim1\) | d415111b7c9b7498844b7eadb1d9129f63655c6b25398421b775433dd0b42409 |

AH60 的中心首达定义由 REC-AH-08B 426–444 行核实。对应指纹和 AH83–85 对原 \(v_n\) 及另设移动热坐标的区分见 [v0.36 §1](xi-v036-gaussian-variance-endpoint-background-20261129.md)。KNSS 原记录坐标采用 [原论文 (6.2)](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。AH95 原段落直接用该过去最大记录界，并随后定义固定的 \(a_n\) 和 \(W_n\)。旧共享页本轮重取超时，未把读回片段扩大解释为 AH91 全文或整个 AH 原始选择器。

记 \(\nu=1\)，\(v_n(y,s)=M_n^{-1}u(x_n+y/M_n,t_n+s/M_n^2)\)。在入射首达间隙 \(I^A_n=[B_-,B]\) 上记
\[
F_n(A,h)=A(P_A|v_n(-A)-a_n|^2)(h),\qquad F_n(A)=F_n(A,0).
\]
固定 \(0<\lambda<\kappa\)，\(F_n(B_-)=\lambda\)，\(F_n(B)=\kappa\)，上阈值首达给 \(F_n(A)\le\kappa\)。设 \(L=B-B_-\)、\(\delta=L/B\)，并记
\[
Q(A)=\|\nabla v_n(-A)\|_2,\qquad
D=\frac1{\sqrt B}\int_{B_-}^{B}Q(A)^2\,dA.
\]
物理年龄为 \(\tau=A/M_n^2\)，上阈值物理半径 \(R=\sqrt B/M_n\)，原耗散 \(D=\mu_u(I_n)/R=\mathfrak d_n\)。此处 good-D 的精确含义是 \(\mathfrak d_n\to0\)。

## 2. 首达上界直接强迫大球平台

对 \(A\) 足够大，令 \(S_A=\{y:|v_n(y,-A)-a_n|\le1/2\}\)。由 \(F_n(A)\le\kappa\) 和 Chebyshev，
\[
\int_{S_A^c}G_A(y)\,dy\le4\kappa/A .
\]
取半径 \(r_A=\sqrt{2A\log A}\)。在 \(|y|\le r_A\) 上，\(G_A(y)\ge c A^{-2}\)。因此
\[
|S_A^c\cap B_{r_A}|\le C_\kappa A,\qquad
|S_A\cap B_{r_A}|\ge c A^{3/2}(\log A)^{3/2}.
\]
第二式成立于充分大的 \(A\)，因为球体积占优。这里 \(|v_n|\ge1/2\) 于 \(S_A\)。由有限能量 Sobolev，
\[
Q(A)^2\gtrsim\|v_n(-A)\|_6^2\gtrsim\sqrt{A\log A}.
\tag{2.1}
\]
只用原首达上界和原背景长度一。没有调用 AH85 的 source-null、fast-\(\gamma\) 或移动热最大值前件。空间平移也不改变这条推导。

在 \(A\in[B_-,B]\cap[B/2,B]\) 上积分，得到任意宽度的下界
\[
\boxed{\qquad
D\ge c_\kappa\,\sqrt{\log B}\,\min(L,B/2),\qquad B\gg_\kappa1.
\qquad}
\tag{2.2}
\]
如果只想推出下文的 good-D 矛盾，较简洁的估计也够用。由
\(\lvert P_Av_n(-A)(0)\rvert\ge1-\sqrt{\kappa/A}\) 和
\(\lvert P_Av_n(-A)(0)\rvert\le C A^{-1/4}Q(A)\)，可用常数替代 (2.2) 中的 \(\sqrt{\log B}\)。

**原 AH95 分支。** 假设满足其原 fixed-gap good-D 条件。AH95 (11) 本身给 \(L_nD_n\ge c_{\lambda,\kappa}\)，因 \(D_n\to0\) 得 \(L_n\to\infty\) 与 \(B_n\to\infty\)。同一个 \(W_n\)、同一个首达上界由 (2.2) 却给 \(L_n\to0\)。所以原称为绝对宽、相对薄的介观 good-D 分支在该组原前件中为空。矛盾只用每条记录的实际区间。零背景规范化、\(W_n\) 自身为无外力 mild、或另设全阈值发散前件均非这一步的输入。

## 3. 在 KNSS 原固定读点重新求导

为直接核对原物理输运，写 \(N(v)=\mathbb P[(v\cdot\nabla)v]\)。在固定的 KNSS 记录原点，
\[
F_n'(A)=P_A|W_n|^2(0)+2A P_A|\nabla v_n|^2(0)+2A P_A[W_n\cdot N(v_n)](0).
\tag{3.1}
\]
这由父解 \(\partial_s v_n=\Delta v_n-N(v_n)\)、\(A=-s\) 和 \(W_n=v_n-a_n\) 直接得到。所有切片取在 \(-A\)。原 AH95 定义
\(R^\beta=N(W_n)-\beta_n\cdot\nabla W_n\)，所以
\[
2A P_A[W_n\cdot N(v_n)](0)
=(a_n+\beta_n)\cdot\nabla_hF_n(A,0)+2A P_A(W_n\cdot R^\beta)(0).
\tag{3.2}
\]
涉及实际 KNSS 固定读点时，(3.2) 是物理输运的完整写法。v0.35 估计了 \(N(W_n)\) 的配对。这里从父解重新计算并包括 \(a_n\)；AH91 恢复卡中只写 \(\beta_n\) 的拆项不足以单独说明实际读点方程。

置
\(\mathsf D_{\rm G}=2\int_{B_-}^B A(P_A|\nabla v_n|^2)(0)\,dA\)。
由 \(\|N(v_n)\|_2\le\gamma_n Q(A)\)、高斯上界和 \(F_n\le\kappa\)，
\[
|2A P_A[W_n\cdot N(v_n)](0)|\le C_\kappa A^{-1/4}Q(A).
\]
因此只要 \(\delta\le1/2\)，就有
\[
\kappa-\lambda\le 2\kappa\delta+\mathsf D_{\rm G}+C_\kappa\sqrt{LD},
\qquad \mathsf D_{\rm G}\le C D .
\tag{3.3}
\]
常数用 KNSS 的统一过去界。若 \(B\to\infty\) 并且 \(D\le1\)，(2.2) 强迫 \(L\le C_\kappa D/\sqrt{\log B}\) 和 \(\delta\le1/2\)。代入 (3.3)，再并入 \(D>1\)，得到任意宽度的固定阈值下界
\[
\boxed{\mathfrak d_n\ge c_{\lambda,\kappa}>0.}
\tag{3.4}
\]
它直接用原固定读点的 NSE 核对了 §2 的矛盾。无需依赖 AH91 完整原文能否回读。若采用已知统一有界速度的移动物理读点，(3.1) 再加读点项，其绝对积分也至多 \(C_\kappa\sqrt{LD}\)，推导同样适用。

## 4. 只控制高斯耗散时的条件下界

较早 D／O 恢复记录中的 \(D_\infty=0\) 是其各自极限定义；尚需逐项核对它与 AH95 的整窗全空间 \(D\) 的关系。对上述真实间隙，若可独立证明 \(\delta\to0\)、\(\mathsf D_{\rm G}\to0\) 且 \(B\to\infty\)，(3.3) 给 \(LD\ge c_{\lambda,\kappa}\)，而 (2.2) 给 \(D\ge c_\kappa L\sqrt{\log B}\)。于是
\[
\boxed{\qquad
D\ge c_{\lambda,\kappa}(\log B)^{1/4},\qquad
\mu_u(I_n)\ge c_{\lambda,\kappa} R_n(\log B_n)^{1/4}.
\qquad}
\tag{4.1}
\]
这是较弱耗散前件的条件约束。它没有识别任一较早 \(D_\infty\) 为这里的 \(\mathsf D_{\rm G}\)。对两两不交的同父窗，(3.4) 强迫 \(\sum_n R_n<\infty\)，(4.1) 适用时再强迫 \(\sum_n R_n(\log B_n)^{1/4}<\infty\)。

有限父耗散自身容许这些必要求和。具体取同一时间轴 \(t<0\)，\(g(t)=(-t)^{-3/4}\) 于 \((-1,0)\)，\(\mu(dt)=g(t)\,dt\)。令 \(R_n=2^{-n}\)、\(q_n=\log(1/R_n)\)、\(t_n=-R_n^2\)、\(M_n=R_n^{-5/4}q_n^{-1/4}\)、\(\ell_n=R_n^{5/2}q_n^{1/4}\)。则
\[
I_n=[t_n-R_n^2,t_n-R_n^2+\ell_n],\qquad
B_n=M_n^2R_n^2,\quad L_n=M_n^2\ell_n.
\]
这些窗口尾部两两不交，\(B_n\to\infty\)、\(\delta_n\to0\)、\(D_n=\mu(I_n)/R_n\asymp q_n^{1/4}\)、\(L_n=q_n^{-1/4}\)，且 \(g'\le(3/4)g^3\)。它满足以上标量必要预算和尺度关系，任何子列上都无 \(D_n\to0\)。这个计算只测试从有限耗散和窗口尺度推选窗的推理。并未生成 NS 速度、真实首达或首次奇异父解。

## 5. 实质进展评估和后续承重条件

- **已消掉一个原始绑定。** AH95 的单位常背景扣除已从原文读回。此前对 \(W_n\) 定义的假设现在落实到该原分支。首达平台给出实际同父耗散下界，排除了 AH95 保留的介观 good-D 候选。排除不靠跨记录稀疏度。
- **仍待解决的首次奇异入口。** AH95–96 在已有 fixed-gap good-D 条件下工作。要排除首次奇异，仍需覆盖同父首次奇异的选择定理，或处理实际选窗时强 \(D\) 不小的分支。若上游只有可绑定的高斯加权零耗散，则可用 (4.1) 的更强物理支付去核查该选择器。有限父耗散和窗口收缩本身仍兼容这一支付。若已有实际的不交窗口族，其半径需求是否发散成为可直接核对的目标。
- **证据程度。** 原 AH95 定义和间隙式的定向读回，手工解析推导待独立复核。云端 NS-01 同父历史契约本轮未公开。现有周期瞬时证书不决定上述历史命题。
