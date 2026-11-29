# Ξ v0.35 常背景下的高斯非线性功与 AH95 间隙

2026-11-29（Asia/Shanghai）。NS-01，推导基准 main a1be22ee09ead0b00531e4526768b6a46a8650db。直接依赖为 [Ξ v0.34 的原场绑定审查](xi-v034-orbit-averaged-gaussian-anchor-gap-20261129.md)、[Ξ v0.32 的原件核对](xi-v032-mesoscopic-swirl-gaussian-transfer-20261129.md)、[Ξ v0.14 的首达物理恒等式](ah-first-hit-physical-pullback-source-only-no-go-20261129.md) 及 [有限能量坐标回放](finite-energy-owner-replay-descent-20261129.md)。

本轮直接控制 AH91 的输运项与残差项之和。对全空间散度自由、有界、梯度在 \(L^2\) 的 \(W\)，估计允许任意空间常值背景。它把现有恢复式中相对薄、good-D、固定阈值差三项的共同分支排除。证明也给出真实移动或时间变背景时需要加入的精确工作项。

## 1. 固定原读取与证据

重读本地 REC-AH-08B 的 AH60（426–444 行）、REC-AH-08G 的 AH91（684–730 行）和 REC-AH-08H 的 AH95（400–490 行）。原件指纹见 v0.32 §1。AH60 的 \(F_n(A)\) 为 \(A P_A|W_n(-A)|^2(0)\)。AH91 把 \(A\mathcal J_n\) 分成 \(\beta_n\cdot\nabla_h F_n(A,0)\) 与 \(2 A P_A(W_n\cdot R_n^\beta)(0)\)。AH95 具体给
\[
R_n^\beta=\mathbb P[(W_n\cdot\nabla)W_n]-\beta_n\cdot\nabla W_n,
\qquad \|W_n\|_\infty+|\beta_n|\le C .
\tag{1.1}
\]
此处 \(\beta_n(A)\) 在每一切片是空间常向量，\(\mathbb P\) 是实际全空间无权 \(L^2\) Leray 投影。AH95 使用有限的同父梯度耗散和第一层换算支付 \(\|\nabla W_n\|_2\)。这三条是本轮消费的原有定义。

AH85（REC-AH-08F，548–580 行）出现 \(a_n+\beta_n\) 的第一层输运分解，提示审查 \(W_n\) 中的背景与空间平移是否一同处理。现有恢复段落仍缺 \(W_n\) 相对于 \(v_n\) 的完整定义行。本轮以原 (1.1) 的实际三维切片为输入，涵盖扣除空间常量后的读取。

## 2. 与空间常值背景无关的逐切片估计

取 \(W\in L^\infty(\mathbb R^3)\)，\(\operatorname{div}W=0\)，\(\nabla W\in L^2(\mathbb R^3)\)。可用实际正规切片，也可用弱梯度及分布散度来解释下列公式。记
\[
Q=\|\nabla W\|_2,\qquad \ell=\sqrt A,\qquad
F=A\int_{\mathbb R^3}G_A(h-y)|W(y)|^2\,dy,
\qquad N=\mathbb P[(W\cdot\nabla)W].
\]

先选全空间代表 \(v=W-c_*\)。具体取 \(c_*\) 为 \(W\) 的 dyadic 大球均值的极限。球上的 Sobolev–Poincaré 给 \(\|W-(W)_{B_r}\|_{L^6(B_r)}\le C Q\)，相邻 dyadic 均值之差至多 \(Cr^{-1/2}Q\)。可和性给该极限，Fatou 给
\(\|v\|_6\le C Q\)。\(v\) 有界并仍散度自由。规范压力
\[
\pi_W=\mathcal R_i\mathcal R_j(v_i v_j),\qquad
\|\pi_W\|_3\le C Q^2
\]
的梯度在 \(L^2\)，因为 \(\nabla(v_i v_j)\in L^2\) 且 Riesz 变换有界。实际 (1.1) 所用的投影满足 \(N=(W\cdot\nabla)W+\nabla\pi_W\)。其理由是 \((W\cdot\nabla)W=(v\cdot\nabla)v+c_*\cdot\nabla v\)，最后一项散度为零，压力 Poisson 方程只留下 \(v_i v_j\) 的双散度。

