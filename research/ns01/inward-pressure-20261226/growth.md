# 覆盖全部半径的有符号压力检验

2026-12-26 · NS-01 · [摘要](README.md) · [压力分解](pressure.md) · [外圈反复供给](renewal.md)

这里不要求内圈已经满足任何增长上界，也不使用高源标签、固定外带、删源损失或 \(\kappa\) 分支。区分真实压力 \(p\) 和[式 (3)](pressure.md) 的 \(p_A\)。下面给出的两个检验选用其中一项，不能合计。

## 1. 只在向内速度足够高的位置估计四次增长

沿用[原四次式 (1)](../record-remainder-20261226/windows.md)，\(w=-u^r\) 保留符号。非零旋流时，令
\[
 V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad
 \mathcal N(t)=\tfrac14\log(V(t)/V(a)),\quad h=T_*-t,\quad
 S=\log((T_*-a)/(T_*-T)).
\]
取固定 \(0\le\alpha<1/8\)，记
\[
 \lambda=\alpha/h,\quad \phi=1/r+\lambda r,\quad g=(w-\phi)_+,\qquad
 D=\int g^3/r^2\,d\mu,\quad G=\int|\nabla W|^2d\mu .
\]
用 \(C_S\) 表示在 \(d\mu=r\,dr\,dz\) 下三维轴对称 Sobolev 不等式
\(\|W\|_6\le C_S\|\nabla W\|_2\) 的任一固定有效常数，已计入角度归一化。定义 \(C_*=128 C_S^3/243\)。有
\[
 \boxed{\qquad
 \mathcal N'(t)-\alpha/h
 =\int\frac{w-\phi}{r}W^2d\mu-\tfrac34G
 \le C_*D .\qquad}                                               \tag{14}
\]
**证明。** 只使用正超额作上界。Hölder 给
\[
 \int g W^2/r\,d\mu
 \le D^{1/3}\left(\int W^3/\sqrt r\,d\mu\right)^{2/3}.
\]
按径向分部积分，
\(\int W^2/r\,d\mu=-2\int W\partial_rW\,d\mu\le2\sqrt G\)。用 \(\|W\|_2=1\)，
\[
 \int W^3/\sqrt r\,d\mu
 \le\left(\int W^2/r\,d\mu\right)^{1/2}\|W\|_4^2
 \le\sqrt2 C_S^{3/2}G .
\]
积分可先对紧支撑近似使用，正则切片上取极限。于是要最大化的是
\(2^{1/3} C_S D^{1/3} G^{2/3}-3G/4\)。在 \(G\ge0\) 上最大值是 \(C_* D\)。未用径向二维 Hardy 不等式。记 \(\mathcal E_\alpha=C_* D-(\mathcal N'-\lambda)\ge0\)，包含被丢掉的反向功和全部不等式余量，后文可以照留。

## 2. 两种压力的精确式

取 [式 (2)、(4)](pressure.md) 的 \(m=3\)，写
\[
 A=\tfrac13\int g^3d\mu,\quad
 B_r=\int g|\partial_r g|^2d\mu,\qquad B_z=\int g|\partial_z g|^2d\mu .
\]
因 \(\psi=\phi_r+\phi/r=2\lambda\)，\(L_0\phi=\lambda' r\)，有
\[
 \begin{split}
 A'+2(B_r+B_z)+2D+L_A &= P_3(p_A),\\
 L_A&=\int\left\{\frac{g^4}{2r}+\tfrac53\lambda g^3+
              [\lambda' r+2\lambda\phi]g^2\right\}d\mu\ge0 .     \tag{15}
 \end{split}
\]
直接用真实压力则得到
\[
 \begin{split}
 A'+2(B_r+B_z)+2D+L_p &=P_3(p)+\lambda\int g^3d\mu ,\\
 L_p&=\int g^2\left[r^{-3}+(\lambda'-\lambda^2)r+f^2/r\right]d\mu\ge0 .
 \end{split}                                                     \tag{16}
\]
这是因为在 \(g>0\) 上
\[
 \mathscr L\phi=\lambda'r+w(1/r^2-\lambda)
    = g/r^2-\lambda g+r^{-3}+(\lambda'-\lambda^2)r ,
\]
且 \(\lambda'-\lambda^2=\alpha(1-\alpha)/h^2\)。当 \(\alpha>0\) 时，(16) 右边的正项不能凭空去掉。这项来自门槛在空间中的变化，直接使用 (15) 时已有对应的压力和费用改变。

以下统一选用两种组合中的一种
\[
  (\pi,L)=
  \begin{cases}
    (p,L_p),&\alpha=0,\\
    (p_A,L_A),&0\le\alpha<1/8 .
  \end{cases}
\]
两种组合都满足 \(A'+2(B_r+B_z)+2D+L=P_3(\pi)\)。
取 \(\alpha=0,\pi=p\) 时，真实有符号压力功只读取 \(-u^r>1/r\) 的区域，包含任意小的半径。取 \(\alpha>0,\pi=p_A\) 时只在 \(-u^r>1/r+\alpha r/h\) 上读取。这里并未把 \(p_A\) 当成 \(p\) 的绝对值上界。

## 3. 同一径向区间内，哪种压力振荡能供给

令 \(P=\pi-\bar\pi_{J,3}\)，对应每个时刻、轴向位置及每个 \(g>0\) 的连通径向区间，按 \(gr\,dr\) 减均值。记
\[
  Z=2g_r+g/r=2(\partial_z b-2\lambda)-g/r,\qquad
  Q_\pi=\int g P^2d\mu,\qquad
  H_\pi=\int g(P+Z)^2d\mu .
\]
由[式 (6)](pressure.md) 和 \(\int g^2g_r\,dr\,dz=0\)，
\[
  P_3(\pi)=-\int gPZ\,d\mu,\qquad
  \int gZ^2d\mu=4B_r+D .
\]
故配方给出另一条精确式
\[
 \boxed{\qquad
 A'+2B_z+\tfrac32D+L+\tfrac12H_\pi=\tfrac12 Q_\pi .
 \qquad}                                                        \tag{17}
\]
特别是压力振荡的大小与符号配合可分开测量。压力常数在每个区间内都不计。即使 \(Q_\pi\) 很大，若 \(P\) 和 \(-Z\) 配合很差，\(H_\pi\) 可以同样大。不能把 (17) 和有符号式各自当成一次收入。上次的突出问题是匹配量只涵盖一部分原收入。本式在 (14) 的整个必要区域上成立，仍需真实场给出上界。

## 4. 直接对接 \(1/8\) 的两个充分条件

在上述任选的一组固定参数下，定义
\[
 \begin{split}
 \mathcal P(T)&=\int_a^T [P_3(\pi)-2B_r-2B_z-L]dt,\\
 \mathcal Q(T)&=\int_a^T [Q_\pi-4B_z-2L-H_\pi]dt .
 \end{split}
\]
则有精确转接
\[
 \begin{split}
 \mathcal N(T)-\alpha S+\int_a^T\mathcal E_\alpha dt
 &=\frac{C_*}{2}\{\mathcal P(T)+A(a)-A(T)\}\\
 &=\frac{C_*}{3}\{\mathcal Q(T)+2A(a)-2A(T)\}.
 \end{split}                                                     \tag{18}
\]
据此，以下任一条件足以在 \(T_*\) 延拓
\[
 \begin{array}{ll}
 \displaystyle\limsup_{T\uparrow T_*}\frac{\mathcal P(T)}S
               <\frac{2(1/8-\alpha)}{C_*},&\text{或}\\
 \displaystyle\limsup_{T\uparrow T_*}\frac{\mathcal Q(T)}S
               <\frac{3(1/8-\alpha)}{C_*}.&
 \end{array}                                                     \tag{19}
\]
证明为 \(A(T)\ge0,\ \mathcal E_\alpha\ge0\)，(18) 得 \(\limsup\mathcal N/S<1/8\)。因此 \(V(t)^2\) 在晚时至多是常数乘 \(h^{-1+\epsilon}\)，某个固定 \(\epsilon>0\) 成立。由[配对涡量稿 (3) 的延拓输入](../paired-production-review-20261214/proof.md) 即得结论。这里保留该上游连续证明的依赖，未把本稿视为无条件正则性证明。

有两种只涉及压力的较宽检验。可以用 \(\int_a^T P_3(\pi)dt\) 代替 \(\mathcal P(T)\)，也可以用 \(\int_a^T Q_\pi dt\) 代替 \(\mathcal Q(T)\)，各自仍为充分条件。特别地，若存在首次奇异，在同一列 \(\mathcal N(T)\ge(1/8-o(1))S\) 上，选取 \(\alpha=0\) 和真压力，必有
\[
 \int_a^T\!\int_{-u^r>1/r}(-u^r-1/r)^2\partial_r p\,d\mu dt
 \ge \left(\frac1{4C_*}-o(1)\right)S+
     \int_a^T [2B_r+2B_z+L_p]dt+A(T)-A(a).                       \tag{20}
\]
这里是三次速度矩的生产，不是二次动能。全向内区二次动能上的真压力累计功有界与 (20) 可以并存。特别不能用[外圈分析 (12)](renewal.md) 的 \(p_\theta\in L^2_{t,x}\) 就删去本式的旋流压力，因为这里多了一个未控制的速度权。

## 5. 一条可独立检验的偏差上界

例如选 \(\pi=p_A\)，若真实解在所有晚前缀满足
\[
 \int_a^T Q_{p_A}\,dt
           \le \int_a^T\int g^4/r\,d\mu dt +o(S),
\]
则由 \(2L_A\ge\int g^4/r\,d\mu\) 直接通过 (19)。此条件只比较同一活动区上的压力振荡和向内速度量级。更弱地可以保留 \(4B_z,H_{p_A}\) 后再比较。没有证明它在实际解上成立。该比较可作为下一项测试，但不能只用 \(-\Delta_3 p_A\) 带轴向导数就断言它小。整个空间上其他区域也会通过压力影响这个区间。
