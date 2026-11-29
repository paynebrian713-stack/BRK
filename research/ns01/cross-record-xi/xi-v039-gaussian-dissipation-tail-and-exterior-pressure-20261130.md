# Ξ v0.39 高斯耗散尾与首达间隙的远场压力

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main d9d59b3bb38319efe2c9c94205d98e58afe20550。接续 [Ξ v0.38 的 AH95 原首达定义与平台下界](xi-v038-ah95-original-reading-plateau-dissipation-20261130.md)、[Ξ v0.36 的高斯方差分解](xi-v036-gaussian-variance-endpoint-background-20261129.md)。

本轮从规范压力的真实平方源出发，把原固定读点的首达间隙精确定位到整体高斯耗散和远处流体的压力梯度。若整个窗口的高斯耗散趋零且相对薄，则绝对宽度至少是 \(\sqrt{\log B}\) 量级，归一化全空间耗散至少是 \(\log B\) 量级。若固定截断与原窗已绑定，且只知各固定截断耗散趋零，较短间隙要求高斯耗散逸到所有固定高斯半径之外。

## 1. 原对象与结论

在 [v0.38 核对的原 KNSS 固定读点](xi-v038-ah95-original-reading-plateau-dissipation-20261130.md) 写 \(v=v_n\)、\(a=a_n\)、\(W=v-a\)，其中 \(|a|=1\) 且 \(a\) 对每条记录恒定。原解在所读时间窗正规、有限能量，黏性一。由原记录过去速度界，\(\|v\|_\infty+\|W\|_\infty\le K\)，\(K\) 与记录无关。取实际固定阈值首达 \(I=[B_-,B]\)，固定 \(0<\lambda<\kappa\)，\(L=B-B_-\)、\(\delta=L/B\le1/2\)，\(B\) 充分大。记
\[
F(A)=A P_A|W(-A)|^2(0),\quad F(B_-)=\lambda,\quad F(B)=\kappa,\quad F\le\kappa\ \text{于 }I,
\]
\[
\mathsf D_{\rm G}=2\int_I A P_A|\nabla v(-A)|^2(0)\,dA,\qquad
D=\frac{1}{\sqrt B}\int_I\|\nabla v(-A)\|_2^2\,dA .
\]
本轮的 \(D\) 是 AH95 的 \(\mathfrak d_n\)，\(P_A=e^{A\Delta}\)，\(G_A\) 为其核。

对 \(A\in I\)，在同一第一层坐标中取
\[
r_A=\tfrac14\sqrt{A\log A},\qquad
\chi_A(y)=\chi(y/r_A),
\]
其中 \(\chi\) 光滑径向，在单位球内为一，二倍球外为零，且 \(0\le\chi\le1\)。写 \(E(y)=1/(4\pi|y|)\)。定义
\[
\ell_A=\sum_{i,j}\int_{\mathbb R^3}
 \nabla\partial_i\partial_j E(-y)(1-\chi_A(y))
 W_i(y,-A)W_j(y,-A)\,dy ,
\quad
\mathcal P_{\rm out}=2\int_I A\,P_AW(-A)(0)\cdot\ell_A\,dA .
\tag{1.1}
\]
积分避开对角奇性，远处核 \(O(|y|^{-4})\) 可积。它使用同一父解的实际平方源，所读半径为原高斯半径乘 \(\tfrac14\sqrt{\log A}\)。

则
\[
\boxed{
\left|(\kappa-\lambda)-\mathsf D_{\rm G}-\mathcal P_{\rm out}\right|
\le C_{\kappa,K}\left(\delta+\frac{L}{\log B}\right),\qquad
|\mathcal P_{\rm out}|\le C_{\kappa,K}\frac{L}{\sqrt{\log B}}.
}
\tag{1.2}
\]

## 2. 近处平方源与外部压力估计

以下固定切片 \(A\)，暂省略 \(-A\)，记 \(r=r_A\)。规范压力
\(\pi=\sum_{ij}\mathcal R_i\mathcal R_j(v_i v_j)\)。
因 \(v\) 散度为零，与空间常量 \(a\) 的交叉张量在双散度中消失，故可用实际 \(W_iW_j-a_i a_j\in L^2\) 重写相同规范压力。取
\[
p_{\rm in}=\sum_{ij}\mathcal R_i\mathcal R_j(\chi_A W_i W_j),
\qquad
p_{\rm out}=\pi-p_{\rm in},\qquad
f=(1-\chi_A)W\otimes W .
\]
于是 \(p_{\rm out}\) 是 \(f-a\otimes a\) 的双 Riesz 变换。这里 \(f\) 有界、在 \(B_r\) 为零，减去常张量后属于 \(L^2\)。