令 \(K(y)=G_A(h-y)\)。在原高斯中心 \(h\) 积分分部得到
\[
2A P_A(W\cdot N)(h)=-A\int\nabla_y K\cdot W (|W|^2+2\pi_W)\,dy .
\tag{2.1}
\]
高斯保证切片积分可截断取极限。压力项由
\(A\|\sqrt K W\|_2=\ell\sqrt F\)、\(\|\nabla K/\sqrt K\|_6\lesssim\ell^{-2}\)
和全空间 \(L^3\) 界给 \(C\sqrt F\,\ell^{-1}Q^2\)。

对动能部分，取 \(m=P_A W(h)\)，\(Z=W-m=v-P_A v(h)\)，则 \(|m|\le\sqrt F/\ell\)。\(|W|^2=|Z|^2+2m\cdot Z+|m|^2\) 中的最后一项在 (2.1) 里精确相消。令 \(\chi(y)=\exp(-|y-h|^2/(32 A))\)。由 \(|P_Av(h)|\le C\ell^{-1/2} Q\) 及加权 Hölder，
\[
\|\chi Z\|_4\le C\ell^{1/4}Q,\qquad
\|\chi Z\|_2\le C\ell Q,\qquad
|\nabla K|/\sqrt K\le C\ell^{-5/2}\chi^2.
\tag{2.2}
\]
将 \(\sqrt K W\) 留在 \(L^2\)，二次项给
\(\ell\sqrt F\cdot\ell^{-5/2}\|\chi Z\|_4^2\)；
交叉项给
\(C\ell\sqrt F\cdot\ell^{-5/2}|m|\|\chi Z\|_2\)。综上
\[
\boxed{
|2A P_A(W\cdot N)(h)|
\le C\Big[\sqrt F\,A^{-1/2}Q^2+F\,A^{-3/4}Q\Big] .
}
\tag{2.3}
\]
常数独立 \(c_*,W,h,A\)。若 \(W\) 本身在有限能量分支，直接用 \(\||W|^2+2\pi_W\|_3\le C Q^2\) 即得仅含第一项的估计。该情形还简化并推广了 v0.34 的全速度通量界到一般三维。

## 3. 代入 AH91／95 的同一间隙

固定 \(0<\lambda<\kappa\)，取原 genuine first-hit 间隙 \([B_-,B]\)，\(L=B-B_-\)、\(\delta=L/B\le1/2\)。上阈值首达保证 \(F_n(A)\le\kappa\) 于该间隙。记
\[
D_W=B^{-1/2}\int_{B_-}^{B}\|\nabla W_n(-A)\|_2^2\,dA .
\]
在 AH95 使用的同父第一层换算中
\(\|\nabla W_n(-A)\|_2^2=M_n^{-1}\|\nabla u(t_c-A/M_n^2)\|_2^2\)，故 \(D_W=\mathfrak d_n=(M_n/\sqrt B)\mu_u(I_n)\)。空间平移或空间常量的扣除保持此切片换算。代入 (2.3) 并用 \(A\asymp B\) 和时间 Schwarz，
\[
\left|\int_{B_-}^B 2 A P_A(W_n\cdot\mathbb P[(W_n\cdot\nabla)W_n])(0)\,dA\right|
\le C_\kappa(D_W+\sqrt{\delta D_W}).
\tag{3.1}
\]
这直接估计真实有符号的合计。由 \(\beta_n\cdot\nabla_h F_n(A,0)=2A P_A[W_n\cdot(\beta_n\cdot\nabla W_n)](0)\)，AH91 和 (1.1) 给 \(\mathsf T_n^{adm}+\mathsf R_n^{adm}\) 正是 (3.1) 的左侧积分。

