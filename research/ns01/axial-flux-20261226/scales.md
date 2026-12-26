# 把所有压力来源送回同一环层

2026-12-26 · NS-01 · [判断](README.md) · [源估计 (12)](pressure.md) · [时窗上界](bootstrap.md)

## 1. 相隔很远的壳层

对任一基准半径 \(R\)，取光滑径向分解 \(\sum_s\phi_s^2=1\) 于 \(r>0\)，\(s=2^jR,\ j\in\mathbb Z\)，支撑和导数如[压力稿](pressure.md)。可将在 \((1/2,2)\) 内、在 \([2^{-1/2},2^{1/2}]\) 上为正的固定光滑函数作缩放，再除以所有同类函数平方和的平方根。记
\[
 T_s=\phi_s^2 W\otimes W,\quad p_s={\cal P}T_s,\quad
 c(y)=\min(y,1/y).
\]
由 [式 (3)](disk.md)，\(p_B=\sum_s p_s\) 在平方空间成立。对任意目标半径 \(l\) 有
\[
 \|p_s\|_{2,\mathcal A_l}+\|{\cal T}p_s\|_{2,\mathcal A_l}
 +\|{\cal M}(\phi_s^2h^2)\|_{2,\mathcal A_l}
 +\|\phi_s^2 |W|^2\|_{2,\mathcal A_l}
 \le C c(s/l)\|T_s\|_{2,\mu}.                                     \tag{13}
\]
在 \(l/8<s<8l\) 直接用全空间算子界。当源和接收径向分离，Newton 核 \(\Gamma=1/(4\pi|x|)\) 的二阶导数对轴向差的一范数至多 \(C/\max(l,s)^2\)。故先作轴向卷积，再在横向支撑用 Cauchy–Schwarz，给出
\(C ls/\max(l,s)^2\) 的因子。当 \(s\ge8l\) 时，同样估计适用于整个接收圆盘。纯局部项与圆盘内均值项 \({\cal M}(\phi_s^2 h^2)\) 此时为零。

**内源的压力平均。** 当 \(s\le l/8,\ l<r<2l\)，圆盘仍包含内源，不能在全圆盘上直接使用分离界。对 \(i=1,2\)，有分布恒等式
\[
 \int_{|x'|<r}\partial_i\partial_j\Gamma(x'-y',z-\zeta)dx'
    =\int_{|x'|=r} n_i\,\partial_j\Gamma(x'-y',z-\zeta)dS .
\]
有横向指标时均可如此写。源距边界至少 \(3r/4\)，右侧的轴向一范数至多 \(C\)，由边界长度 \(2\pi r\) 和一阶导数的 \(C/r\) 一范数得到。两指标均轴向时用
\(\partial_{zz}\Gamma=-\delta_0-\Delta_{x'}\Gamma\)。
点质量必须保留，其轴向总变差也为一。再除以 \(\pi r^2\) 就给出圆盘平均所需的 \(C/r^2\) 算子界，故二范数得到 \(Cs/l\) 的因子。对 \({\cal M}(\phi_s^2 h^2)\) 直接按圆盘面积估计即可。这证明了 (13)，没有引入内层数的对数损失。

## 2. 局部动能限制下的全源叠加

在任意时窗 \(S\) 上置
\[
 U_R(S)=\sup_{t\in S,\,l\ge R}(R/l)^2 K_l^W(t),\qquad
 \theta_S=\sqrt{A(S)/E(S)} .
\]
若 \(E(S)=0\) 则所有场读数为零，以下只写非零情形。为简写置 \(U=U_R(S),\ A=A(S),\ E=E(S)\)。由储量非负与圆柱嵌套，
\[
 \sup_{t\in S} K_s(t)\le C U\max(1,(s/R)^2).
\]
此处 \(K_s(t)\) 是 (12) 的壳层平方量。对 \(s<R\) 直接以 \(K_{2R}^W\) 为上界（计入固定系数），不用向轴迭代。

在时空 \(S\times\mathcal A_l\) 取二范数，记为 \(\|\cdot\|_{l,S}\)。由 (12) 的第二式和 (13)，单层对 \(H_W\) 的贡献至多
\[
 C\sqrt{U/R}\,\max\big((s/R)^{1/2},(R/s)^{1/2}\big)
     (AE)^{1/4} c(s/l).
\]
用到了 \(\int_S\sqrt{A_sE_s}\le C\sqrt{AE}\)。对压力的两个读数 \(p_s,{\cal T}p_s\)，还可直接用 (12) 的第一式及 \({\cal T}\) 的全空间收缩性，把 \(c(s/l)\) 换为
\(\min(c(s/l),\theta_S^{1/2})\)。取 \(l=2^n R,\ n\ge0\)，上述最大值不超过 \(\sqrt{l/R}\,2^{|j-n|/2}\)。用
\[
 \sum_{k\in\mathbb Z}2^{|k|/2}\min(2^{-|k|},\theta_S^{1/2})
              \le C\theta_S^{1/4}
\]
即可。证明按 \(2^{-|k|}\) 是否大于 \(\theta_S^{1/2}\) 分开求两个几何和。未取最小值的和也收敛。结果为
\[
 \boxed{\begin{split}
 \|H_W\|_{l,S}
   &\le C\sqrt{U/R}\sqrt{l/R}(AE)^{1/4},\\
 \|p_B\|_{l,S}+\|{\cal T}p_B\|_{l,S}
   &\le C\sqrt{U/R}\sqrt{l/R}(AE)^{1/4}\theta_S^{1/4}.
 \end{split}}                                                      \tag{14}
\]
这里的压力界包含全部半径的真实来源。总压中的 \(p_\theta\) 用 (6) 单列。

## 3. 保留实际符号

对目标环层乘 \(\|v/r\|_{l,S}\le\sqrt A\)，令
\(\mathcal B_l=C\sqrt{U/R}\sqrt{l/R}\, A^{3/4}E^{1/4}\)。有
\[
 \begin{split}
  \int_S\int_{\mathcal A_l}|(v/r)H_W|d\mu dt &\le\mathcal B_l,\\
  \int_S\int_{\mathcal A_l}|v/r|(|p_B|+|{\cal T}p_B|)d\mu dt
                                    &\le\mathcal B_l\theta_S^{1/4}.
 \end{split}                                                       \tag{15}
\]
若只读 \(s/l\notin[M^{-1},M]\) 的来源，第一行的单层绝对上界之和还可乘 \(C M^{-1/2}\)，由去尾的几何和得到。式 (15) 仅对可删去部分使用绝对值，净需求仍取 (9)、(11) 的方向。它没有给压力规定正负号。
