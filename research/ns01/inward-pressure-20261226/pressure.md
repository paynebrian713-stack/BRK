# 向内动能从哪里获得，轴向变化怎样进入压力

2026-12-26 · NS-01 · [基准 3bbf34e](https://github.com/paynebrian713-stack/BRK/commit/3bbf34e4f4342687d85f319f9cf04c98435f6967) · [摘要](README.md) · [重复接收](renewal.md) · [四次增长](growth.md)

## 1. 真压力的有符号功

沿用[上次窗口稿](../record-remainder-20261226/windows.md)。三维全空间、无外力、黏性一、光滑有限能量轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。固定 \(0<a<T<T_*\) 的正规前缀。记
\[
 d\mu=r\,dr\,dz,\quad v=u^r,\quad b=u^z,\quad f=u^\theta,\quad w=-v,
 \qquad \Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}.
\]
这里 \(w\) 保留符号。\(p\) 为真实 NS 压力，取全空间标准零远场代表，与[前稿 (1)](../record-remainder-20261226/windows.md) 的四次量被积式分开。径向方程及无散性给
\[
 \mathscr L w=\partial_r p-f^2/r,\qquad
 \mathscr L=\partial_t+v\partial_r+b\partial_z-\Delta_3+r^{-2},
 \qquad w_r+w/r=\partial_z b.                                   \tag{1}
\]
令 \(\phi(t,r)\ge0,\ g=(w-\phi)_+\)。只用下文指定的光滑门槛。写
\[
 A_m=\tfrac1m\int g^m d\mu,\qquad
 P_m(p)=\int g^{m-1}\partial_r p\,d\mu,\qquad m=2,3 .
\]
由 (1) 乘 \(g^{m-1}\) 并利用真实子午输运无散，逐时有
\[
 A_m'+(m-1)\int g^{m-2}|\nabla g|^2d\mu
      +\int g^m/r^2\,d\mu+\int g^{m-1}(f^2/r+\mathscr L\phi)d\mu
       =P_m(p).                                                 \tag{2}
\]
导数均指物理时间。固定点的轴向输运可以改变局部动能，完整空间积分中没有单独的轴向输运收入。离心项在向内一侧消耗动能。\(P_m\) 按实际符号相加。

以下 \(\phi=K(t)>0\) 或 \(\phi=1/r+\lambda(t)r,\ \lambda(t)=\alpha/(T_*-t),\ \alpha\ge0\)。正规前缀上速度有界且轴上 \(v=0\)，活跃区离轴。若 \(\alpha=0\)，远端可以有无界支撑，但活跃区的 \(1/r\le w\)，各项由光滑性、有限能量与径向轴商控制。可先在大球截断再放宽。正部用光滑凸逼近或 Sobolev 链式法则，在等值集导数几乎处处为零。压力与其一阶导数在正规切片上平方可积，由全空间压力公式及 \(H^k\) 正则性得到。

## 2. 精确分出压力的径向部分

记
\[
 I(t,r,z)=\int_r^\infty (v^2-f^2)(t,\rho,z)\,\frac{d\rho}{\rho},\qquad
 p_R=-v^2+I,\qquad p_A=p-p_R .
\]
这是压力的空间分解，\(p_A\) 仍是非局部量。用 \(-\Delta_3p=\operatorname{div}\operatorname{div}(u\otimes u)\) 和轴对称性得
\[
 -\Delta_3p=(\partial_{rr}+2r^{-1}\partial_r)v^2
     -r^{-1}\partial_r f^2+2(\partial_r+r^{-1})\partial_z(vb)+\partial_{zz}b^2 .
\]
因 \(I_r=-(v^2-f^2)/r\)，前两项恰等于 \(-(\partial_{rr}+r^{-1}\partial_r)p_R\)。从而
\[
 \boxed{\quad -\Delta_3p_A=
  2(\partial_r+r^{-1})\partial_z(vb)+\partial_{zz}(b^2-v^2+I).\quad}       \tag{3}
\]
每项都带轴向导数。角向速度已通过 \(I\) 进入这条式子。这里 \(\|I\|_{2,\mu}\le\|v^2-f^2\|_{2,\mu}\)，从 \(\int I^2r\,dr=\int I(v^2-f^2)r\,dr\) 即得，可先对紧支撑输入分部积分，再按二范数延拓。轴上正则性保证无额外线源。\(p_A\) 的空间方程与平方可积性固定了所用的代表。它不能作为真压力之外的另一笔物理供给。

