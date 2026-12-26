# 旧轴向格的边界值能否覆盖中间时段的接收

2026-12-26 · NS-01 · [基准 039f160](https://github.com/paynebrian713-stack/BRK/commit/039f1607a3bc44dfeceae4c152d04fc15c780f7c) · [概要](README.md) · [两次访问](visits.md) · [共同时间划分](clock.md) · [原功预算](budget.md) · [复算](check.py)

AI 探索性解析候选，连续论证及上游前件待独立复核。[上轮同半径分账](../full-peak-drop-20261226/overlap.md) 留下了缺额 \(\Omega\)。本稿先给不借助任何其他时刻的比较。即使中间时段没有正余额，原空间格两端仍有值，原积分中还保留了一份轴向梯度。它们能控制整格上的真实四次质量。

## 1. 固定前提与旧账本

沿用[上稿原功范围](../full-peak-drop-20261226/budget.md) 及[原外带配对](../intermediate-ring-bound-20261225/proof.md)。全空间黏性一、无外力、轴对称有旋流的光滑有限能量 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设有限首次奇异时刻 \(T_*\)，取 \(0<a<T<T_*\) 的同一报告列。记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad U=u^r/r,\quad f=u^\theta,\quad\Gamma=rf,\quad V=\int f^4d\mu>0,
 \quad W=f^2/\sqrt V,\quad \Pi=W^2,\\
 S=\log\frac{T_*-a}{T_*-T},\quad \mathcal N(T)=\tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\\
 G_r=\int_a^T\|\partial_rW\|_2^2dt,\quad G_z=\int_a^T\|\partial_zW\|_2^2dt,\quad
 \mathcal G=G_r+G_z,\qquad B=S+\mathcal G,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad Z=1+\int_a^T M(t)^2dt,\quad
        \kappa=B/(B+Z)\to0.
 \end{gathered}
\]
保留固定外带至少 \(d_0 B\)、移去近处标签损失至少 \(\beta B\)、原好配对极小接收档及[预算稿 §1](budget.md) 的涡量门。它们是附加条件，未从首次奇异推出。

只在本稿和[访问稿](visits.md) 中区分以下长度。原时间段 \(J_l\) 起点速度尺度为 \(M_l\)，段内 \(\|u(t)\|_\infty\le2M_l\)。旧空间格使用 \(\mathscr R_l=1/(M_l\sqrt\kappa)\)。\(R\) 另指二进接收档 \(R\le r<2R\)。由[原配对 (1)–(2)](../intermediate-ring-bound-20261225/proof.md)，每一实际接收时刻，包括两次访问之间，都有
\[
                     0<c_1\le\kappa rM_l\le C_1 .               \tag{1}
\]
这只用原配对距离有界及两端的外带条件，不把访问时刻的同格正余额沿时间外推。

固定 \(t,r\)，相对于 \(dz\) 记
\[
 i=\int U_-\Pi\,dz,\quad o=\int U_+\Pi\,dz,\quad
                 N=\int\Pi\,dz,\qquad U_\pm=(\pm U)_+.
\]
按[同格稿 (4)–(9)](../signed-low-rate-cells-20261225/proof.md) 的原固定平移和格 \(j=[z_{j,-},z_{j,+}]\) 及[上稿 (1)–(4)](../full-peak-drop-20261226/overlap.md)，
\[
 \begin{split}
 L_*&=\int(g\Pi/r^2-\tfrac14|\partial_zW|^2)dz,\\
 B_{\rm vol}&=\sum_j\left(\int_{H_j}q\Pi\,dz+\sum_{I\subset j}[\Delta_I]_+\right),\\
 B_\partial&=\tfrac1{4r}\sum_j(\Pi(z_{j,-})+\Pi(z_{j,+})),\qquad
 B_*=B_{\rm vol}+B_\partial,\quad \sigma_*=\min(o,B_*-L_*),\\
 C_*&=i-o+\sigma_*=\min(i,B_*+i-o-L_*) .
 \end{split}                                                     \tag{2}
\]
\(g,q,H_j,I,\Delta_I\) 都是旧同格量，用删除前的区间。\(B_\partial\) 是旧同格上界里已计入的两端绝对上界。\(g\le rv-1/2,\ v\le-u^r\)，故
\[
 i-o-L_*\ge N/(2r^2)+\tfrac14\int|\partial_z W|^2dz,\qquad
                      0\le C_*\le i .
\]

