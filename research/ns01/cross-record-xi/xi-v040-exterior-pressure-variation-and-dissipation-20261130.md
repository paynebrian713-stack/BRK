# Ξ v0.40 短首达窗的远压变化与外部耗散

2026-11-30（Asia/Shanghai）。NS-01，推导基准 d99b322629c925e49939c2122071b6d90dffe2ed，整合基准 a5e0650e11f6a1a2b38b0f52fc0dbd90ffcd893a。接续 [Ξ v0.39 的真实远压读数](xi-v039-gaussian-dissipation-tail-and-exterior-pressure-20261130.md)、[Ξ v0.38 的 AH95 原定义](xi-v038-ah95-original-reading-plateau-dissipation-20261130.md)。

在原首达上界之下，若短窗的整体高斯耗散与固定阈值差有确定偏离，远场压强梯度必须在相邻的一段时间内变化。把这种变化写成同一原解的应力矩演化，可得扩大窗口上的外部耗散下界。另给出短窗上同锚有界速度移动与固定高斯读点的比较。

## 1. 实际窗口和结论

沿用原 KNSS 归一化与固定原点，\(v=v_n\)，\(a=a_n\)、\(W=v-a\)，\(|a|=1\)，\(a\) 对每条记录恒定。取全空间正规有限能量、黏性一的无外力父解，原记录过去界给 \(\|v\|_\infty+\|W\|_\infty\le K\)。以下 \(A=-s\) 是向后热龄，所有切片取在 \(s=-A\)。

设 \(F(A)=A P_A|W|^2(0)\)，固定 \(0<\lambda<\kappa\)。记上阈值真实首达 \(B\)，下阈值首达 \(B_-=B-L\)，间隙 \(I=[B_-,B]\)，\(F(B_-)=\lambda,F(B)=\kappa\)。取原首达上界 \(F(A)\le\kappa\) 于整个过去读龄 \(0<A\le B\)，尤其包括较小 \(A\) 一侧的相邻区间。设
\[
\Delta=\kappa-\lambda,\qquad
\mathsf D_{\rm G}=2\int_I A P_A|\nabla v|^2(0)\,dA,\qquad
B\to\infty,\quad L=o(\log B).
\]
取固定于单条记录的半径 \(r=\tfrac18\sqrt{B\log B}\) 和光滑径向截断 \(\chi(y/r)\)（单位球内为一，二倍球外为零）。用同一母解定义
\[
D_{\rm ext}(J)=\frac1{\sqrt B}\int_J\int_{|y|\ge r}|\nabla v(y,-A)|^2\,dy\,dA .
\]

**定理。** 对任意固定 \(\eta>0\)，若一列窗口满足 \(\lvert\Delta-\mathsf D_{\rm G}\rvert\ge\eta\)，则存在 \(C_*>0,\ c>0\)，只依赖 \(\lambda,\kappa,K,\eta\) 和固定截断，使
\[
J=[B_--C_*L,B],\qquad L\ge c\sqrt{\log B},
\qquad
\boxed{\quad D_{\rm ext}(J)\ge c\,\frac{B(\log B)^{5/2}}{L^3}.\quad}
\tag{1.1}
\]
特别地，若 \(\mathsf D_{\rm G}\to0\) 且 \(L\asymp\sqrt{\log B}\)，需要 \(D_{\rm ext}(J)\gtrsim B\log B\)。v0.39 在原间隙上给的是 \(D(I)\gtrsim\log B\)。两次耗散读数的区域与时间范围见各自定义。

## 2. 首达上界迫使实际远压随时间变化

