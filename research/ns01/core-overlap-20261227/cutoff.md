# 同一层内轴向导数的误差

2026-12-27 · NS-01 · [两种读法 (36)–(41)](shear.md) · [判断](README.md)

## 1. 两条梯度界

第一行的 \(p_c=\min(P[\bar a],R)\)。在 (8) 中取 \(b_1=\bar a\ge0\)，用截顶函数 \(\min(P,R)\) 测试。其原函数在零为零且非负，终端与输运的处理和 (9) 一致。得
\[
            \int (|\partial_D p_c|^2+\eta^2s^2|\partial_y p_c|^2)
                     d\Gamma\le R\int m\,d\Gamma\le C .              \tag{42}
\]
先在盒内对光滑逼近测试，截顶可用光滑非减逼近，增大盒后用局部二范数弱下半连续性。逐分量 \(\bar a\) 可能在 \(D\to-\infty\) 不一致有界，但它非负且逐盒有界。第二行的 \(p_c\) 常数也满足此界。

设 \(j=\sigma^2 u^\theta/d\)。由[原角涡量方程与费用 (4)–(5)](../axial-drift-20261227/setup.md)，
\[
     \mathscr A h=-\varepsilon\partial_y(j^2),\qquad
     \int j^4 d\Gamma\le C\eta^8,\qquad h=\varepsilon\Omega .         \tag{43}
\]
确实 \(\mathscr A=-s^2{\cal L}\)。置 \(M_i=L K_i e^{2d_i}\)，定义凸函数 \(\Phi_i\) 使
\[
 \Phi_i(0)=\Phi_i'(0)=0,\quad
 \Phi_i''(u)=\frac1{1+(u/M_i)^4},\qquad
 0\le\Phi_i(u)\le C\min(u^2,M_i|u|).
\]
设 \(I_i'\) 将 \(I_i\) 两端各扩一，记 \(\alpha_i',\beta_i',c_i'\) 为 \(D\in I_i'\) 全时段上 \(F^2,\ W^2/s^2,\ \eta^{-8}j^4\) 对 \(d\Gamma\) 的积分。各自求和有界。定义
\[
    G_i=\int_{Q_i}\Phi_i''(h)\eta^2s^2 |h_y|^2d\Gamma .
\]
则
\[
    G_i\le C\left(e^{4d_i}\alpha_i'
           + M_i e^{d_i}\sqrt{\alpha_i'\beta_i'}
           +\eta^6 e^{2d_i} c_i'\right).                            \tag{44}
\]
证明取乘积截断 \(0\le b\le1\)，在 \(Q_i\) 为一，支撑在 \(I_i'\) 和 \(\tau\ge P/(8L)\)，径向一二阶导数有界，\(|b_\tau|\le CL/P\)，不截轴向。由 (43)
\[
 \mathscr A\Phi_i(h)=
 -\varepsilon\Phi_i'(h)\partial_y(j^2)
       +\Phi_i''(h)(|h_D|^2+\eta^2s^2 |h_y|^2).
\]
乘 \(b\) 积分，把左侧算子移到截断上。得到
\(b_{DD}+(2-W)b_D+s^2 b_\tau\)，另有 \(\tau=H\) 的非正边界项。用 \(\Phi_i(h)\le Ch^2\) 估计不含 \(W\) 的项，用 \(\Phi_i(h)\le CM_i|h|\) 和 \(|W h|=e^D F|W|/s\) 估计其余项。源项沿 \(y\) 移一次导数，吸收一半带 \(b\) 的轴向梯度积分，另付
\(C\eta^{-2}\int b\,j^4/s^2\,d\Gamma\le C\eta^6 e^{2d_i}c_i'\)。
这就证明 (44)。本页的分部积分均在单个正则前缀的离轴有界半径段进行，可先加轴向截断后放宽。用 \(\Phi_i\le Ch^2,\ |\Phi_i'|\le |h|\)、该前缀速度有界及 (2)、(43) 处理外边项。

## 2. 对速度取原函数，保留符号

固定 \(D\in I_i\)，记
\[
 B(D,h,W,p)=\int_0^{W}T_i(D,h,w,p)\,dw .
\]
在 \(0\le p\le R\)，有
\[
 |B|\le C W^2,\qquad |B_p|\le C K_i |W|,\qquad
 |B_h|\le C\,\frac{s^2|W|}{L}\sqrt{\Phi_i''(h)} .                   \tag{45}
\]
前两式用 (37)，特别是 \(\psi(x)+x\psi'(x)\) 有界。对 \(h\) 求导时 \(w\) 消去，导数的绝对值至多 \(C p^2 s^2/L\)。它非零时 \(h>0\) 且 \(p s^2 h\le\delta L w\le 2\delta L K_i\)，故
\(p^2\le C\min(1,M_i^2/h^2)\le C\sqrt{\Phi_i''(h)}\)。沿 \(w\) 积分得到第三式。这个衰减处理了密度任意小而涡量任意大的情形。

因 \(\partial_y B=T_i W_y+B_h h_y+B_p\partial_y p_c\)，在 (39) 对 \(y\) 积分，第一式 (45) 和 \(W^2/s^2\) 可积保证总导数项消失。截顶的 \(p_c\) 用一维弱导数链式法则即可。用 (45) 及 Cauchy–Schwarz 得
\[
 |J_i|\le C\frac{\eta}{L}\sqrt{\beta_i'G_i}
       + C\eta K_i e^{2d_i}\sqrt{\beta_i' U_i},\qquad
 U_i=\int_{Q_i}\eta^2s^2|\partial_y p_c|^2d\Gamma .                 \tag{46}
\]
例如第一项将 \(|W||h_y|\) 分到 \(|W|/s\) 和 \(s|h_y|\)。第二项比第一项多出 \(s^{-2}\)，只用该层上界 \(e^{2d_i}\)。

## 3. 合计

令 \(K^{(a)}=\max_i K_i e^{a d_i}\)。由 (42)、(44)、(46)，
\[
 \sum_i |J_i|\le C\left[
   \frac{\eta e^{2d_*}}{L}+\frac{\eta^4 e^{d_*}}{L}
    +\frac{\eta}{\sqrt L}\sqrt{K^{(3)}}
    +{\bf1}_{\rm 第一行}\eta K^{(2)}\right].                        \tag{47}
\]
这里使用 \(\sum_i\sqrt{\alpha_i'\beta_i'}\le C\)，未加上层数乘子。\(d_*=\mu_*L+O(1),\ 0<\mu_*<1/8\)，前两项趋零。第一行后两项至多为
\(\sqrt{z\eta e^{d_*}}+zL\)，第二行只有 \(zL\)。这给出 (40)。所有导数项都在原同一历史上，未假设轴向黏性为一，未把逐层绝对值放进层内的有符号积分。
