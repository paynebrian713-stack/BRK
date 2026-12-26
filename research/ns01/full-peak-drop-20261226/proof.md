# 任意时长的旋流四次量回落都需要代价

2026-12-26 · NS-01 · [基准 f08b896](https://github.com/paynebrian713-stack/BRK/commit/f08b896a0c66af6e0715cb1d6814bf1a8098f364) · [概要](README.md) · [全部接收时刻](returns.md) · [原有符号功和预算](budget.md) · [复算](check.py)

本次为 AI 探索性解析候选，含上游依赖待独立复核。[上稿关于高位时间比例的估计](../inward-shell-flux-20261226/peaks.md) 在峰值过窄或后半段过长时可能趋零。这里从任意起始时刻重新启动一个径向权，直接控制整次下降。第一部分只用旋流方程和真实无散输运，不要求上游的首次奇异报告、特殊路径或限额。

## 1. 结论与范围

固定全空间黏性一、无外力、三维轴对称有旋流的光滑有限能量 NS 强解，无散初值属 \(H^k,\ k\ge3\)。取任意紧正规时间段 \([p,q]\subset(0,T_*)\)，其上 \(V>0\)。记
\[
 \begin{gathered}
 b=(u^r,u^z),\quad U=u^r/r,\quad U_\pm=(\pm U)_+,\quad
 f=u^\theta,\quad F=f^2,\quad d\mu=r\,dr\,dz,\quad
 V(t)=\int F^2\,d\mu,\quad W=F/\sqrt V,\quad \Pi=W^2,\\
 d\mathfrak R=\left(\int U_+\Pi\,d\mu\right)dt,\qquad
 dG_r=\|\partial_r W\|_{2,\mu}^2dt,\quad
 dG_z=\|\partial_z W\|_{2,\mu}^2dt,\quad \mathcal G=G_r+G_z,\\
 \mathcal C=\mathfrak R+\tfrac34\mathcal G,\qquad
 \mathcal D=\tfrac{17}3\mathfrak R+27G_r+4G_z\le36\mathcal C.
 \end{gathered}
\]
这里 \(p,q\) 是时间，\(G_z=G_z^W\)。\(\mathcal D\) 是原量的加权和，与涡量路径上的指数缺口无关。

**回落估计。** 对每个这样的区间，
\[
 \boxed{\quad V(p)\le \tfrac43 V(q)+\int_p^q V(t)\,d\mathcal D(t).\quad} \tag{1}
\]
特别地若 \(V(q)\le\lambda V(p)\)，\(0<\lambda<3/4\)，则
\[
 \mathcal D([p,q])\ge1-\tfrac43\lambda,\qquad
 \mathcal C([p,q])\ge(1-\tfrac43\lambda)/36.                       \tag{2}
\]
不要求区间内单调，也不要求峰值具有事先给定的持续时间。为由 (1) 得 (2)，取区间上任一最大值时刻 \(p_*\)，在 \([p_*,q]\) 重启 (1)，用 \(V(t)\le V(p_*)\) 后再除以 \(V(p_*)\)。直接用 \(V(p)\) 代替中间上界可能错误。

## 2. 从起点启动径向权

令 \(\Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}\)。由
\[
 (\partial_t+b\cdot\nabla-\Delta_3)f=-(U+r^{-2})f
\]
直接得到
\[
 (\partial_t+b\cdot\nabla-\Delta_3)F^2
             =-3|\nabla F|^2-4(U+r^{-2})F^2 .                    \tag{3}
\]
记 \(D_r=r\partial_r\)，\(d\nu=dr\,dz/r\)。对 \(t>p\) 置
\[
 s=\frac{r^2}{r^2+16(t-p)},\qquad w=4s-3s^2,\qquad
             M(t)=\int w F^2\,d\mu .
\]
在 \(t=p\) 令 \(w=1\) 对 \(r>0\) 成立。由 \(0\le w\le4/3\) 及起点的 \(L^4\) 连续性和支配收敛，\(M(p+)=V(p)\)。这个权在半径远大于 \(\sqrt{t-p}\) 时接近一，向内先升至 \(4/3\) 再降到零。稍高于一的部分对下述符号很重要。

对 (3) 以 \(w\) 测试。因 \(b\) 对 \(d\mu\) 无散，径向扩散为 \(r^{-2}D_r^2\)，得到
\[
 \begin{split}
 M'&=\int\chi(U_--U_+) F^2\,d\mu-3\int w|\nabla F|^2\,d\mu
                                    +\int QF^2\,d\nu,\\
 \chi&=4w-D_rw,\qquad Q=D_r^2 w-4w+r^2\partial_t w .
 \end{split}                                                      \tag{4}
\]
这里 \(D_r s=2s(1-s)\)，\(r^2\partial_t s=-16s^2\)。因此
\[
 \chi=8s+8s^2-12s^3,\qquad Q=-148s^2+248s^3-72s^4 .
\]
在 \([0,1]\) 上 \(\chi\ge4s\)。又 \(4w\le16/3\)，设 \(y=1-s\)，则
\(-D_rw=s(4y-12y^2)\le1/3\)，故 \(\chi\le17/3\)。即便向内输运很强，它在 (4) 中也有利于下界。\(Q\) 本身会变号。