**近处项。** \(G_A\ge cA^{-3/2-1/16}\) 于 \(B_{2r}\)。由 \(F\le\kappa\) 得 \(\|W\|_{L^2(B_{2r})}\le C_\kappa A^{9/32}\)，故由 \(L^2\) Fourier 乘子界
\[
\|p_{\rm in}\|_2\le C_{\kappa,K} A^{9/32}.
\tag{2.1}
\]
若 \(U\) 在同一切片散度自由且 \(A P_A|U|^2(0)\le\kappa\)，则加权 Cauchy–Schwarz 给
\[
\left|2A\int\nabla G_A\cdot U\, p_{\rm in}\right|
\le 2A\|\sqrt{G_A}U\|_2\,
       \|\nabla G_A/\sqrt{G_A}\|_\infty\|p_{\rm in}\|_2
\le C_{\kappa,K} A^{-15/32}.
\tag{2.2}
\]
最后用 \(\|\nabla G_A/\sqrt{G_A}\|_\infty\lesssim A^{-5/4}\)。

**外部项。** \(p_{\rm out}\) 在 \(B_r\) 调和，且 \(\nabla p_{\rm out}(0)=\ell_A\)。在 \(B_{r/2}\) 有
\[
|\nabla p_{\rm out}|\le CK^2/r,\qquad
|\nabla^2p_{\rm out}|\le CK^2/r^2 .
\tag{2.3}
\]
为同时核对该核表示和空间尾，对任意 \(s\ge r/2\)，用 \(f\,1_{B_{4s}}\) 的双 Riesz 变换作为近项。它的 \(L^2\) 范数至多 \(CK^2s^{3/2}\)，它在零点的值至多 \(CK^2(1+\log^+(4s/r))\)，因为 \(f=0\) 于 \(B_r\)。原 \(p_{\rm out}\) 与近项之差由 \(-a\otimes a\,1_{B_{4s}}\) 和 \((f-a\otimes a)1_{B_{4s}^c}\) 的压力组成。前者在 \(B_{4s}\) 内为常数，因 Newton 球势在内部是 \(-|y|^2/6\) 加常数。后者在 \(B_{2s}\) 的梯度和 Hessian 分别由 \(CK^2/s\) 和 \(CK^2/s^2\) 控制，直接积分远处核 \(O(|y|^{-4})\)、\(O(|y|^{-5})\) 即得。令 \(s\) 趋于无穷得到 \(B_{r/2}\) 的外源导数表示和 (2.3)。固定 \(s\) 则得到
\[
\|p_{\rm out}-p_{\rm out}(0)\|_{L^2(B_s)}
\le CK^2s^{3/2}(1+\log^+(4s/r)).
\tag{2.4}
\]
全部拆分使用规范 \(L^2\) 压力，仿射项由同一远处流体源计算。

设 \(q(y)=p_{\rm out}(y)-p_{\rm out}(0)-\ell_A\cdot y\)。由 (2.3)，\(|q|\le CK^2 |y|^2/r^2\) 于 \(B_{r/2}\)。因此在这个球内，
\[
2A\|\sqrt{G_A}U\|_2
 \|(\nabla G_A/\sqrt{G_A})q\|_{L^2(B_{r/2})}
\le C_{\kappa,K}A/r^2 .
\]
球外取二倍环 \(s_j\le |y|\le2s_j\)，\(s_j=2^j r/2\)。由 (2.3)–(2.4)，\(\|q\|_{L^2(B_{2s_j})}\le CK^2(1+j+2^j)s_j^{3/2}\)。再用核梯度比
\[
|\nabla G_A|/\sqrt{G_A}\le
 C A^{-5/4}(|y|/\sqrt A)e^{-|y|^2/(8A)} .
\]
配对外部误差由
\(C_{\kappa,K}\sum_{j\ge0}(1+j+2^j)(s_j/\sqrt A)^{5/2}e^{-s_j^2/(8A)}\)
控制。因 \(s_j^2/(8A)=4^j\log A/512\)，分出 \(A^{-1/1024}\) 后，其余二倍环和由 \(C(\log A)^{5/4}\) 控制，所以这部分是 \(O_{\kappa,K}(1/\log A)\)。结合 \(A/r^2=16/\log A\) 可得
\[
-2A\int\nabla G_A\cdot U\,p_{\rm out}
=2A(P_A U)(0)\cdot\ell_A+O_{\kappa,K}(1/\log A).
\tag{2.5}
\]
常项在散度自由配对中消掉，仿射配对由积分分部给出。以上空间积分可先截断再取极限。

## 3. 真实首达间隙与两个后果

父方程给 [v0.38 (3.1)](xi-v038-ah95-original-reading-plateau-dissipation-20261130.md) 的固定点等式。对流项为 \(-A\int\nabla G_A\cdot v\,|W|^2\)。在 \(|y|\le4\sqrt{A\log A}\) 用 \(F\le\kappa\)，外部用 \(|v|+|W|\le K\) 与高斯尾，得到绝对值 \(O_{\kappa,K}(\sqrt{\log A/A})\)。热尺度项的积分介于零和 \(2\kappa\delta\)。用 \(U=W\) 的 (2.2)、(2.5) 即给 (1.2)，其中 \(|P_AW(0)|\le\sqrt{\kappa/A}\)。