代入 (2)，在 \(g>0\) 有 \(w=g+\phi\) 且
\[
 \partial_r p_R-f^2/r=-2w w_r-w^2/r .
\]
将 \(-2g^{m-1}w w_r\) 中的 \(g_r\) 部分写为
\[
 -\partial_r\left(\frac{2g^{m+1}}{m+1}
                  +\frac{2\phi g^m}{m}\right)
              +\frac{2\phi_r g^m}{m} .
\]
其余部分为 \(-2g^{m-1}w\phi_r\)。对 \(d\mu\) 积分时第一项贡献括号除以 \(r\)。写
\[
 \psi=\phi_r+\phi/r,\qquad
 L_0\phi=\phi_t-\phi_{rr}-\phi_r/r+\phi/r^2 .
\]
利用 \(\mathscr L\phi=L_0\phi-w\phi_r\)，归并得
\[
 \begin{split}
 A_m'&+(m-1)\int g^{m-2}|\nabla g|^2d\mu+\int g^m/r^2d\mu
         +\int B_m\,d\mu=P_m(p_A),\\
 B_m&=\frac{m-1}{m+1}\frac{g^{m+1}}r
    +\left(\frac{\phi}{r}+\frac{m-2}{m}\psi\right)g^m
    +(L_0\phi+\phi\psi)g^{m-1}.
 \end{split}                                                     \tag{4}
\]
这里的立方或四次项来自压力分解和径向体积元。把 (2)、(4) 当作两份独立预算相加会重复计算。

## 3. 轴向应变必须在相同区间上配合

对几乎每个 \(t,z\)，把 \(g>0\) 的径向开集拆为区间 \(J\)。因 \(g_r+g/r=\partial_z b-\psi\) 于区间内，
\[
 \int_J (\partial_z b-\psi)\,r\,dr=0                              \tag{5}
\]
在两端 \(rg=0\) 的区间成立。这里也可处理无界区间。若 \(\phi=1/r\) 且整个尾段都满足 \(w>1/r\)，则该轴向切片能量无穷，故只可能发生于零测切片。其余指定门槛在远端不活跃。

对 \(\pi=p\) 或 \(p_A\)，以 \(\bar\pi_{J,m}\) 表示在 \(J\) 上按 \(g^{m-2}r\,dr\) 的平均。对每个区间分部积分，
\[
 \begin{split}
 P_m(\pi)&=-\int_{\{g>0\}}g^{m-2}
    (\pi-\bar\pi_{J,m})\, B_m^{\rm str}\,d\mu,\\
 B_m^{\rm str}&=(m-1)g_r+g/r
       =(m-1)(\partial_z b-\psi)-(m-2)g/r .
 \end{split}                                                     \tag{6}
\]
因为 \(g^{m-2} B_m^{\rm str}=r^{-1}\partial_r(rg^{m-1})\)，减均值不改变积分。各区间的带权 Cauchy–Schwarz 和正规切片可积性允许求和。此处未对区间边界作时间微分。

特别地，\(m=2,\ \phi=K(t)\) 时压力只通过同一径向区间上与 \(\partial_z b-K/r\) 的负相关做正功。不同区间的压力常数可以完全不同。\(m=3\) 时必须再保留 \(-g/r\)；直接照用二次能量的应变会漏掉这个项。式 (6) 控制的是有符号配对。单独观察压力很大、轴向速度很大或各自的绝对值积分很大，均不能保证有足够正功。