## 3. 配方消去未受控的角向项

取 \(H=s^2(37-12s)\)。直接计算
\[
 D_r H=148s^2-220s^3+72s^4,\qquad Q+D_rH=28s^3 .
\]
因 \(s(37-12s)^2\) 在 \([0,1]\) 上非降，最大值为 \(625\)，有
\[
       Q+D_rH-H^2/23\ge(19/23)s^3 .
\]
对 \(d\nu\) 而言 \(D_r\) 反对称。交叉项 \(\int 2HF D_rF\,d\nu=-\int(D_rH)F^2d\nu\)，所以
\[
\begin{split}
 \int\{23|D_rF|^2+QF^2\}\,d\nu
 &=\int\left[23|D_rF+(H/23)F|^2+
                 (Q+D_rH-H^2/23)F^2\right]d\nu\\
 &\ge\tfrac{19}{23}\int s^3F^2\,d\nu .
\end{split}                                                       \tag{5}
\]
这一步同时用了随时间变化的测试函数和空间分部积分。没有假定二维径向的无权 Hardy 不等式。新增的 \(23\) 仅乘径向梯度。

用 \(\int |D_rF|^2d\nu=\int|\partial_r F|^2d\mu\) 及 \(3w\le4\)，由 (4)–(5) 得
\[
 \begin{split}
 M(q)+\int_p^q V\,d\mathcal D
 \ \ge\ V(p)&+\int_p^q\!\int\chi U_- F^2\,d\mu dt\\
             &+\tfrac{19}{23}\int_p^q\!\int s^3 F^2\,d\nu dt .
 \end{split}                                                      \tag{6}
\]
\(M(q)\le4V(q)/3\) 即得 (1)。式中尚有未写出的非负平方，(6) 的正项不能在别的上界中重复领取。

**边界与正则化。** 可先在 \(t\ge p+\varepsilon\) 上计算，在轴端、远径向和轴向加光滑截止。\(D_rw,D_r^2w,r^2w_t,H,D_rH\) 一致有界。固定正规前缀上 \(\int F^2d\nu\le\|f\|_\infty^2\|f/r\|_{2,\mu}^2\)，\(\int|\nabla F|^2d\mu\le4\|f\|_\infty^2\|\nabla f\|_{2,\mu}^2\)。轴对称光滑速度的三维梯度控制右边两种平方范数。径向截止取 \(D_r,D_r^2\) 一致有界，(4) 和 (5) 的径向截止误差由这些可积量在边界层的尾部控制，含 \(u^r/r\) 的项还可用 \(2|u^r|/r\le\|u\|_\infty^2+1/r^2\)。轴向截止误差以 \(F^2\) 可积及速度有界处理。先去掉空间截止，再令 \(\varepsilon\downarrow0\)。轴端在启动时刻的权没有连续延拓要求。

## 4. 应用到同一条涡量历史上的反复回落

若 \(V(q)\le e^{-4}V(p)\)，依次取从 \(V(p)\) 首次降至 \(e^{-j}V(p)\) 的四个时刻，\(1\le j\le4\)。每段用 (2) 且 \(e>8/3\)，得到
\[
            \mathcal D([p,q])\ge4(1-4/(3e))>2,\qquad
                 \mathcal C([p,q])>1/18 .                        \tag{7}
\]
这给[上稿峰值稿 §3](../inward-shell-flux-20261226/peaks.md) 一个独立于半峰时间比例 \(\rho_i\) 的下界。即使所有下降在峰顶附近极快完成，或最后一小段拖得很长，(7) 都成立。这个推论并不要求逐次证明 \(\rho_i\) 本身有正下界。

具体地，沿用[上稿主文 §1、3](../inward-shell-flux-20261226/proof.md) 的受测限额分支与快涨选择 \(D=e^{2\epsilon_TL+4}\)。若其快涨部分达到 \(cB\)，由[同端时间检验](../inward-shell-flux-20261226/budget.md) 可限于同一端在同一格 \(J\) 内有 \(n=\lfloor\kappa^{-1}e^{-128H_0}\rfloor\) 个不同细格留下正的时间积分的历史，仍满足该稿的必要配对量。实际噪声版本在同一条涡量轨道上。每两个相邻读数之间的峰顶到首次下降至 \(e^{-4}\) 倍的区间内部互不重叠，于是这些历史所在的每个 \(J\) 都满足
\[
                       \mathcal C(J)>(n-1)/18 .                 \tag{8}
\]
这是同一 \(J\) 上的单次要求。不同轨道、半径和格可能重用同一段下降，不能按记录条数把 (8) 相加。

[全前缀稿](returns.md) 直接从 (6) 给出另一种接法。它使用所有活跃环共用的时间划分，绕过逐轨道求和，并同时覆盖上轮的快涨部分和其余读数。两种论证使用同一预算。
