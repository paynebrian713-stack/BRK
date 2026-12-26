# 维持原有形状和改变形状，哪一部分真的有用

2026-12-26 · NS-01 · [判断](README.md) · [真实滞后 (16)–(22)](delay.md) · [符号例子](example.md)

## 1. 把滞后核积完

令 \(W_\sigma(\rho)=(\sigma^2-\rho^2)_+/2\)，
\(W_\sigma^\tau=e^{\tau\Delta_2}W_\sigma\)，\(\Delta_2=\partial_{\rho\rho}+\rho^{-1}\partial_\rho\)。对上页 \(N_\sigma\) 有
\[
 \boxed{\quad N_\sigma(\tau,\rho)=-\partial_\tau W_\sigma^\tau(\rho),
 \qquad \int_0^\infty N_\sigma(\tau,\rho)d\tau=W_\sigma(\rho).\quad}    \tag{23}
\]
证明可直接算四维径向势
\[
 g(\rho)=\begin{cases}
 \sigma^2/4-\rho^2/8,&\rho\le\sigma,\\
 \sigma^4/(8\rho^2),&\rho>\sigma .
 \end{cases}
\]
其值和一阶导数在截口连续，\(-\Delta_4 g={\bf1}_{\rho<\sigma}\)，
\((2+\rho\partial_\rho)g=W_\sigma\)。算子恒等式
\((2+\rho\partial_\rho)\Delta_4=\Delta_2(2+\rho\partial_\rho)\)
使 \((2+\rho\partial_\rho)e^{\tau\Delta_4}g=W_\sigma^\tau\)。
可由光滑径向逼近和有界热方程唯一性得到，或直接用高斯分部积分。对 \(\tau\) 求导得第一式。第二式用紧支撑的 \(W_\sigma\) 在二维热流下趋零。由上页的短时界和四维热核的大时间界，逐点滞后积分收敛。

特别地，对固定 \(\rho>\sigma\) 有
\(\int_0^h N_\sigma d\tau=-W_\sigma^h<0\)，而 \(\int_h^\infty N_\sigma d\tau=W_\sigma^h>0\)。筒外同一数值的对流项在全部滞后上净贡献为零。有限截段仍留边界，下一节显式保留。式 (23) 针对 (21) 的主核，未宣称整个真解的外源可以删除。

## 2. 真实更新项的符号

在 [条件 (19)](delay.md) 下取式 (20) 的同批分量。下式每项都与同一 \(D_*(t,\zeta)\) 配对，积分过 \(t\in I_l\) 和全空间 \(d\mu\)。设
\[
 \begin{split}
 F_J&=-\int_{I_l}\!\int a_z(t) W_\sigma D_*(t)d\mu dt,\\
 U_J&=\int_{I_l}\int_0^h\!\int
         \partial_t a_z(t-\tau)\,W_\sigma^\tau D_*(t)d\mu d\tau dt,\\
 B_J^h&=\int_{I_l}\!\int a_z(t-h) W_\sigma^h D_*(t)d\mu dt.
 \end{split}
\]
\(F_J\) 测试把较早的轴向对流全部换成接收时刻数值会留下什么。这里不要求各接收时刻的数值彼此不变。\(U_J\) 是实际时间变化在固定空间坐标下的读数。对 (23) 作时间分部积分可得精确等式
\[
 -\int_{I_l}\!\int_0^h\!\int a_z(t-\tau) N_\sigma D_*(t)d\mu d\tau dt
       =F_J+U_J+B_J^h .                                            \tag{24}
\]
注意右侧时间导数项为正号。所有时间在正则前缀内，先在正滞后积分后令下限趋零即可。也可用
\[
 U_J=\int_{I_l}\!\int_0^h\!\int
   [a_z(t)-a_z(t-\tau)] N_\sigma D_*(t)d\mu d\tau dt
  +\int_{I_l}\!\int [a_z(t)-a_z(t-h)]W_\sigma^hD_*(t)d\mu dt .
\]
这一版本只读速度和一阶空间导数。两式不重复相加。

再由 (2) 前的不可压条件，将 \(a_z=\rho^{-1}\partial_\rho(\rho v b)+\partial_\zeta(b^2)\) 分部积分得
\[
 \boxed{\quad F_J=
  \int_{I_l}\!\int_{\rho<\sigma}
   \left[-\rho v b\,D_*(t)+\tfrac12(\sigma^2-\rho^2)b^2
                      \partial_\zeta D_*(t)\right]d\mu dt .\quad}    \tag{25}
\]
\(W_\sigma\) 在截口为零，不另加通量。这两种速度乘积的符号均取自真实接收。公式中第二项允许轴向速度平方在恰当位置给出正功。

## 3. 有限回看后仍须保留多少

置 \(p_h=h/\sigma^2=k m_J\)。当 \(p_h\ge1\)，二维高斯给
\[
 |W_\sigma^h|\le C\sigma^2 p_h^{-1}
                   \exp[-c(\rho/\sigma)^2/p_h] .
\]
由 [径向界 (13)](transfer.md) 和 Cauchy–Schwarz，
\[
 \frac{|B_J^h|}{\lambda}
   \le C m_J\frac{1+\sqrt{\log p_h}}{\sqrt{p_h}}\,
                    \sqrt{\beta(\alpha+\chi)}.                     \tag{26}
\]
事实上，对 \(v b_\rho\) 用 \(v\) 的径向一致二范数，对 \(b b_\zeta\) 用 (13) 的第一式。高斯按 \(\rho d\rho\) 的二范数给 \(\sigma\sqrt{p_h}\)，其中的对数权再付 \(C(1+\sqrt{\log p_h})\)。轴向接收用 \(C d^{-5}\)，最后 \(I_l-h\subset I\)。这个常数不依赖 \(k\)。

取 \(k\) 足够大而固定，因为 \(m_*\le m_J\le1/c_A\)，(26) 可低于 \(\gamma/8\)。在 (9) 同时留出 \(\gamma/8\) 的误差。由 (15)、(21) 在固定 \(k\) 下的整窗误差 \(o(\lambda)\) 和 (24)，得到
\[
 \boxed{\qquad F_J+U_J\ge \gamma\lambda/2 .\qquad}                 \tag{27}
\]
这个 \(k\) 可以和 (20) 一次选定，在同一批分量上同时检验。若 \(F_J\le\gamma\lambda/4\)，则 \(U_J\ge\gamma\lambda/4\)。若 \(U_J=o(\lambda)\)，则必须由 (25) 两项合计给出至少 \((\gamma/2-o(1))\lambda\)。

对 \(\rho>\sigma\) 单独使用 (24)，(26) 也成立。因那里的 \(F_J=0\)，若该域在 (24) 左侧确实承担固定正份额，则相应区域必须有带符号时间变化或有限回看边界项。把 \(k\) 取得足够大可以压小边界估计，实际份额须在该 \(k\) 下检验。不能先在较短窗口断言份额，再假定扩大窗口后不变。

**解释边界。** 这是同一条历史中两个可独立计算的量的比较。输运、平移、变形和振幅变化都可能影响 \(U_J\)。即使它很大，也没有鉴别物质来源的身份。反过来，固定形状的检验能给出正值，也不保证真实 NS 演化能长期保持这种形状。