恢复的 AH91 间隙式是
\[
\kappa-\lambda
=\mathsf E_n+\mathsf D_n+\mathsf T_n^{adm}+\mathsf R_n^{adm}.
\tag{3.2}
\]
对 (3.2) 的普通热尺度项 \(\int P_A|W_n|^2\,dA\) 和 Gaussian Dirichlet 项 \(2\int A P_A|\nabla W_n|^2\,dA\)，分别有 \(2\kappa\delta\) 和 \(C D_W\) 上界。由 (3.1) 得
\[
\boxed{\quad
\kappa-\lambda
\le C_\kappa(\delta+D_W+\sqrt{\delta D_W})
\le C'_\kappa(\delta+D_W).
\quad}
\tag{3.3}
\]
因此对恢复的 (1.1)、(3.2) 和同父换算同时成立的分支，\(\delta\to0\) 强迫 \(\liminf D_W>0\)。与 \(\mathfrak d_n\to0\) 直接矛盾。该下界在 \(L_n\to\infty\) 时仍有效，逐记录的原 first-hit gap 已构成矛盾。若只引用 AH95 恢复段落中 \(\mathsf E_n+\mathsf D_n=o(1)\) 的陈述，(3.1) 已足以排除其相对薄 good-D 极限。

## 4. 真实物理变换中的剩余项

在黏性一的原有限能量解上，若实际读数为 \(w(y,t)=u(y,t)-c(t)\)，物理锚为 \(x(\tau)\)，其中 \(t=t_c-\tau\)，记
\(\Phi_c(\tau)=\tau P_\tau|w(t)|^2(x(\tau))\)。这里 \(c(t)\) 是任意 \(C^1\) 空间常向量，\(x\) 是 \(C^1\) 路径。以 \(\pi_u\) 为 \(w\) 的规范压力。由原 NS 方程和 (2.1) 精确有
\[
\begin{split}
\frac{d}{d\tau}\Phi_c={}&
P_\tau|w|^2+2\tau P_\tau|\nabla u|^2
+2\tau P_\tau[w\cdot\mathbb P((w\cdot\nabla)w)]\\
&+\tau(\dot x+c(t))\cdot\nabla_x P_\tau|w|^2
+2\tau c'(t)\cdot P_\tau w ,
\end{split}
\tag{4.1}
\]
均在当时锚点评估。这里 \(\dot x\) 对热龄求导，\(c'\) 对正物理时间求导。加 \(c(t)\) 的号来自向后读取时尚未随背景平移的真实对流。若 \(c\) 常量且 \(x=x_0-c\tau\)（同一 Galilean 平移中的固定读点），最后两项都消失。

若 \(\Phi_c\le\kappa\)，\(R=\sqrt{\tau_\kappa}\)、\(D=\mu_u(I)/R\)、\(\delta=(\tau_\kappa-\tau_\lambda)/R^2\le1/2\)，这两项的累计绝对上界分别为
\[
C_\kappa\sqrt D\,\|\dot x+c(t_c-\cdot)\|_2,\qquad
C_\kappa R\int_I |c'(t)|\,dt.
\tag{4.2}
\]
第一项用 \(\tau\nabla P_\tau |w|^2=2\tau P_\tau(\sum_i w_i\nabla w_i)\)、\(\|\nabla w\|_2=\|\nabla u\|_2\) 后时间 Schwarz。第二项用 \(|P_\tau w|\le\sqrt{\kappa/\tau}\)。所以若真实原公式还有这两种工作，则其有符号合计必须承担 good-D 的固定阈值差。因此在这类读取中，good-D 强迫 \(\sqrt D\,\|\dot x+c\|_2+R\int_I|c'|\,dt\) 有统一正下界。这给出直接核查缺失首层定义的方法。AH90 的 \(\beta_n\) 本身来自源残差分解，(4.1) 的 \(\dot x+c\) 来自物理速度和实际锚。

## 5. 实质进展评估

- **新增可排除分支。** v0.34 处理有限能量全速度。式 (2.3) 处理同一 \(W_n\) 的任意空间常值背景，且无需轴对称。代入原 AH91／95 的已恢复等式后，good-D 在每个固定阈值首达间隙内产生直接矛盾。该矛盾对保留任意空间常量的读取都成立。
- **与最终结论的距离。** 下一步检查真实第一层 \(W_n\)、物理读点和压力是否给出 (3.2) 的完整式，或须加入 (4.1) 中的运动和加速度工作。之后要核对首奇异入口是否必然落入这一读取和 good-D 假设。已有恢复段落对这些入口量词的范围仍待确认。
- **证据。** 手工解析推导，原件相应行、热核指数、投影压力及物理换算做了内部核对。独立证明复核和形式核验待做。本轮在线 BRK 场景刷新未取得现行结果，记录见 STATUS。
