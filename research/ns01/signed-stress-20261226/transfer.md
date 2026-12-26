# 回到同一接收，将式 (22) 合成真实速度的二次项

2026-12-26 · NS-01 · [判断](README.md) · [记号 (1)–(6)](slice.md) · [时间分离](delay.md)

## 1. 精确重写与上轮剪切的比较

用 [固定子族](slice.md)。在正则前缀内取 \(h=k\eta^2\ell,\ k\ge1\) 固定，\(I_l=[s+h,u]\)，空时积分取零。记 \(D={\bf1}_{\rho<\sigma}D_0\) 为五维测试，以下 \(D\) 带时刻时指该测试，环带仍用源稿定义。对 \(w=t-\tau\) 置
\[
 \Psi=e^{\tau\Delta_5}D(t),\quad N=(2+\rho\partial_\rho)\Psi,\quad
 M=\rho\partial_\zeta\Psi,\quad
 \Delta_5=\partial_{\rho\rho}+3\rho^{-1}\partial_\rho+\partial_{\zeta\zeta}.
\]
对任意滞后集 \(S\subset(0,h]\) 用原场定义
\[
 T_J(S)=\int_{I_l}\int_S\int
         \omega(w)[v(w)N+b(w)M]\,d\mu d\tau dt .                   \tag{7}
\]
先在全空间计算，避免在对流项上凭空增加内部边界。由 \(G_t-\Delta_5G=-B\cdot\nabla G+\partial_\zeta(f^2/\rho^2)\)，在 \(t-h\) 以完整 \(G\) 重启。五维散度 \(2v/\rho\) 正好给出 \(N\) 的系数二，\(d\nu=\rho^3d\rho d\zeta\)。于是
\[
 C_0=\int_{I\setminus I_l}W_0dt+
 \int_{I_l}\langle G(t-h),\Psi(t,t-h)\rangle_\nu dt+
 T_J((0,h])+\int_{I_l}\int_0^h S_0(t,t-\tau)d\tau dt ,              \tag{8}
\]
其中 \(S_0=-\langle f^2(w)/\rho^2,\partial_\zeta\Psi\rangle_\nu\)。
[上轮式 (13)](../axial-moment-20261226/heat.md) 已控制显式源，例外权重 \(o(X)\) 外为 \(o(\lambda)\)。由同稿 (9)，在四维径向取一范数再用热核的一到二估计，
\(\|\Psi(t,t-h)\|_{2,\nu}\le C h^{-1}\sigma^4d^{-4}\sqrt{V(t)}\)。
由 [式 (5)](slice.md) 的直接界、\(I_l-h\subset I\)，得到
\[
 \frac{|C_0-T_J((0,h])|}{\lambda}\le o(1)
     +C_A\sqrt\alpha(\sqrt{q^e}+\sqrt q/k),
 \qquad q^e=\frac{\int_{I\setminus I_l}Vdt}{\lambda\ell}.             \tag{9}
\]
按[上轮早段估计](../axial-moment-20261226/energy.md)，
\(\sum Z_Jq^e\le16\sqrt{k}\eta X\)。故固定 \(k\) 时，除 \(o(X)\) 权重，可取 \(q^e\le\sqrt\eta\)。

**与原式 (22) 的关系。** 上轮的 \(\mathcal R_J(k)\) 使用带截断的轴向平均剪切 \(c\) 和真实源生成场 \(H\)。此处只在比较两种写法时用该选择。按[剪切稿 (20)–(22)](../axial-moment-20261226/shear.md) 与[早时齐次场界 (10)](../axial-moment-20261226/heat.md)，把 (8) 中的 \(T_J\) 换成 \(\mathcal R_J(k)\)，同时将旧入口核换成 \(\Psi^c\)，误差为 \(o(\lambda)\)，仍允许 \(o(X)\) 的例外。两种传播的显式源均在这个误差内。还须比较旧入口核，不能因两次重写都精确就认定个别项相同。

设 \(H_\sigma(\tau,\rho)=e^{\tau\Delta_4}{\bf1}_{\rho<\sigma}\)。由上轮 (21) 的 Fourier 比较和 (4)，
\[
 \|\partial_\zeta\Psi^c(\tau,\rho,\cdot)\|_{2,\zeta}
   \le C d^{-5}\sqrt{V(t)} H_\sigma(\tau,\rho),\qquad
 \int_0^\infty \sup_\rho \rho H_\sigma(\tau,\rho)d\tau\le C\sigma^3 .
\]
第二式在 \(\tau\le\sigma^2\) 用 \(C\sigma\)，在其后用 \(C\sigma^4\tau^{-3/2}\)。因 \(\|c(w)\|_{L^2(\rho d\rho)}\le C\)，以 \(c\partial_\zeta\Psi^c\) 为源用自由热收缩得
\(\|\Psi^c(h)-\Psi(h)\|_{2,\nu}\le C\sigma^3d^{-5}\sqrt{V(t)}\)。因此
\[
 \frac{|\mathcal R_J(k)-T_J((0,h])|}{\lambda}
        \le o(1)+C m_J\eta\sqrt{q\alpha}.                          \tag{10}
\]
这比较的是整个时窗。下文较小滞后集的分配采用 (7)，未将其逐项等同于剪切写法。

## 2. 径向与轴向抵消后的量

