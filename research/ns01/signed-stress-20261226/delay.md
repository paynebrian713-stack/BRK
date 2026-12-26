# 同号功至少隔了多久，实际来自哪里

2026-12-26 · NS-01 · [判断](README.md) · [单时刻 (1)–(6)](slice.md) · [同一时窗 (7)–(15)](transfer.md)

## 1. 截口最短滞后能给出的功

记 \(x=\tau/\sigma^2,\ y=\rho/\sigma\)。仍以 \(N\) 表示上页的真实热测试导数。对 \(0<x\le1\)，
\[
  \sup_{\zeta}|N|\le C d^{-5}\left[e^{-c y^2}
           +y x^{-1/2}e^{-c(y-1)^2/x}\right],\qquad
  \left(\int_0^\infty\sup_\zeta|N|^2\,\rho d\rho\right)^{1/2}
              \le C\sigma d^{-5}(1+x^{-1/4}).                      \tag{16}
\]
第一式可调整常数与高斯指数。对 \(\nabla_{x'}\Psi\) 先在四维初值上求分布导数。内部光滑项受 \(C d^{-6}\) 控制，与热核卷积后乘 \(\rho\) 可由第一项吸收。另一项为半径 \(\sigma\) 球面上的跳跃，密度至多 \(C d^{-5}\)。球面和任一半径 \(l\) 的球的交面积至多 \(C l^3\)，由局部图表示或球冠角积分得到。将高斯的一半留给球面距离，另一半按 \(\sqrt\tau\) 倍数的球壳积分，给出 \(C\tau^{-1/2}e^{-c(\rho-\sigma)^2/\tau}\)。第二式对 \(y\,dy\) 积分，跳跃层只有 \(O(\sqrt x)\) 的有效厚度。直接用梯度上确界会损失这个因子。

在 (7) 直接估计极短滞后。对 \(\omega vN\)，用 (13) 的径向一致 \(v\) 界和 (16)，绝对积分至多
\(C\sigma d^{-5}(1+x^{-1/4})\sqrt{Y A_z}\)。
对 \(\omega b M\)，用 (13) 和上页 \(M\) 的高斯界，至多
\(C\sigma^2 d^{-6}\sqrt{Y(Y+B_\sigma)}\)。
固定 \(\tau\) 后先积 \(t\)，再积 \(0<\tau<\min(h,\varepsilon\sigma^2)\)。得
\[
 \boxed{\quad
 \frac{|T_J((0,h]\cap(0,\varepsilon\sigma^2))|}{\lambda}
 \le C m_J\left[
   \varepsilon^{3/4}\sqrt{\alpha\beta}
     +\varepsilon\sqrt{\alpha(\alpha+\chi)}\right],\qquad
          0<\varepsilon\le1 .
 \quad}                                                           \tag{17}
\]
该上界也控制这里两项分别取绝对值的积分，不将其另记为收入。

即使只知 \(\alpha\le L\)，若这部分要达到 \(\gamma\lambda/4\)，也必须有
\[
         \beta\ge c\varepsilon^{-3/2}
        \qquad\text{或}\qquad
         \chi+L\ge c\varepsilon^{-2} .                              \tag{18}
\]
常数依赖 \(A,L,\gamma\) 及固定父解。第二种情形还受 (14) 约束。第一种情形在单切片下界 \(Z\gtrsim\eta^{-2}\) 之外，随允许的相对滞后缩小而加重。并未证明所有段都只能走这两种情形，较早的输入仍能起作用。

## 2. 滞后必须与扩散时间可比的一支

固定 \(\gamma,\delta>0\) 及 \(L<\infty\)。设受测分量中有一族合计 \(Z_J\) 至少 \(\delta X\)，每段同时满足
\[
  C_0\ge\gamma\lambda,\qquad \alpha\le L,\quad\beta\le L,\quad\chi\le L . \tag{19}
\]
这些是实测上界，并非一般首次奇异的后果。则可固定 \(k\) 足够大，再固定 \(\varepsilon>0\) 足够小。对其中合计至少 \(\delta X/2\) 的分量，在充分晚的报告有
\[
 0<\varepsilon\sigma^2<h=k\eta^2\ell\le H\sigma^2,\qquad
 \boxed{\quad T_z([\varepsilon\sigma^2,h])\ge\gamma\lambda/2 .\quad} \tag{20}
\]
证明如下。删掉 \(q>128/\delta\) 的分量最多损失 \(\delta X/4\)，再删上页 \(o(X)\) 的例外。式 (6) 还给出 \(m_J\ge m_*>0\)。由 (9)，可取 \(k\) 使包括早段在内的旧数据及源误差至多 \(\gamma\lambda/8\)。对 \(k\) 再加大到任一固定值也可如此做，例外按所选 \(k\) 计算。令 \(H=k/c_A\)。取 \(\varepsilon<\min(1,km_*)\) 使 (17) 至多 \(\gamma\lambda/8\)。式 (15) 在剩余时间上至多 \(\gamma\lambda/8\)。相减得到 (20)，还留有 \(\gamma\lambda/8\) 的余量。按 (10)，同批分量上的原剪切整窗配对也至少为 \((7\gamma/8-o(1))\lambda\)。

## 3. 正贡献的径向和轴向定位

令 \(D_*(t,\zeta)=D_0(t,0,\zeta)\)，即[原接收的两侧差](../axial-moment-20261226/moment.md)。在四维单位球上定义
\[
 {\cal N}(x,y)=(2+y\partial_y)e^{x\Delta_4}{\bf1}_{y<1},
 \qquad N_\sigma(\tau,\rho)={\cal N}(\tau/\sigma^2,\rho/\sigma).
\]
当 \(0< x\le H\)，有
\[
 |N-N_\sigma D_*(t,\zeta)|
     \le C_H\eta^2d^{-5}(1+x^{-1/2})e^{-c_H y^2}.                  \tag{21}
\]
确实，初始球内 \(D_0-D_*\) 的无穷范数至多 \(C(\sigma/d)^2d^{-5}\)。这是四维球平均消去一次项后，对二阶径向导数用轴向一范数和 \(P\le C r^{-4}\)。轴向热作用在 \(D_*\) 上的变化至多 \(C\tau d^{-7}\)，由二阶导数界。对两项均使用径向高斯及其梯度，乘 \(\rho\) 后付 \(C_H(1+x^{-1/2})\)。这证明了 (21)。

对 \(a_z=v b_\rho+b b_\zeta\)，从 (13) 和 Cauchy–Schwarz 有
\[
 \int e^{-c_H y^2}|a_z|d\mu\le
        C_H\sigma\sqrt{A_z(Y+B_\sigma)}.
\]
因此将 (20) 的 \(N\) 换成 \(N_\sigma D_*\) 的误差至多
\(C_H\lambda m_J\eta^2\sqrt{\beta(\alpha+\chi)}=o(\lambda)\)。
对 \(\varepsilon\le x\le H\)，\(|{\cal N}|\le C_{\varepsilon,H}e^{-c_H y^2}\)。限制上述加权对流积分到 \(y<c_0\) 时，(13) 给额外因子 \(C c_0(1+\sqrt{|\log c_0|})\)，到 \(y>C_0'\) 时有高斯小量。故存在固定 \(0<c_0<1<C_0'\)，在 (20) 同一批段上有
\[
 \boxed{\quad
 -\int_{I_l}\int_{\varepsilon\sigma^2}^{h}
   \int_{c_0\sigma<\rho<C_0'\sigma}
     a_z(t-\tau,\rho,\zeta)\,{\cal N}(x,y)D_*(t,\zeta)
       \,d\mu d\tau dt\ \ge\ \gamma\lambda/3 .
 \quad}                                                           \tag{22}
\]
这是有符号合计，未要求逐点、逐时刻同号。源在较早时刻可处于 \(\sigma\) 以外。式 (22) 的限制在 (11) 相消之后施加，没有把先硬切的对流场当成无散场。整个结论描述真实历史的一种积分表示，未确认某个粒子的年龄或切换了来源。
