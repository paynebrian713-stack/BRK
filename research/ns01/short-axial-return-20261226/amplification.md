# 弱旋流力区间能把入口涡量放大多少

2026-12-26 · NS-01 · [判断](README.md) · [初步回推](precursor.md) · [尺度应用](pulses.md)

## 1. 局部命题

仍在[同一真实解](pairing.md) 上，令 \(Y=\|\omega\|_{2,\mu}^2\)。在任意正规区间 \([s,t]\) 上记
\[
 R=t-s,\qquad M=\sqrt R\,Y(s),\qquad
 P=\sqrt R\int_s^t V\mathcal A\,du .
\]
存在与所取区间和父解无关的常数 \(K\ge1\)，令 \(D(M)=K(1+M)^{3/2}\)。则
\[
 \boxed{\qquad
 P\le e^{-D(M)}
   \quad\Longrightarrow\quad
 \sqrt R\sup_{s\le u\le t}Y(u)\le e^{D(M)} .
 \qquad}                                                          \tag{25}
\]
常数尚未数值标定。证明只用给定解上的线性分解，无须假定另有一条可跟随的无旋流解。这里的 \(P\) 是旋流离心力的时间平方积分乘上缩放因子，与短段功 \(P_L\) 不同。

## 2. 在同一漂移中选取入口

