# 久远入口与离轴出生能删去多少

接[主稿 (1)](proof.md)。本节每次以一个接收点为中心估计，但切历史的时间权在同一半径档、同一时间格全部共用。定义
\[
            D=\mathcal L^3,\qquad \eta=\kappa^{1/3}\mathcal L .
\]

## 1. 比共同入口更早的一段真实时间

沿用[时间选择](../entry-and-recent-swirl-20261225/windows.md) 的格
\([b_0,b_0+l_R)\)，\(l_R=\rho\kappa R^2\)。第一访问起点落在该格的配对均有
\(b_0\le t\le b_0+2l_R\) 及 \(b_0-3l_R\le s\le b_0-2l_R\)。
由[上稿 (B1) 的筛选](../entry-and-recent-swirl-20261225/births.md)，每个保留配对的第一原段内有一点，其上 \(M\) 的非中心最大平均至多 \(M_R/\rho\)。故对有保留配对的格，
\[
      \int_{b_0-2D R^2}^{\,\min(T,b_0+2l_R)} M(v)dv
                         \le C_\rho D R/\kappa .                  \tag{H1}
\]
这里 \(R\le r_b\)，因 \(B\to\infty,\ \mathcal L=O(\log(e+Z))\)，
\(D R^2\to0\) 一致，所有起点趋于 \(T_*\)。所以充分晚时左端晚于 \(a\)，无须延长历史。

于是存在可测集
\[
 E=E_{R,b_0}\subset[b_0-2DR^2,b_0-DR^2],\quad |E|\ge cDR^2,\qquad
 R\|u(w)\|_\infty\le C_\rho/\kappa,\quad
 R^3\|G(w)\|_\infty\le C_\rho/\kappa^3\quad(w\in E).
 \tag{H2}
\]
在中间半段按 (H1) 舍去过大速度，留下至少整段四分之一的时刻，其速度尺度至多 \(C'_\rho M_R\)。将这个集合整体向未来平移一次 \(c/(C'_\rho M_R)^2\)，由[上稿 (W2) 的局部平滑](../entry-and-recent-swirl-20261225/windows.md) 即得，平移量比段长趋零。取
\[
            \psi(v)=|E|^{-1}\int_E\mathbf1_{w\le v}dw .
\]
这给同一格内每次回访相同的入口平均。没有假定整个 \(E\) 的导数界由速度的时间平均直接推出。

## 2. 物理测度下的反向密度

以 \(R,R^2\) 作单位，空间 \(x=r'/R,\ y=(z'-z)/R,\ dm=x\,dxdy\)，反向时间 \(\tau=(t-v)/R^2\)，\(0\le\tau\le3D\) 只用到 \(v=b_0-2DR^2\) 为止。令 \(c=R b(v)\) 为缩放后的子午速度，\(\operatorname{div}(xc)=0\)。若 \(p=R^3H\)，读数 \(R^2\mathcal T H\) 是 \(p\) 对 \(dm\) 的有符号配对。由[上游 (K1)–(K2)](../intermediate-ring-bound-20261225/ring.md)，核支撑在 \(1/2<x<3,\ |y|\le1\)，绝对积分有界，大小至多 \(C\mathcal L/\sqrt\kappa\)。把正负部各自用同一个固定常数除到质量至多一，暂记任一非负密度为 \(p_0\)。

令 \(p_\tau\) 为无源演化相对于 \(dm\) 的反向伴随，初值 \(p_0\)。用下式中的 \(p\) 指该密度。
\[
 \partial_\tau p=(\partial_{xx}-x^{-1}\partial_x+\partial_{yy})p+c\cdot\nabla p,
 \qquad p|_{x=0}=0,\qquad
 I(\tau)=\int |\nabla p|^2/p\,dm .
\]
则
\[
      \int p\,dm\le1,\quad
      \int (x^2+y^2)p\,dm\le C_\rho(1+D/\kappa)^2,\quad
      \int I(\tau)d\tau\le C_\rho\mathcal L .                    \tag{H3}
\]

**证明。** 在五维提升后，初始密度为 \(p_0/x^2\)，测度为 \(x^3dxdy\)，省略统一角常数。五维正向密度方程为
\(\partial_\tau h=\Delta_5 h+\operatorname{div}_5(c h)\)，反向时间已包含在 \(c\) 中。\(p=x^2 h\) 满足所写方程，见 [NS-147 §2 式 (147.6) 及 §4](../radial-stretch/NS-147-signed-adjoint-axis-conjugation-20261129.md)。在固定正规条带上速度及其导数有界，五维扩散有质量守恒，\(p=O(x^2)\) 于轴端。二阶矩由五维扩散的布朗项、初始支撑及 (H1) 的总位移界得到，或对 \(x^2+y^2\) 测试后用 Cauchy–Schwarz。