记真实子午对流的两个分量
\[
 a_r=v v_\rho+b v_\zeta,\qquad a_z=v b_\rho+b b_\zeta .
\]
\(a_z\) 是轴向速度的对流项，不含时间导数。对每个 \(\tau>0\)，有
\[
 \boxed{\quad
 \int\omega(vN+bM)d\mu=\int(-a_z N+a_r M)d\mu .\quad}               \tag{11}
\]
因为 \(v\omega=-a_z+\partial_\zeta |B|^2/2,\ b\omega=a_r-\partial_\rho |B|^2/2\)，且
\(\partial_\zeta N=\rho^{-1}\partial_\rho(\rho M)\)。
两项中的动能梯度积分精确相消，轴端 \(\rho M=O(\rho^2)\)。分开取正部会丢失这个相消。下文记 \(T_z,T_r\) 分别为右侧两项按 (7) 积分。保留两个分量，直到能控制剩余项。

## 3. 轴向分布的实际费用

不能在一般轴对称解上把接收的轴向长度设成 \(d\)。为保留可能很大的平均轴向速度，置
\[
 \bar b_\sigma(w,\zeta)=\frac2{\sigma^2}\int_0^\sigma \rho b(w,\rho,\zeta)d\rho,
 \quad B_\sigma(w)=\|\bar b_\sigma(w,\cdot)\|_{2,\zeta}^2,\qquad
 \chi=\frac{\eta^4}{\lambda\ell}\int_I B_\sigma(w)dw .               \tag{12}
\]
\(\chi\) 与上一页的 \(\alpha,\beta\) 一样是实测比值。\(\bar b_\sigma\) 按半径平均，依赖轴向位置。它与上轮取轴向平均的 \(c\) 不同。对 \(y=\rho/\sigma>0\)，有
\[
 \|b(\rho)\|_{2,\zeta}
   \le\sqrt{B_\sigma}+C(1+\sqrt{|\log y|})\sqrt Y,\qquad
 \|v(\rho)\|_{2,\zeta}\le 2^{-1/2}\sqrt{A_z}.                        \tag{13}
\]
第一式由 \(\|b(\rho)-b(r)\|_{2,\zeta}\le\sqrt{|\log(\rho/r)|}\|b_\rho\|_2\)
对 \(0<r<\sigma\) 加权平均得到。第二式由
\(v=-\rho^{-1}\int_0^\rho r b_\zeta dr\) 得到。没有使用轴向支撑假设。

若 \(\chi\) 很大，平均轴向速度必须延伸到哪些半径也有约束。将两个圆盘平均的变量同时缩放，由同一径向差界和 Minkowski，对 \(L_0\ge1\) 有
\[
 \left(\frac{\eta^4}{\lambda\ell}\int_I\|\bar b_{L_0\sigma}\|_{2,\zeta}^2dt\right)^{1/2}
   \ge\sqrt\chi-\sqrt{\alpha\log L_0}.
\]
取 \(L_0=\exp(\chi/(4\alpha))\)，对 \(\alpha>0\) 用圆盘平均的 Cauchy–Schwarz 得
\[
 \boxed{\quad
 \int_I\!\int_{\rho<L_0\sigma} b^2d\mu dt
      \ \ge\ \tfrac18\sigma^2\lambda\ell\eta^{-4}
                    \chi\exp(\chi/(2\alpha)).
 \quad}                                                           \tag{14}
\]
左侧至多 \(q\ell\|\mathbf u(a)\|_2^2\)，因 \(|I|\le q\ell\)。这限制大均速分支。当前面的尺度因子很小时，仍不能据此推出 \(\chi\) 统一有界。这是同一时段的动能积分，不能同耗散相加。

## 4. 对流项中的径向余量

写 \(x=\tau/\sigma^2,\ y=\rho/\sigma,\ H=k/c_A\)。对 \(0<x\le H\)，存在 \(c_H>0\) 使
\[
 |\partial_\zeta^j\Psi|\le C_H d^{-5-j}e^{-c_H y^2}\quad(0\le j\le2).
\]
由[上轮核 (8)](../axial-moment-20261226/heat.md) 在 \(d<r<R<1\) 上的轴向导数一范数 \(C_j r^{-3-j}\)，乘 \(P\le C r^{-4}\) 再积 \(rdr\) 得到初始上界。轴向热流收缩，四维热核从半径 \(\sigma\) 的支撑给出径向尾部。常数可依固定 \(H\)。

对 (11) 的 \(a_r M\)，将其中 \(b v_\zeta M\) 沿轴分部积分，精确得到
\[
 \int a_r M\,d\mu=\int(v v_\rho M-v b_\zeta M-v b M_\zeta)d\mu.
\]
由 \(\|\rho M\|_\infty\le C_H\sigma^2 d^{-6}\)，前两项合计受 \(C_H\sigma^2 d^{-6} A_z\) 控制。第三项用 (13) 及 \(\int_0^\infty y^2(1+\sqrt{|\log y|})e^{-c_Hy^2}dy<\infty\)，至多 \(C_H\sigma^3d^{-7}\sqrt{A_z(Y+B_\sigma)}\)。固定滞后下 \(I_l-\tau\subset I\)。积时和滞后后，对任意 \(S\subset(0,h]\)，
\[
 \boxed{\quad
 \frac{|T_r(S)|}{\lambda}
    \le C_H m_J\,\eta^2\left(\beta+\sqrt{\beta(\alpha+\chi)}\right).
 \quad}                                                           \tag{15}
\]
当 \(\alpha,\beta,\chi\) 均有固定上界时，此项为 \(o(\lambda)\)。因而原来的两项合并后，要看的是 \(-a_z N\) 的联合符号。若费用过大，不能无条件删去 \(T_r\)。