记
\[
m(A)=P_Av(-A)(0),\qquad z(A)=\sqrt B\,(m(A)-a),\qquad
V(A)=A P_A|v-m(A)|^2(0).
\]
在 \(A\in[B/2,B]\)，原首达上界给 \(|z(A)|\le\sqrt{2\kappa}\)。[v0.39 §3](xi-v039-gaussian-dissipation-tail-and-exterior-pressure-20261130.md) 的方差估计在此窗给
\[
V(B)-V(B_-)=\mathsf D_{\rm G}+O_{\kappa,K}(L/B+L/\log B).
\]
其估计来自高斯零均值的 \(v-m\) 与规范压力的配对，所以保留了任意大小的 \(\mathsf D_{\rm G}\)。因 \(F=V+A|m-a|^2\)，
\[
|z(B)|^2-|z(B_-)|^2=\Delta-\mathsf D_{\rm G}+o(1).
\tag{2.1}
\]
于是沿定理指定的序列，\(|z(B)-z(B_-)|\ge d\) 对某个 \(d=d_{\kappa,\eta}>0\) 一致成立。此外，[v0.39 (1.2)](xi-v039-gaussian-dissipation-tail-and-exterior-pressure-20261130.md) 已给 \(\lvert\Delta-\mathsf D_{\rm G}\rvert\le C_{\kappa,K}(L/B+L/\sqrt{\log B})\)，故 \(L\ge c\sqrt{\log B}\)。

设 \(E(y)=1/(4\pi|y|)\)。这次整个 \(J\) 使用固定的外部核
\[
\Psi^k_{ij}(y)=(1-\chi(y/r))\,(\partial_k\partial_i\partial_j E)(-y),
\qquad
\ell_k(A)=\sum_{ij}\int \Psi^k_{ij}(y)\,W_i(y,-A)W_j(y,-A)\,dy .
\tag{2.2}
\]
所以 \(\ell\) 的时间变化来自实际平方源。与 [v0.39 §2](xi-v039-gaussian-dissipation-tail-and-exterior-pressure-20261130.md) 一样，它是规范压力外部项在零点的梯度。

对 \(A\in[B/2,B]\)，向后热龄使热方程两项抵消，
\[
m'(A)=P_A\bigl[(v\cdot\nabla)v+\nabla\pi\bigr](0).
\]
对流项可用 \(-\int \nabla G_A\cdot v\,W\)（逐分量）及 \(P_A|W|^2\le\kappa/A\) 界为 \(C_{\kappa,K}/A\)。为估计压力均值，\(G_A\gtrsim B^{-3/2-1/32}\) 于 \(B_{2r}\)，故
\(\|p_{\rm in}\|_2\le C_{\kappa,K}B^{17/64}\)，乘 \(\|\nabla G_A\|_2\lesssim B^{-5/4}\) 给 \(O_{\kappa,K}(B^{-63/64})\)。外部压力在 \(B_{r/2}\) 上减去其常项和 \(\ell(A)\cdot y\)，余项至多 \(CK^2|y|^2/r^2\)。与 \(\nabla G_A\) 积分，近处给 \(C\sqrt A/r^2\)，外部用 v0.39 (2.4) 与高斯尾给 \(o((\sqrt B\log B)^{-1})\)。这里固定 \(r\asymp\sqrt{B\log B}\)、\(A\asymp B\)，同一高斯加权环和适用。于是
\[
\boxed{\ \left|z'(A)-\sqrt B\,\ell(A)\right|\le C_{\kappa,K}/\log B
       \quad(A\in[B/2,B]).\ }
\tag{2.3}
\]

令 \(e=(z(B)-z(B_-))/|z(B)-z(B_-)|\)，\(\theta(A)=e\cdot\sqrt B\,\ell(A)\)。由 (2.3)、(2.1) 和 \(L=o(\log B)\)，\(I\) 上 \(\theta\) 的平均至少 \(d/(2L)\)。在 \(J_-=[B_--C_*L,B_-]\) 上，\(z\) 的两端有一致界，而 \(C_*L/\log B=o(1)\)。故 \(J_-\) 上 \(\theta\) 的平均至多 \((2\sqrt{2\kappa}+1)/(C_*L)\)。取 \(C_*\) 使后者至多 \(d/(4L)\)。整段 \(J=I\cup J_-\) 属于 \([B/2,B]\)。比较实际相邻两区间的平均得到
\[
\boxed{\quad
\operatorname{Var}_{J}(\ell)\ge d/(4\sqrt B\,L).
\quad}
\tag{2.4}
\]
这里的变差也可由两个相隔 \(O(L)\) 的实时间切片之间的压力差来检验。