令 \(H=\int p\log p\,dm\)。相对于三维径向拉普拉斯，多出的 \(-2x^{-1}\partial_x\) 积分为轴端与无穷远处的 \(p\log p\) 差，两端均零。真实漂移按 \(dm\) 无散，故 \(H'=-I\)。严格地，可对
\((p+\epsilon)\log(p+\epsilon)-\epsilon\log\epsilon\) 加远端截断分部积分，再令截断半径趋于无穷、\(\epsilon\downarrow0\)。固定条带上五维数据有界且紧支撑，截断误差可先固定 \(\epsilon\)，用一阶输运和二阶扩散把导数移至截断并用质量尾控制。熵极限的负部由质量和二阶矩控制，例如用 \(p\log p\ge -(1+x^2+y^2)p-e^{-1-x^2-y^2}\)。不光滑终端可先作有界紧支撑逼近，或从正反向时刻取极限。由初始上界 \(H(0)\le C\mathcal L\)，再与尺度 \(1+D/\kappa\) 的三维高斯密度比较，得 \(H(\tau)\ge-C_\rho\mathcal L\)，其中质量 \(m\le1\) 的 \(m\log m\) 有统一下界。故得 (H3)。

## 3. 轴附近的两个积分

取 \(A=\sqrt D\)。在固定 \(y\) 对 \(\sqrt p\) 应用微积分基本定理，从 \(x<A\) 连接到 \(x_0\in[A,2A]\)，按 \(x_0dx_0\) 平均。由带权 Cauchy–Schwarz，
\[
 \int p(x,y)dy\le C A^{-2}
              +C\log(2A/x) I(\tau)\quad(0<x<A).
 \tag{H4}
\]
确实，差的平方至多为 \(\log(x_0/x)\int_x^{x_0}|\partial_x\sqrt p|^2x\,dx\)。在 \(x\ge A\) 只用总质量。对 \(d=\kappa^2\) 得
\[
 \begin{split}
 \int_{x<2d}p\,dm&\le C d^2(D^{-1}+\mathcal L I),\\
 \int_{x>d}p/x^2\,dm&\le C(\mathcal L/D+\mathcal L^2 I),\\
 \int_{x\ge\eta}p/x^8\,dm&\le C\eta^{-6}(D^{-1}+\mathcal L I).
 \end{split}\tag{H5}
\]
最后一行用 \(\int_\eta^A x^{-7}dx\le\eta^{-6}/6\)，前两行分别用 \(x\,dx\) 和 \(dx/x\)。特别地没有把二维径向上的临界 Hardy 不等式用到零。

## 4. 旧场只在合成后截断

对 \(w\in E\)，令 \(\gamma=R^3 G(w)=x^{-1}(\partial_y c_1-\partial_x c_2)\)，伴随取 \(\tau=(t-w)/R^2\)。用固定光滑截断 \(\chi(x/d)\) 在 \(x\le d\) 取零、\(x\ge2d\) 取一。近轴部分用 (H2)，其余以旋度分部积分。由 (H5)
\[
 \begin{split}
 \left|\int p\gamma\,dm\right|
 &\le C_\rho\left[
  \kappa^{-3} d^2(D^{-1}+\mathcal L I)
  +\kappa^{-1}\left\{
       \sqrt I\sqrt{\mathcal L/D+\mathcal L^2 I}
                   +D^{-1}+\mathcal L I\right\}\right].
 \end{split}
\]
这里 \(\int_{x>d}|\nabla p|dxdy\le \sqrt I(\int_{x>d}p/x^2\,dm)^{1/2}\)。截断导数项至多 \(Cd^{-2}\int_{x<2d}p\,dm\)。按 \(E\) 平均，(H3) 给 \(\overline I\le C_\rho\mathcal L/D\)，故恢复两个符号和物理单位有
\[
 \frac1{|E|}\int_E
    \left|\mathcal T\mathcal S(t,w)G(w)\right|dw
          \le C_\rho\frac{\mathcal L^2}{D}\frac{M_R}{R}.
 \tag{H6}
\]
此处的绝对值在对涡量场积分以后，分部积分保留了抵消。以 \(g_N(w)\) 代替 \(G(w)\)，只需另加 \(C\sqrt{\varepsilon_N}M_R/R\)，由[主稿 §1](proof.md) 中的平方收缩比较得到。因 \(w<s\)，对 \(g_N(s)\) 用 Duhamel 公式后在 \(E\) 平均，精确得到
\[
 \mathcal S(t,s)g_N(s)=
 \frac1{|E|}\int_E\mathcal S(t,w)g_N(w)\,dw+
    \int_{q_N}^{s}\psi(v)\mathcal S(t,v)\partial_zQ_N(v)\,dv .
 \tag{H7}
\]
即使 \(q_N\) 处在 \(E\) 内或晚于 \(E\)，补零约定仍使该式成立。

## 5. 出生径向范围

在 (H7) 最后一项内先去掉 \(x\ge\eta\) 的源。记该部分无量纲源原函数为
\(J=R^4\psi(v)\mathbf1_{q_N\le v\le s}\mathbf1_{x\ge\eta}Q_N\)。
由[上稿 (B4)](../entry-and-recent-swirl-20261225/births.md)，\(|J|\le C x^{-4}\mathbf1_{x\ge\eta}\)。利用轴向导数转移到 \(p\)，由 (H3)、(H5)
\[
 \int\left|\int J\,\partial_y p\,dm\right|d\tau
       \le \left(\int I\right)^{1/2}
           \left(\int\!\!\int J^2p\,dm\,d\tau\right)^{1/2}
       \le C_\rho\eta^{-3}\mathcal L^{3/2}.
\]
截断均与 \(y\) 无关。乘 \(R^{-2}\) 回物理量，右侧相对 \(M_R/R\) 仅为 \(C_\rho\kappa\eta^{-3}\mathcal L^{3/2}=C_\rho\mathcal L^{-3/2}\)。结合 (H6)–(H7) 即得[主稿 (2)](proof.md)。

**顺序限制。** 本次从 (1) 的旧入口整体重做截断。不能在上稿已按年龄切开的源内部直接对其旧场使用真实速度旋度恒等式。现在的时间权、半径和高幅筛选保留了一个明确的受测场，之后才能在这个场上再按扩散路径分账。
