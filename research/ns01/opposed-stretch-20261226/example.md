# 两个分布任意接近时，两个量仍能在真实短段上一起增长

2026-12-26 · NS-01 · [判断](README.md) · [联合式](joint.md) · [重复检验](windows.md)

**局部命题。** 对任意 \(\varepsilon>0\)，存在光滑紧支撑、无散、轴对称初值和它产生的一段无外力黏性一的正规 NS 解，使全段有
\[
 Y>V>0,\qquad \||\Phi|-W\|_2<\varepsilon,\qquad Y'>0,\qquad V'>0 .
\]
\(Y,V,\Phi,W\) 定义见[联合式](joint.md)。短段长度可依赖 \(\varepsilon\)。没有构造反复出现的历史。

## 1. 角涡量的正伸展

取非零非负 \(p\in C_c^\infty((1,2))\)，\(\eta\in C_c^\infty((0,1))\) 亦非零非负。令 \(1\le\lambda<2\)，
\[
 h_\lambda(z)=\eta(z)-\lambda\eta(\lambda(z-2)),\qquad
 g_\lambda(z)=\int_{-\infty}^z h_\lambda(y)dy .
\]
两峰不交，积分相消，故 \(g_\lambda\) 光滑紧支撑。以下略去下标。取
\[
 v_0=-rp h,\qquad b_0=(2p+rp')g,\quad U_0=-p h,\qquad
 \omega_0=-r(p h'+qg),\qquad q=p''+3p'/r .
\]
直接求导得 \(r^{-1}\partial_r(rv_0)+\partial_z b_0=0\) 和 \(\omega_0=\partial_z v_0-\partial_r b_0\)。设
\(A=\int r^3p^3dr,\ B_*=\int r^3p(p')^2dr\)。由分部积分
\[
 \int r^3p^2 q\,dr=-2B_*,\quad
 \int hg h'dz=-\tfrac12\int h^3dz,\quad \int hg^2dz=0.
\]
因此
\[
 \begin{split}
 S_\lambda=\int U_0\omega_0^2d\mu
   &=-A\int h(h')^2dz-2B_*\int h^3dz\\
   &=A(\lambda^4-1)\int\eta(\eta')^2dz
            +2B_*(\lambda^2-1)\int\eta^3dz .
 \end{split}
\]
当 \(\lambda>1\) 时严格为正，且当 \(\lambda\downarrow1\) 时趋零。\(Y_0=\int\omega_0^2d\mu\) 连续，在 \(\lambda=1\) 也非零，因为该非零紧支撑无散速度场不可能旋度恒为零。故 \(\int U_0 P\,d\mu=S_\lambda/Y_0\to0^+\)，其中 \(P=\omega_0^2/Y_0\)。

## 2. 在原分布附近选一个真正的旋流

在第一峰内固定紧集，使 \(U_0\le-c<0\)，可对所有 \(\lambda\) 使用同一小开球。取球内一份光滑概率密度 \(q_-\)。先取 \(0<\delta<1\) 使 \(\sqrt{2\delta}<\varepsilon/3\)。令 \(Q_0=(1-\delta)P+\delta q_-\)，则
\[
 \|\sqrt P-\sqrt{Q_0}\|_2^2\le\|P-Q_0\|_1\le2\delta .
\]
再取 \(\lambda>1\) 充分接近 1，得 \(\int U_0Q_0d\mu<-\delta c/2\)。\(Q_0^{1/4}\) 未必光滑。在离轴紧区域上用光滑紧支撑函数按 \(L^4(d\mu)\) 逼近它并归一化，得到 \(f_0\) 使 \(\int f_0^4d\mu=1\)，\(Q=f_0^4\) 仍满足
\(\int U_0Qd\mu<0,\ \|\sqrt P-\sqrt Q\|_2<\varepsilon\)。这用到了四次幂的 \(L^1\) 收敛和 \(U_0\) 有界。

取初值为 \(C(v_0e_r+b_0e_z)+f_0e_\theta\)，\(C>0\)。改变 \(C\) 不改变两种归一化分布。由[两个真实增长式](joint.md)，初始时
\[
 \tfrac12Y'=C^3 S_\lambda-C^2\int(|\nabla\omega_0|^2+\omega_0^2/r^2)d\mu
              -C\int(f_0^2/r)\partial_z\omega_0\,d\mu ,
 \qquad
 \tfrac14 V'/V=-C\int U_0Q\,d\mu-\mathcal A-3\mathcal D/4 .
\]
故 \(C\) 足够大时 \(Y>V\)，两个导数均严格正。若要统一限制初始动能，用 NS 缩放 \({\bf u}_b(x,t)=b{\bf u}(bx,b^2t)\)。初始动能除以 \(b\)，\(Y,V\) 同乘 \(b\)，分布距离和导数符号不变，时间长度也随之除以 \(b^2\)。

## 3. 从初值到同一条局部历史

可直接在 \(C([0,T];H^5(\mathbb R^3))\) 中对
\[
 {\bf u}(t)=e^{t\Delta}{\bf u}_0-\int_0^t
 e^{(t-s)\Delta}\mathbb P\operatorname{div}({\bf u}\otimes{\bf u})(s)ds
\]
作压缩映射。由 \(H^5\) 的乘法界和 \(\|\nabla e^{t\Delta}\|_{H^5\to H^5}\le C't^{-1/2}\)，双线性项范数至多为 \(C''\sqrt T\) 乘两因子范数。取球半径 \(2\|{\bf u}_0\|_{H^5}\) 并缩短 \(T\) 即可。解唯一、无散，旋转不变性给轴对称，方程给 \(\partial_t{\bf u}\in C_t H^3\)，正时刻由热演化光滑化。

\(Y,V\) 及其一阶时间导数连续。例如直接取角涡量、角速度分量在物理空间的 \(L^2,L^4\) 范数，用 \(\operatorname{curl}{\bf u}\in C_t^1 H^2\) 和 \({\bf u}\in C_t^1 H^3\) 即可，轴线为零测。归一化后的距离连续。初始严格不等式因此在同一非零时间段内成立，可只取其正时刻部分。

**意义。** 完全重合时有严格的联合损失。放宽成任意小但固定的距离，若不控制速度幅度，连局部共同增长也无法排除。例子不保证统一持续时间、固定的累计增长或无穷多次切换。