## 3. 用原应力方程支付远压变化

令 \(q(A)=\|\nabla v(-A)\|_{L^2(|y|\ge r)}\)。对任意 \(\Psi^k_{ij}\) 写实际应力演化。在正向时间 \(s=-A\) 下，
\[
\begin{split}
(\partial_s+v\cdot\nabla-\Delta)(W_iW_j)
={}&-2\,\nabla v_i\cdot\nabla v_j\\
&-W_i\partial_j\pi-W_j\partial_i\pi .
\end{split}
\tag{3.1}
\]
截止核满足 \(\|\nabla\Psi\|_1\lesssim r^{-2}\)、\(\|\Delta\Psi\|_1\lesssim r^{-3}\)、\(\|\Psi\|_\infty\lesssim r^{-4}\)，支撑包含在 \(\{|y|\ge r\}\) 中。因此对流与黏性传输总量每单位时间至多 \(C_Kr^{-2}\)，显式梯度平方项至多 \(Cr^{-4}q(A)^2\)。

压力应变项要把导数移到 \(\Psi W_i\) 上。对任意 \(s_*>0\)，将规范压力的平方源 \(v\otimes v\) 在 \(B_{2s_*}\) 截分。近源的 \(L^2\) 压力至多 \(CK^2s_*^{3/2}\)，外源在 \(B_{s_*}\) 中的梯度至多 \(CK^2/s_*\)。因此
\(\|\pi-(\pi)_{B_{s_*}}\|_{L^2(B_{s_*})}\le CK^2s_*^{3/2}\)。
逐个二倍球比较均值，取 \(c_A=(\pi)_{B_r}\)，得到
\(\|\pi-c_A\|_{L^2(B_{2^{j+1}r})}\le CK^2(1+j)(2^jr)^{3/2}\)。
与 \(\Psi=O(|y|^{-4})\)、\(\nabla\Psi=O(|y|^{-5})\) 配对可得
\[
\|\Psi(\pi-c_A)\|_2\lesssim_K r^{-5/2},\qquad
\|(\nabla\Psi)(\pi-c_A)\|_1\lesssim_K r^{-2}.
\]
常压力在完整积分分部中消掉。所有式子可先用空间大球截断再取极限，上述环估计保证边界误差消失。所得分布导数由时间可积量控制，故 \(\ell\) 绝对连续且
\[
|\ell'(A)|\le C_K\left(r^{-2}+r^{-4}q(A)^2+r^{-5/2}q(A)\right)
\tag{3.2}
\]
几乎处处成立。最后一项只读外部的梯度。

在 \(J\) 积分，令 \(E_{\rm ext}=D_{\rm ext}(J)\)。由 \(\int_J q^2=\sqrt B\,E_{\rm ext}\)、\(|J|=(1+C_*)L\) 和 (2.4)，
\[
1\lesssim_{\kappa,K,\eta}
\frac{L^2}{\sqrt B\log B}
+\frac{L E_{\rm ext}}{B(\log B)^2}
+\frac{L^{3/2}\sqrt{E_{\rm ext}}}{\sqrt B(\log B)^{5/4}} .
\tag{3.3}
\]
第一项趋零。其余两项之一有统一正下界，故
\[
E_{\rm ext}\gtrsim
\min\left\{\frac{B(\log B)^2}{L},\ \frac{B(\log B)^{5/2}}{L^3}\right\}.
\]
因 \(L\gtrsim\sqrt{\log B}\)，充分大时第二项为最小值，给 (1.1)。

