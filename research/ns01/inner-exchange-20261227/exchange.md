# 径向动能怎样转给轴向速度差

2026-12-27 · NS-01 · [判断](README.md) · [环层检验](annulus.md)

## 1. 固定场与口径

在同一条三维全空间、无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解的正则前缀上工作。无散初值属 \(H^m,\ m\ge3\)，以正时刻 \(a\) 为固定截点。采用[上轮圆盘记号 (1)–(6)](../axial-flux-20261226/disk.md)
\[
 {\bf u}=v e_r+f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 \omega=v_z-b_r,\quad d\mu=rdrdz,\quad
 V=\int f^4d\mu,\quad Y=\int\omega^2 d\mu,\quad A_z=\int b_z^2d\mu.
\]
三维积分按角面积 \(2\pi\) 归一化。全空间衰减规范压力 \(p=p_B+p_\theta\) 包括真实子午压力和旋流直接压力。令
\[
 {\cal M}g=2r^{-2}\int_0^r g(\rho,z)\rho d\rho,\quad
 {\cal T}=1-{\cal M},\quad m={\cal M}b,\quad h={\cal T}b,\quad
 L_h=h^2/2-{\cal M}(h^2).
\]
由 \(v_r+v/r=-b_z\) 有 \(m_z=-2v/r,\ m_r=2h/r,\ h_z=-v_r+v/r\)。还用到
\[
 \int |\nabla B|^2d\mu=Y,\quad
 \int(v_r^2+v^2/r^2)d\mu=A_z,\quad
 \int h_z^2d\mu=A_z,\qquad
 \int(h_r^2+4h^2/r^2)d\mu=\int b_r^2d\mu .                           \tag{1}
\]
后两式从圆盘平方恒等式和 \(b_r=h_r+2h/r\) 得到。全部等式仅对所述量使用，不宣称 \(W=v e_r+h e_z\) 也是无散解。

## 2. 两个方程的同一笔压力功

对 \(j=v,h\) 写 \(K_j(R)=\frac12\int_{r<R}j^2d\mu\)，
\[
 G_v=v_r^2+v_z^2+v^2/r^2,\quad G_h=h_r^2+h_z^2+4h^2/r^2,\quad
 Q(R)=\int_{r<R}h_z {\cal T}p\,d\mu .
\]
圆盘平方关系极化，或沿 \(r\) 积一次导数，给出
\[
 Q(R)=\int_{r<R} b_z p\,d\mu-\tfrac12 R^2\int m_z(R,z){\cal M}p(R,z)dz
     =\int_{r<R} b_z p\,d\mu+R\int v(R,z){\cal M}p(R,z)dz .            \tag{2}
\]
取正号为转给 \(h\)。在以下柱面项中，所有场取 \(r=R\)。有
\[
 \boxed{\begin{aligned}
 \dot K_v(R)+\int_{r<R}G_vd\mu
 &= -R\int v(v^2/2+{\cal T}p)dz+R\int vv_rdz
        +\int_{r<R}(v/r)f^2d\mu-Q(R),\\
 \dot K_h(R)+\int_{r<R}G_hd\mu
 &= -R\int v L_h dz+R\int h h_r dz+Q(R).
 \end{aligned}}                                                    \tag{3}
\]
第一行是径向速度方程乘 \(v\)，其压力项为
\(-R\int vp\,dz-\int_{r<R} b_z p\,d\mu\)，再用 (2)。第二行从[上轮 (4)](../axial-flux-20261226/disk.md) 扣去第一行。也可将轴向速度能量减去圆盘平均速度能量，径向边界的 \(2h(R,z)^2\) 恰好消去。轴端由光滑性处理，沿轴先截断再取极限。两行相加恢复原速度差动能式。

因此径向三次项只直接出现在第一行。压力对 \(h\) 的输入要读 \(Q\)，不能直接引用上轮的穿柱压力功。若将第二行在 \(R_+\) 与 \(R_-\) 相减，真正需要的交换为
\[
         Q(R_+)-Q(R_-)=\int_{R_-<r<R_+} h_z{\cal T}p\,d\mu .           \tag{4}
\]
式 (4) 不再含小柱内部的那笔转移，整个远近压力场仍在 \({\cal T}p\) 中。小柱内产生的动能若要解释环层里的实际耗散，还须经过内壁或在环层内继续做功。

## 3. 原接收具体读到什么

用 \(\rho,\zeta\) 表示源坐标，原环带内半径为 \(d\)，源截口 \(\sigma=\eta d,\ 0<\eta\le1/2\)。沿用[上游 Hodge 核 (2)–(4)](../annular-hodge-20261226/kernel.md)，内圈贡献的速度商为
\[
 U_{<\sigma}(r,z)=\int_0^\sigma\!\int
 K(r,\rho,z-\zeta)\omega(\rho,\zeta)\rho^2d\zeta d\rho,\qquad
 K(r,\rho,q)=\frac{3q}{4}
  \left\langle(r^2+\rho^2+q^2-2r\rho\xi)^{-5/2}\right\rangle_{S^3}.
\]
\(\xi\) 是单位三维球面在四维空间中的第一坐标。核主项 \(K_*(r,q)=K(r,0,q)\) 读取的矩满足
\[
 \boxed{\quad
 \int_0^\sigma \rho^2\omega\,d\rho
      =-\sigma^2 h(\sigma,\zeta)
               +\partial_\zeta\int_0^\sigma\rho^2v\,d\rho .
 \quad}                                                            \tag{5}
\]
沿半径积分 \(-b_\rho\) 就得到第一项。仅跟踪 \(v_z\) 的平方积分可能高估该项对实际接收的贡献。

设 \(D\) 是原环带，\(W_0=-\int_D U_{<\sigma} f^4d\mu\)。有
\[
 \int_D |U_{<\sigma}| f^4d\mu
 \le \frac{C\sqrt V}{d^2}
 \left(\eta^2\sqrt{\int_{\sigma/2<r<\sigma}G_hd\mu}
              +\eta^3\sqrt{A_z}+\eta^4\sqrt{Y}\right).               \tag{6}
\]
证明可将 \(f^4\) 乘任意有界于一的符号函数。由[上轮之前的轴向核界](../signed-stress-20261226/slice.md)，接收与 \(K_*\) 卷积后的轴向二范数至多 \(Cd^{-4}\sqrt V\)，轴导数至多 \(Cd^{-5}\sqrt V\)。将该估计用在乘了符号的接收上仍然成立，因导数只落在核上。对余核用球面平均消去一次项，在 \(\rho\le d/2\) 得一范数至多 \(C(\rho/d)^2r^{-3}\)（\(r\ge d\)）。这里与上游相同，\(D\) 外半径小于一，环量界给 \(f^4\le C f^2/r^2\)。用 \(\int_0^\sigma\rho^2\|v\|_{2,\zeta}d\rho\le C\sigma^3\sqrt{A_z}\)，同式对 \(\omega\) 用 \(C\sigma^2\sqrt Y\)，及
\[
 \int |h(\sigma,\zeta)|^2d\zeta\le C\int_{\sigma/2<r<\sigma}G_hd\mu .
\]
最后一式为将区间缩放到 \([1/2,1]\) 后的一维迹界，可先选一个不超过平均平方值的点再积分导数。由 (5) 即得 (6)。内圈读数的主项已经要求截口附近的 \(h\)，这个估计没有把所有微小半径的耗散都算进主项。