**整个高斯耗散消失。** 若 \(\delta,\mathsf D_{\rm G}\to0\) 且 \(B\to\infty\)，(1.2) 强迫
\[
L\gtrsim_{\lambda,\kappa,K}\sqrt{\log B}.
\]
代入 [v0.38 的平台耗散下界](xi-v038-ah95-original-reading-plateau-dissipation-20261130.md) \(D\gtrsim L\sqrt{\log B}\)，得到
\[
\boxed{D\gtrsim_{\lambda,\kappa,K}\log B.}
\tag{3.1}
\]
原物理半径 \(R=\sqrt B/M_n\)，所以单窗支付 \(\mu_u(I_n^{\rm phys})\gtrsim R\log B\)。同一有限耗散父解上的不交窗口族于是要满足 \(\sum R_n\log B_n<\infty\)。

若又有 \(L=o(\log B)\)，则 \(\mathcal P_{\rm out}=\kappa-\lambda+o(1)\)。同时令 \(m=P_A v(0)\)、\(V=A P_A|v-m|^2(0)\)。用 \(U=v-m\) 重复上述估计，它的高斯均值为零，(2.5) 的主项消掉，方差等式给
\[
V(B)-V(B_-)=\mathsf D_{\rm G}+O_{\kappa,K}(\delta+L/\log B)=o(1).
\]
因此这一长度范围的全部间隙进入 Gaussian 均值偏差。这里远场压力的空间线性部分来自全空间正规压力，不是额外加入的坐标加速度。

## 4. 早期 \(D_\infty\) 与原窗的接口

- REC-AH-08A 562–578 行的 AH54 记录了有理阈值子对上的 \(D_\infty=0\) 及 \(O_\infty\) 饱和，文件指纹见 [v0.36 §1](xi-v036-gaussian-variance-endpoint-background-20261129.md)。
- REC-AH-08D 244–252 行的 AH71 用 \(D_R\uparrow D_\infty\) 得每个固定 \(R\) 的端口为零。文件 SHA-256 为 91906f712fd2ba29d79e0e9e9cdf423c17ed27829033698b71d48c0b455376b0。
- 2026-11-28 的读回记录 AH96 §7 明确引用 AH44 的有理阈值有限可加内容。该段可见原文指纹为 dea37e19898809d10429ee44a9b644401b7418541855c06d82fd801da5266d3c。旧读回也提到 AH42 在移动热特征上用 \(D_{n,R}^{mov}=2\int_0^{\delta_n}d_{n,R}^{mov}(\tau)\,d\tau\)。AH130 的恢复卡给 \(0\le D_{n,R}^{mov}\le C\mathfrak d_n\) 一侧界。当前原段仍不能确定移动核、截断与 AH95 固定读点是否覆盖同一父窗口。

对原固定读点，令 \(\tau=1-A/B\)，\(Z(X,\tau)=\sqrt B W(\sqrt B X,-B+B\tau)\)。精确换算是
\[
\mathsf D_{\rm G}
=2\int_0^\delta (1-\tau)\int G_{1-\tau}(X)|\nabla_X Z|^2\,dX\,d\tau .
\tag{4.1}
\]
因此，若早期 \(D_R\) 是此父窗口上截断量的记录极限，移动中心在 \(X\) 中有界、热龄靠近一，且截断随 \(R\) 覆盖每个中心球，则在任意固定 \(X\) 球内两个高斯权可比。固定截断零极限这时蕴含原读点在每个固定球内的高斯耗散趋零。要进一步得到 \(\mathsf D_{\rm G}\to0\)，还需原读点的高斯 Dirichlet 措施在 \(X\) 中一致紧。等价的尾部条件是在 \(S\to\infty\) 后，\(\limsup_n\) 的球外质量趋零。固定截断极限不能交换成这一条件，标量单位质量平移到 \(|X|\to\infty\) 即分开二者。

**只有固定截断趋零时的直接约束。** 如果上述局部绑定已经成立，且 \(B\to\infty,\ L=o(\sqrt{\log B})\)，(1.2) 直接给 \(\mathsf D_{\rm G}\to\kappa-\lambda\)。每个固定 \(X\) 球内耗散趋零，就使全部高斯耗散差逃到这些球之外。由于 \(\mathsf D_{\rm G}(|X|>S)\le C e^{-S^2/4} D\)，再令 \(S\to\infty\) 得 \(D\to\infty\)。这个约束使用真首达平衡，无需先宣布整体高斯耗散趋零。

## 5. 实质进展评估

- **已取得的约束。** 在已绑定的实际 AH 固定读点，整体高斯耗散趋零时，v0.38 的 \((\log B)^{1/4}\) 耗散下界提高到 \(\log B\)。适中的短间隙进一步给出一项有符号的真实远处压力梯度功 (1.1)，可以直接读取原父解核对。绝对宽度更短且仅有固定截断消失时，(1.2) 则定位为出逃的高斯耗散。
- **主线仍缺的内容。** 较早 \(D_\infty\) 到原固定窗局部读数的绑定，及其高斯尾，仍需 AH42／44 的完整核和窗选择。首次奇异是否强迫这类窗口，或其不交物理半径预算是否发散，依旧需要同父选择定理。本轮把较弱耗散分支留下的待检验现象写成原压强积分或高斯耗散尾。
- **证据。** 原记录定向核对与手工解析推导，独立复核、形式核验待做。BRK 云端 NS-01 同父历史本轮未公开。