在原父解物理坐标，\(R=\sqrt B/M_n\)、\(r/M_n=\tfrac18 R\sqrt{\log B}\)。定理要求扩大窗 \(J_{\rm phys}\) 上此半径外的物理耗散至少
\[
c R\,\frac{B(\log B)^{5/2}}{L^3}.
\tag{3.4}
\]
若已知这列同父扩大窗趋向首次奇异时刻，有限父耗散的绝对连续性迫使 (3.4) 的尺度下界趋零。若扩大窗两两不交，还可把 (3.4) 对这一族求和。原 \(I_{\rm phys}\) 的不交性本身只适用于原窗。

## 4. 同锚移动读点可作的比较

AH78 的恢复件给 \(d h/d\sigma=\sqrt A\,d_*\) 和 \(\beta=d_*/\sqrt A\)（REC-AH-08E 298–321 行）。AH59 的对数热龄满足 \(dA/d\sigma=-A\)（REC-AH-08B 312–340 行）。两者给 \(d h/dA=-\beta\) 于同一第一层特征。若实际采用 AH90 的有界 admissible \(\beta\)，并在同一 \(I\) 上从原点出发，则 \(\sup_I |h|\le C L\)。如果移动零点或窗口来自另一条出现记录，需先建立同锚与同窗。

这个条件足以比较同一窗口上未截断的两个 Dirichlet 读数，令 \(\mathsf D_{\rm G}^h=2\int_I A\int G_A(y-h(A))|\nabla v|^2\)。在 \(|y|\le16\sqrt{B\log B}\)，高斯权之比处在 \(e^{\pm\varepsilon_B}\)，其中
\(\varepsilon_B\lesssim L\sqrt{\log B/B}+L^2/B\to0\)。
在较远处，对趋向正时刻 \(T_*\) 的 KNSS 原记录可用统一 \(\|\nabla v\|_\infty\) 界。理由是 v0.38 的平台体积也给 \(B^{3/2}(\log B)^{3/2}\lesssim M_n\|u\|_{L^\infty_t L^2_x}^2\)。读取年龄 \(B/M_n^2\to0\)，窗口前至少有统一长度的归一化有界 mild 历史，使用 [KNSS §4，命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf) 即得所需导数界。于是半径 \(16\sqrt{B\log B}\) 外两个高斯耗散读数均为 \(o(1)\)。结合 v0.39 的 \(\mathsf D_{\rm G}\lesssim1+L/\sqrt{\log B}\)，
\[
\mathsf D_{\rm G}^h=\mathsf D_{\rm G}+o(1)\qquad(L=o(\log B)).
\tag{4.1}
\]
空间常背景的扣除不改梯度。比较 (4.1) 使用同一父窗的原年龄核，早期 AH42／44 仍须核对完整移动核与原点。若只知每个固定截断趋零，仍需尾部条件来取得整体趋零。在上述比较条件下，若整体读数接近 \(\Delta\) 而固定截断趋零，耗散位于各固定平衡半径之外，且受半径 \(O(\sqrt{\log B})\) 的高斯尾界限制。

## 5. 实质进展评估

- **远压机制新增的限制。** v0.39 只要求一个远处压力的积分贡献。原首达上界现迫使该压力矩在时间上变化，(3.1)–(3.3) 把变化落实成外部真实耗散。对于最短的压力承担分支，扩大窗的归一化外部耗散至少 \(B\log B\)。这是同父 PDE 预算约束。
- **余下的两种读数。** 短窗若观测到 \(\mathsf D_{\rm G}\) 与 \(\Delta\) 有固定偏离，要检验同父外部耗散是否满足 (3.4)。若只有固定截断趋零且外部耗散预算排除该偏离，则整体高斯耗散应趋向 \(\Delta\)，还需处理其空间尾。已完成有界速度、同锚同窗的移动读点比较，AH42／44 的实际种类及首次奇异选窗仍待绑定。
- **证据。** 对 AH78／59 的坐标换算和 KNSS 原文作了定向核对。数学结果为手工解析推导，独立复核及形式核验待做。BRK 云端 NS-01 同父历史本轮仍未公开。