按 \({\bf u}'(x,\xi)=\sqrt R\,{\bf u}(\sqrt R x,s+R\xi)\) 缩放到 \([0,1]\)。新 \(Y(0)=M\)，新 \(\int_0^1 V\mathcal A=P\)。以下省略撇号。设 \(P\le1,\ m=1+M\)。[式 (17) 的测试](precursor.md) 吸收系数稍作调整，保留耗散，得到
\[
 Y'+c\|\Delta B\|_2^2\le C Y^3+C V\mathcal A .
\]
取 \(\delta=c_0m^{-2}\le1/4\)，\(c_0>0\) 为充分小的通用常数。连续性给
\[
 \sup_{[0,\delta]}Y+\int_0^\delta\|\Delta B\|_2^2du\le C_1 m .
\]
具体取 \(A\ge 2(1+C)\)，在 \(Y\le 2Am\) 的区间上，三次项的积分至多 \(8CA^3c_0m\)。取 \(8CA^3c_0\le A/2\)，整段上界严格小于 \(2Am\)。

由于 \(\|\Delta B\|_2^2=\|\nabla(\omega e_\theta)\|_2^2\ge\|G\|_2^2\)，存在 \(u_0\in[\delta/2,\delta]\) 使
\[
                     \|G(u_0)\|_{2,\mu}\le C_2 m^{3/2}.
\]
这里圆周导数给出了 \(\omega/r\)，没有使用一般二维 Hardy 不等式。

在 \([u_0,1]\) 分解 \(G=G_0+G_1\)。\(G_0\) 用入口 \(G(u_0)\) 且无源，\(G_1\) 零入口、源 \(\partial_z J\)。两者用完全相同的真实 \(B\)，满足 \((\partial_u+B\cdot\nabla-\Delta_5)G_i\) 等于各自的源。令 \(w_i=rG_i,\ U_i=-\mathcal U G_i\)，因此 \(v/r=U_0+U_1\)。[上游输运估计](../meridional-pressure-20261226/transport.md) 保证每个正规前缀上的加权平方可积性，未要求其上界独立于前缀。

对入口，只要 \(\int\|U_0\|_\infty\)。由[原物理热界](../meridional-pressure-20261226/axial.md) 的平方收缩和从 \(p=4\) 起的迭代，令 \(\tau=u-u_0>0\)，
\[
 \|G_0(u)\|_2\le\|G(u_0)\|_2,\qquad
 \|G_0(u)\|_\infty\le C\tau^{-3/4}\|G(u_0)\|_2 .
\]
在上游 (25) 的三维 \(1/d^2\) 核中用 \(\sqrt\tau\) 分内外。内部用上确界，外部用平方范数，故
\[
 \|U_0(u)\|_\infty\le C \tau^{-1/4}\|G(u_0)\|_2,\qquad
                 \int_{u_0}^1\|U_0\|_\infty du\le C_3 m^{3/2}.   \tag{26}
\]
这一界对实际漂移大小没有额外依赖。

## 3. 新生涡量怎样进入自身和总场的伸展

令 \(Y_1=\|w_1\|_2^2\)，\(Z(w)=\|\nabla w\|_2^2+\|w/r\|_2^2\)。对 \(w=w_1\) 及 \(w=\omega\)，方程均为
\[
 (\partial_u+B\cdot\nabla-\Delta_3+r^{-2})w
            =(U_0+U_1)w+\partial_z(F/r).
\]
\(w_1\) 的入口为零。由轴对称反演，\(rU_1\) 是无散子午场 \(B_1\) 的径向分量，\(\operatorname{curl}B_1=w_1e_\theta\)。具体可对无散向量 \(w_1e_\theta\) 作三维 \(\operatorname{curl}(-\Delta_3)^{-1}\)，其梯度平方范数为 \(Y_1\)。径向分量由
\((-\Delta_3+r^{-2})(rg)=r(-\Delta_5)g\) 及 \(-\partial_z w_1\) 给出。先对光滑截断的角涡量用此式，在齐次一阶 Sobolev 空间按平方范数逼近，径向分量除以 \(r\) 的平方范数由角导数控制。故
\[
 \int |U_1|w^2d\mu
 \le \|rU_1\|_6\|w\|_3\|w/r\|_2
 \le C Y_1^{1/2}\|w\|_2^{1/2} Z(w)^{3/4}
 \le\tfrac14 Z(w)+C Y_1^2\|w\|_2^2.
\]
对力项轴向分部积分，用 \(\|F/r\|_2^2=V\mathcal A\)，可再花 \(Z(w)/4\)。两条平方估计因此有共同系数
\[
 y'\le C_4(\|U_0\|_\infty+Y_1^2)y+C_4 V\mathcal A,\qquad
                             y=Y_1\ \text{或}\ Y.                 \tag{27}
\]
特别地，三次增长的系数可以只依赖新生涡量。入口对它们的作用已由 (26) 计入。

在 \(Y_1\le1\) 的区间上，(27) 与零入口给
\[
 Y_1(u)\le C_4 P\exp\{C_4(C_3m^{3/2}+1)\}.
\]
当 \(P\le e^{-K m^{3/2}}\)，取 \(K\) 充分大，右侧小于 \(1/2\)。由连续性上界延伸到 1。对总场用同一式得到
\[
 \sup_{[u_0,1]}Y\le(C_1m+C_4P)\exp\{C_4(C_3m^{3/2}+1)\}.
\]
增大统一的 \(K\)，连同早段界并缩回即得 (25)。

## 4. 反推任一较早切片

若 [式 (16)](precursor.md) 成立且 \(R>L\)，在 \([t-R,t]\) 应用 (25)。约定 \(P=0\) 时 \(\log(1/P)=+\infty\)。记 \([x]_+=\max(x,0)\)。则
\[
 \boxed{\quad
 1+\sqrt R\,Y(t-R)
 \ \ge\
 \left[\frac1K\min\left\{\log(1/P),\
                       \log(c_\epsilon\sqrt{R/L})\right\}\right]_+^{2/3}.
 \quad}                                                          \tag{28}
\]
因为若 (25) 的前件失败，则 \(\log(1/P)<D(M)\)。若成立，则峰值上界与 (16) 给第二个对数不超过 \(D(M)\)。不需要同时假定两项都小。

故当 \(R/L\to\infty\) 且 \(\sqrt R\int_{t-R}^t V\mathcal A\to0\)，仍要以固定比例的子午正功承接短段，就必须有 \(\sqrt R\,Y(t-R)\to\infty\)。这把[式 (18)](precursor.md) 的固定倍数下界加强到无界倍数。它只对满足这两个尺度条件且确实有子午正功的历史成立。
