# 同一径向速度在两个概率分布上的相反读数

2026-12-26 · NS-01 · [判断](README.md) · [跨时刻费用](switching.md) · [脉冲前段](windows.md) · [局部共存](example.md)

## 1. 原历史的联合增长式

三维全空间、黏性一、无外力、有限能量、光滑轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。固定正时间 \(a\)，先在任意正规前缀上推导，假想有限首次奇异时刻记为 \(T_*\)。令
\[
 d\mu=r\,dr\,dz,\quad {\bf u}=v e_r+ f e_\theta+b e_z,\quad B=v e_r+b e_z,
 \quad \omega=\partial_zv-\partial_rb,\quad U=v/r,\quad F=f^2.
\]
用[原四次式](../joint-quartic-reception-20261225/proof.md) 和[上次角涡量方程](../short-axial-return-20261226/amplification.md)，记
\[
 Y=\int\omega^2d\mu=\|\nabla B\|_2^2,\quad V=\int f^4d\mu,\qquad
 \Phi=\omega/\sqrt Y,\quad W=F/\sqrt V,\quad P=\Phi^2,\quad Q=W^2 .
\]
只在 \(Y,V>0\) 的区间取对数。\(P,Q\) 都相对同一个 \(d\mu\) 归一化。向量梯度取三维全梯度，角度因子已除去，故 \(\|U\|_2^2\le Y\)。令
\[
 K_\omega=\int(|\nabla\Phi|^2+\Phi^2/r^2)d\mu,\quad
 \mathcal A=\int W^2/r^2d\mu,\quad \mathcal D=\int|\nabla W|^2d\mu,
 \quad K=K_\omega+\mathcal A+3\mathcal D/4 .
\]
对 \((\partial_t+B\cdot\nabla-\Delta_3+r^{-2})\omega
       =U\omega+\partial_z(F/r)\) 测试 \(\omega/Y\)，得
\[
 \tfrac12(\log Y)'=\int U P\,d\mu-K_\omega+J,\qquad
 J=-\sqrt{V/Y}\int (W/r)\partial_z\Phi\,d\mu .
\]
这里 \(J\) 专指归一化后的旋流力贡献。另有
\(\tfrac14(\log V)'=-\int UQ\,d\mu-\mathcal A-3\mathcal D/4\)。
写 \(H=\tfrac12\log Y+\tfrac14\log V\)，只使用其增量。相加得
\[
 H'=\int U(P-Q)d\mu-K+J,\qquad
 |J|\le\sqrt{V/Y}\sqrt{\mathcal A K_\omega}.                        \tag{1}
\]
在 \(\{Y\ge V>0\}\) 的任一连续区间 \(I=[s,t]\) 上，
\[
 \boxed{\quad
 \int_I\!\int U(P-Q)d\mu\,du
     =H(t)-H(s)+\int_I(K-J)du
     \ge H(t)-H(s)+\tfrac12\int_I Kdu .
 \quad}                                                            \tag{2}
\]
\(Y,V\) 同量纲。只在上述区间使用吸收，其他地方仍用 (1)。若 \(P=Q\)，则 \(W=|\Phi|\)，且 \(|\Phi|\Phi_z=(\Phi|\Phi|)_z/2\)，故 \(J=0\)。完全重合的时刻精确给出 \(H'=-K\)，无需 \(Y\ge V\)。因此两者不能同时增长。任意接近完全重合却仍然可能在短时间一起增长，见[局部例子](example.md)。

## 2. 抵消发生在哪里

记 \(U_\pm=\max(\pm U,0)\)，对其它实量同样约定。对每个时刻有
\[
 \begin{split}
 \int U(P-Q)d\mu
 &=\int\{U_+(P-Q)_++U_-(Q-P)_+\}\,d\mu\\
 &\quad-\int\{U_+(Q-P)_++U_-(P-Q)_+\}\,d\mu .
 \end{split}                                                       \tag{3}
\]
共同密度 \(\min(P,Q)\) 在两项相加时完全消失。两个方向的反向项都要保留。若 \(U\) 在两种分布看到的区域上为相同常数，因 \(\int(P-Q)=0\)，即使两种分布相距很远也没有净贡献。对任意把 \(P\,d\mu\) 与 \(Q\,d\mu\) 配起来的概率耦合 \(\pi\)，净读数正是
\(\int(U(x)-U(y))\,d\pi(x,y)\)。

还有一个带实际幅度的重叠检验。令
\[
 d^2=\||\Phi|-W\|_2^2=2-2\int|\Phi| W\,d\mu .
\]
由 \(-\Delta_5 U=-\partial_z(\omega/r)\)，以 \(U\) 对物理测度测试得
\[
 \|\nabla U\|_2^2+\int |U(0,z)|^2dz
     =\int(\omega/r)\partial_zU\,d\mu .
\]
轴端正项来自 \(-2r^{-1}\partial_r\)，可先对平滑离轴边界积分并取极限。由此
\(\|\nabla U\|_2\le\sqrt{Y K_\omega}\)。令 \(C_S\) 为物理测度下的三维 Sobolev 常数。用 Hölder 的 \(6,2,3\) 三个指数和 \(\|g\|_3\le\|g\|_2^{1/2}\|g\|_6^{1/2}\)，有
\[
 \left|\int U(P-Q)d\mu\right|
 \le C_0\sqrt Y\,d K^{3/4},\qquad
 C_0=C_S^{3/2}\big[1+(4/3)^{1/4}\big].
\]
用 \(ax^{3/4}\le x/4+27a^4/4\) 得到
\[
 \boxed{\quad
 H(t)-H(s)+\tfrac14\int_I Kdu
 \le \tfrac{27}4 C_0^4\int_I Y^2 d^4du,\qquad Y\ge V>0 \text{ 于 } I .
 \quad}                                                            \tag{4}
\]
该式判别的是随角涡量大小加权后的分布差。只有 \(d\to0\) 不够，动能也未给出 \(\int Y^2\) 有限。

## 3. 保留原问题的其他分支

也可取 \(\widehat H=\tfrac12\log\max(Y,V)+\tfrac14\log V\)。在 \(Y>V\) 用 (1)，在 \(Y\le V\) 几乎处处为 \(3(\tfrac14\log V)'\)。相等集上两导数几乎处处相同。这样在 \(V>0\) 时跨过 \(Y=0\) 也不会产生跳跃。假想奇异的原必要报告只给
\(\widehat H(T)-\widehat H(a)\ge(3/8-o(1))S\)，其中 \(S=\log((T_*-a)/(T_*-T))\)，由 \(\widehat H\ge\tfrac34\log V\) 得到。不能擅自把全部增长分给 \(Y>V\) 的区间。

本稿的重叠对象是角涡量平方和旋流四次的归一化密度。早先的[实际重叠演化](../radial-stretch/historical_sources/extracted/source/NS_OVERLAP_EVOLUTION.md) 读的是 \(f\,\partial_z U\) 的平方，[同半径反向功](../full-peak-drop-20261226/overlap.md) 对原四次项按轴向先相减。它们的支付记录没有在本稿再次扣除。