原核前的投影密度 \(m_{t,R,k}=\sqrt V\,\Pi\,\theta_{t,R,k}\)，\(k\) 为原时间格，\(\theta\) 含原非负选择、覆盖和相对权，零点取零。沿用[上稿细格](../full-peak-drop-20261226/returns.md) 的稠密族 \(\mathcal E\) 和[原逐点常数](../full-peak-drop-20261226/overlap.md) \(C_m\)。记
\[
 a_*(t,r)=\frac{1}{C_m\kappa}
   \sum_{(R,I)\in\mathcal E}\mathbf1_{I\cap\mathcal J_R}(t)
           \sum_k\int R^2 |m_{t,R,k}(r,z)|^2 dz,\qquad
             \omega_*=(a_*-C_*)_+ .
\]
此处 \(I\) 为细时间格。快接收及环量上界给 \(0\le a_*\le i\)。原缺额为 \(\Omega=\int\omega_*\,r\,dr\,dt\)，还未作未来最小值删除。

## 2. 逐格配方

每个旧轴向格的长度
\[
             L_c=\min(L_0(t),D_0\mathscr R_l^2/r)
                    \le D_0/(\kappa M_l^2 r)
\]
由[原同格稿 (5)](../signed-low-rate-cells-20261225/proof.md) 确定。\(D_0\) 为原来选定的大常数，不能为改进本式而另行缩小。在一个格内令
\[
 y_j(z)=\frac{2(z-z_{j,-})/L_c-1}{r}.
\]
这是用于配方的线性函数，不改变原同格接触集的辅助函数。将交叉项按 \(z\) 积分即得
\[
 \begin{split}
 \int_j|\partial_zW|^2dz+\frac{\Pi(z_{j,-})+\Pi(z_{j,+})}{r}
   =\int_j|\partial_zW+y_jW|^2 dz
        +\int_j\left(\frac2{rL_c}-y_j^2\right)\Pi dz .
 \end{split}                                                     \tag{3}
\]
由 \(|y_j|\le1/r\)，逐格取四分之一并加回角向项 \(N/(2r^2)\)，有
\[
 \begin{split}
 B_*+i-o-L_* &\ge B_{\rm vol}+
          \tfrac14\sum_j\int_j|\partial_zW+y_jW|^2dz
          +\left(\frac1{2rL_c}+\frac1{4r^2}\right)N\\
 &\ge B_{\rm vol}+
           \left(\frac{\kappa M_l^2}{2D_0}+\frac1{4r^2}\right)N .
 \end{split}                                                     \tag{4}
\]
在几乎每根轴线上 \(W\in H^1(dz)\)，可取连续代表。先对有限格求和，利用各非负项及原平移的有限边界积分取极限。相邻格共用的端点原本就按两个格分别计入 \(B_\partial\)。这一步没有增加边界次数或重选平移。

## 3. 在两次访问之间也有有限比较

在 \(a_*>0\) 时，由 (1) 与 \(a_*\le i\le 2M_l N/r\)，
\[
 \boxed{\quad
 a_*\le\lambda_\partial C_*,\qquad
 \lambda_\partial=\max\{1,4D_0/c_1\}.
 \quad}                                                          \tag{5}
\]
确实，对 (2) 中的第一项 \(i\) 用系数一，对第二项用 (4)，比值至多 \(4D_0/(\kappa r M_l)\)。当 \(a_*=0\) 时 (5) 也成立，不对无接收点要求 (1)。

在稠密格内令 \(\Theta^2=\sum_k\theta_{t,R,k}^2\)，在其他时刻令其为零。由 \(V\Pi=f^4\)，
\[
 a_*=\frac{1}{C_m\kappa r^2}\int(R/r)^2\Theta^2\Gamma^4\Pi\,dz .
\]
因而若 \(\omega_*>0\)，必有 \(N>0\) 且
\[
 \frac1N\int(R/r)^2\Theta^2\Gamma^4\Pi\,dz
 >C_m\left[\frac{(\kappa r M_l)^2}{2D_0}+\frac\kappa4+
                  \frac{\kappa r^2 B_{\rm vol}}{N}\right].       \tag{6}
\]
例如右边第一项至少为 \(C_m c_1^2/(2D_0)\)。这限制原缺额出现的位置。仅从全局环量有界不能认定该条件必然失败。

(5) 使 \(\Omega\) 可以从[原功上界](budget.md) 的右边去掉，代价是一个乘数。它只给 \(\omega_*\le(1-\lambda_\partial^{-1})a_*\)，没有证明 \(\Omega=o(B)\)。\(D_0\) 可能很大。下一步在[实际访问](visits.md) 上作第二次估计，避免必须按这个最坏常数付费。
