# 反复有界的古解与旋流梯度的两次极限

接[主稿](proof.md)和[选择引理](selection.md)。以下仅对选择引理产生的一列配对取极限。采用的二维涡量论证来自 [Koch、Nadirashvili、Seregin、Šverák，§§4–6，特别是定理 5.1](https://arxiv.org/pdf/0709.3599)。轴对称场远离放大轴时趋向二维的思路可对照该文 §6 以及 [Lei、Zhang 定理 1.1](https://arxiv.org/pdf/1008.4172)。后者在接近历史最大值的点或相应的加权最大值点给出局部近常数结论。这里的标记点未必接近历史最大值，且选择引理没有给整个负半轴上的统一速度界。下面分别补出所用推论。

## 1. 保留全空间积分方程

仍用 \(U(y,\tau)=M_i^{-1}u(x_c+y/M_i,s_i+\tau/M_i^2)\)。暂不写子列下标。对任何紧时间条带，略向过去扩展后速度在全空间一致有界。每个放大解对 \(s<\tau\) 满足
\[
 U(\tau)=G_{\tau-s}*U(s)
       -\int_s^\tau B_{\tau-v}*(U\otimes U)(v)\,dv,\qquad
 B_t=e^{t\Delta}\mathbb P\operatorname{div}.
 \tag{A1}
\]
\(G_t\) 为三维热核，\(\mathbb P\) 为 Leray 投影。由[原时间稿 §A](../joint-compression-action-20261225/variation.md)的核表示，\(\|B_t\|_1\le Ct^{-1/2}\)，\(\|\partial_t B_t\|_1\le Ct^{-3/2}\)。

这里可用有界 mild 解的内部正则性。具体地，若扩展条带上速度上界为 \(K\)，从条带内部一个更早的 \(s\) 起，对 (A1) 取一次空间微分，非线性项的微分落在乘积上。对 \(s<t\le s+h\) 取
\(\sup \sqrt{t-s}\|\nabla U(t)\|_\infty\)，右侧除热项 \(CK\) 外只有自身乘 \(CK\sqrt h\)，用了
\(\int_s^t(t-v)^{-1/2}(v-s)^{-1/2}dv=\pi\)。
取 \(h\) 小可吸收。对更高阶微分，在略小条带上把热项的一个微分留在核上，其余用已有界，乘积中最高阶项同样吸收。由原解光滑，可先在每个有限前缀估计。利用 (A1) 从任意内部时刻重启，空间各阶微分的时间模量至多为相应常数乘 \(\sqrt h\)，分别用热核一阶矩及 \(B_t\) 的积分界。这些界均不要求全过去使用同一个 \(K\)。

故取子列可使速度和所有空间微分局部一致收敛到 \(U^\infty\)。极限在 \((-\infty,e+\epsilon_0/2)\) 的每个紧时间条带全空间有界。对 (A1) 固定 \(s,\tau\)，先用每个时间的空间核可积性，再用时间可积的 \(C(\tau-v)^{-1/2}\) 控制，即得极限仍满足 (A1)。这一步防止空间无穷远留下一个任意的时间加速度。

由于 \(rM_i\to\infty\)，把原场绕轴旋转角度 \(h/(rM_i)\)，在放大坐标的任意紧集上，点的变化趋于平移 \(he_2\)，向量旋转矩阵趋于单位阵。旋转等变性给出 \(\partial_2 U^\infty=0\)。

## 2. 只在一列过去时段有统一界已经足够

记 \(b=(U^\infty_1,U^\infty_3)\) 为平面速度，平面坐标为 \((y_1,y_3)\)。取旋度，利用 \(\partial_2 U^\infty=0\) 和无散性得
\[
 \operatorname{div}_{13} b=0,\qquad
 \omega=\partial_1 b_2-\partial_3 b_1,\qquad
 \partial_\tau\omega+b\cdot\nabla_{13}\omega=\Delta_{13}\omega.
 \tag{A2}
\]
这里 \(b_2\) 表示平面向量的第二个分量。平面外速度不进入 (A2)。光滑性也可直接从该标量方程和第一节的空间界取得。

由选择引理 §3，在一列趋向负无穷的时刻 \(\tau_n\) 周围有统一长度 \(2h>0\) 的条带，\(|U^\infty|\le 2L_0\)，取标记段的中点即可。第一节内部估计给 \(\|\omega(\tau_n)\|_\infty\le C\)。在任何有限条带上由标量最大值原理 \(\|\omega(t)\|_\infty\) 随时间非增。无穷远可用 \(\epsilon e^{C(t-s)}(1+|y|^2)\) 屏障，再令 \(\epsilon\downarrow0\)，\(C\) 只需依赖该条带的漂移界。因此
\[
      L_*=\lim_{t\to-\infty}\|\omega(t)\|_\infty<\infty .
\]
若 \(L_*>0\)，在 \(\tau_n\) 选平面点使涡量绝对值趋于 \(L_*\)，固定符号取子列。将这些时空点移到原点，在 \([-h/2,h/2]\) 上再用统一内部界取一次局部极限。极限有符号涡量在内点达到全局上界 \(L_*\)。强最大值原理迫使它在较早的固定时刻 \(-h/4\) 全平面等于 \(L_*\)。对半径 \(R\) 的圆盘用 Stokes 公式就有
\[
                \pi R^2 L_*\le 2\pi R\,(2L_0),
\]
矛盾。故涡量为零。平面场无散无旋，每一时刻各分量为有界调和函数，所以只依赖时间。

还需排除随时间变化的空间常流。令 \(U^\infty=(b_1(\tau),v(y_1,y_3,\tau),b_2(\tau))\)。在 (A1) 中，未投影的散度只有第二分量 \(b\cdot\nabla_{13}v\)，它也无散。更直接地，核的投影修正由
\(\int_t^\infty\partial_k\partial_l\partial_j G_s\,ds\) 与 \(U^\infty_l U^\infty_j\) 卷积并求和。若 \(l,j\) 中有 2，相应导数卷积为零，否则乘积在空间为常数。故平面分量的积分项为零，\(b\) 是时空常向量。第二分量沿该常漂移满足热方程。从 \(\tau_n\) 重启热方程，对任意固定 \(t\) 得 \(\|\nabla_{13}v(t)\|_\infty\le C L_0/\sqrt{t-\tau_n}\to0\)。它也为时空常数。下文用 \(\mathbf b\) 表示整个三维常速度，主稿 (7) 用其第一分量。

相应地，(S1) 中的 \(\gamma_i'(\tau)=U(\gamma_i(\tau),\tau)\)，\(\gamma_i(0)=0\)。在每个紧时间区间先由速度界把轨线限制在固定紧球，再由局部一致收敛得到
\(\gamma_i(\tau)\to\mathbf b\tau\)。未假设放大前流体质点停留在固定的 \(P\) 内。

## 3. 先证明旋流平方在局部不退化

用起点的固定归一化，保留旋流本身的符号
\[
   \psi(y,\tau)=\frac{f(x,t)}{V(s_i)^{1/4}w_P^{1/2}},\qquad
   \mathcal W=\frac{W(x,t)}{w_P}=e^{-2(\mathcal N(t)-\mathcal N(s_i))}\psi^2 .
\]
在每个固定紧集上，放大轴最终远离，旋流标量的真实方程为
\[
 (\partial_\tau+U\cdot\nabla_y-\Delta_y)\psi=-c_i\psi,\qquad
 c_i=\frac{U\cdot e_r(x)}{\rho}+\frac{1}{\rho^2},
 \qquad \rho=M_i r(x).
 \tag{A3}
\]
这里用三维笛卡尔拉普拉斯作用在轴对称标量上，已包含柱坐标的径向一阶项。由 (1)，\(\rho^{-1}=O(\kappa)\)，\(c_i\) 和任意固定阶空间微分在紧集都是 \(O(\kappa)\)。采用固定归一化使 (A3) 中没有 \(\mathcal N'\)。

由 (S4)、(S6) 和中心轨线收敛，每个时空紧集上都有
\[
            \int|\psi|^4\le C,\qquad
            \int|\nabla_y(\psi^2)|^2\le C\kappa .
            \tag{A4}
\]
确实，紧集可放入某个固定大二进 \(R\) 的流动球时间域中。此处的 \(C\) 允许依赖紧集。线性抛物方程内部估计给 \(\psi\) 及各阶空间导数局部一致紧性。所需估计可由如下能量法得到。对方程乘截断后的未知函数，分部积分并以一半梯度平方吸收截断与有界漂移项，得到缩小柱内的时间切片 \(L^2\) 上界及一阶空间导数的时空 \(L^2\) 界。逐阶空间微分后重复，含系数微分的项至多与所估导数同阶，右端若有外加项则用其相应微分的 \(L^2\) 界。嵌套缩小柱，空间 Sobolev 嵌入和方程对时间导数的控制给所述紧性。此论证也适用于下节的线性系统。

取子列，(A4) 迫使极限的平方与空间无关。由连续性及空间连通，极限 \(\psi_\infty\) 本身在每个时间切片是常数。由 (A3) 它也与时间无关。因 \(t=s_i\) 时
\[
          \frac1l\int_P \frac{W(s_i,r,z)^2}{w_P^2}dz\ge1 ,
\]
而该轴段放大后落在固定紧集，必有 \(\psi_\infty^4\ge1\)。所以 \(w=\psi_\infty^2\ge1\)，在每个给定紧集上最终有 \(|\psi|\ge1/2\)。这个下界在取极限后得到，未先验排除旋流零点。

## 4. 再看放大了 \(1/\sqrt\kappa\) 的梯度

只知道 \(\mathcal W\) 近常数无法控制主稿 (7) 的最后一项。令 \(H=\nabla_y\psi/\sqrt\kappa\)。第三节的局部下界及 (A4) 给 \(H\) 局部时空 \(L^2\) 界。直接微分 (A3) 得
\[
 (\partial_\tau+U\cdot\nabla_y-\Delta_y)H
   =-(\nabla_y U)^{\mathsf T}H-c_i H
     -\psi\,\frac{\nabla_y c_i}{\sqrt\kappa},
 \qquad (\nabla_y U)_{kl}=\partial_l U_k .
 \tag{A5}
\]
外加项及其空间导数为 \(O(\sqrt\kappa)\)，\(\nabla_y U\to0\)。用第三节的内部估计可再取子列得到局部一致收敛。因此
\[
     \nabla_y\mathcal W/\sqrt\kappa
       =2e^{-2(\mathcal N(t)-\mathcal N(s_i))}\psi H
       \longrightarrow L(y,\tau),\qquad
   (\partial_\tau+\mathbf b\cdot\nabla_y-\Delta_y)L=0.
\]
(S4) 与轨线收敛给出任一二进 \(R\ge1\) 上的统一增长界
\[
       \int_{-R^2}^{e+\epsilon_0/4}
       \int_{|y-\mathbf b\tau|<R}|L(y,\tau)|^2dy\,d\tau
        \le K_*R^6 .
        \tag{A6}
\]
可对内部紧集先取极限再穷尽，常数不随 \(R\) 改变。

设 \(\widetilde L(y,\tau)=L(y+\mathbf b\tau,\tau)\)，则为古热解。任取 \(\tau_0\le e\) 及 \(y_0\)，当 \(R\) 充分大，顶点为 \((y_0,\tau_0)\) 的半径 \(R/2\) 后向抛物柱落在平移后的 (A6) 内。热方程的内部梯度估计在三维给
\[
       |\nabla\widetilde L(y_0,\tau_0)|
         \le C R^{-1-5/2}(K_*R^6)^{1/2}
         =C\sqrt{K_*}\,R^{-1/2}.
\]
可由单位柱能量估计后缩放，或对梯度平方用热次解均值不等式配合一次能量估计。令二进 \(R\to\infty\) 得空间梯度为零，再用热方程得 \(L\) 在时空中为常数。估计同样适用于稍大于 \(e\) 的固定时间，故局部一致收敛覆盖移动端点。由此得到[主稿 (7)](proof.md)所需全部结论。
