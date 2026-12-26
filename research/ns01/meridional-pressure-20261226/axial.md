# 用每个时间段的真实耗散选择轴向尺度，回到原 \(1/8\) 检验

2026-12-26 · NS-01 · [摘要](README.md) · [方程与记号](pressure.md) · [加权源检验](gates.md)

[上一页](gates.md) 的平方费用有一个缺点。源 \(J=(u^\theta/r)^2\) 可以很大，但真正生成涡量的是 \(\partial_z J\)。以下保留它的轴向变化，直接测量原四次增长。这里使用独立的估计，不把压力比较中的费用和本页的梯度费用相加。

## 1. 原来的接收分布和真实演化

沿用[原四次式 (1)](../joint-quartic-reception-20261225/proof.md)，只考虑非零旋流。记
\[
 V=\int f^4d\mu,\qquad W_4=f^2/\sqrt V,\qquad
 \mathcal N=\tfrac14\log(V/V(a)),\qquad \mathcal D=\int|\nabla W_4|^2d\mu .
\]
这里 \(\int W_4^2d\mu=1\)。令 \(\mathcal U G=\partial_z(-\Delta_5)^{-1}G\)，提升时把半径看成四个横向坐标的模，保留轴向 \(z\)。由[式 (3) 前的旋度关系](pressure.md) 及 \(w=-v\)，
\[
 \mathcal U G=w/r,\qquad
 \mathcal N'=\int(\mathcal U G-r^{-2})W_4^2d\mu-\tfrac34\mathcal D .
                                                                    \tag{23}
\]
正号对应向内方向。实际 \(G=\omega/r\)。这一反演由
\((-\Delta_3+r^{-2})(r q)=r(-\Delta_5)q\) 得出。\(w/r\) 在五维平方可积，故无自由调和项。下文每次只拆 \(G\)，真实漂移和 \(W_4\) 都不换。

令 \(\mathcal S(t,s)\) 表示[式 (7)](transport.md) 的无源演化。对初始输入 \(q\) 及 \(\tau=t-s>0\)，下面所有一、二、六范数均用 \(d\mu\)。取任一有效轴对称三维 Sobolev 常数 \(C_S\)，即 \(\|p\|_6\le C_S\|\nabla p\|_2\)，已含角度归一化。则
\[
 \|\mathcal S(t,s)q\|_1\le\|q\|_1,\quad
 \|\mathcal S(t,s)q\|_\infty
       \le (3C_S^2/\tau)^{3/2}\|q\|_1.                            \tag{24}
\]
证明先对光滑紧支撑输入。真实输运按物理测度无散。对 \(p\ge2,\ y=\mathcal S(t,s)q\)，测试 \(|y|^{p-2}y\) 得
\[
 (\|y\|_p^p)'\le-\frac{4(p-1)}p\|\nabla |y|^{p/2}\|_2^2 .
\]
提升扩散的额外轴端项为 \(-2\int |y(0,z)|^pdz\)，可以丢掉。用光滑凸逼近 \(\sqrt{y^2+\epsilon^2}-\epsilon\) 同样得一范数收缩。在长度 \(d>0\) 的子段上，用
\(\|\phi\|_2^{10/3}\le C_S^2\|\phi\|_1^{4/3}\|\nabla\phi\|_2^2\)
和低一档范数收缩，积分标量不等式得
\[
 \|y(t_0+d)\|_p\le(3C_S^2/(4d))^{3/(2p)}\|y(t_0)\|_{p/2}.
\]
取 \(p=2^j,\ d=\tau 2^{-j},\ j\ge1\)，各段首尾相接，再用该档收缩到公共终点。因 \(\sum 2^{-j}=1,\ \sum j2^{-j}=2\)，得到 (24)。截断和逼近同[输运稿](transport.md)，一范数收缩允许延拓到 \(L^1\) 输入。本证明没有使用漂移大小的统一先验界。

## 2. 近时源与久远源的两种读法

对轴对称标量 \(q\)，把同一半径函数也看成三维函数。五维 Newton 核 \(1/(8\pi^2|X-Y|^3)\) 的轴向导数给
\[
 |\mathcal U q(x)|\le\frac{3}{4\pi}\int_{\mathbb R^3}
                                 \frac{|q(y)|}{|x-y|^2}dy.       \tag{25}
\]
确实令 \(d^2=(r-\rho)^2+(z-\zeta)^2+2r\rho(1-\cos\theta)\)。五维角积分为 \(4\pi\sin^2\theta\,d\theta\)，\(0<\theta<\pi\)。用 \(|z-\zeta|\le d,\ \rho^2\sin^2\theta\le d^2\)，将 \(\rho^3\sin^2\theta\,|z-\zeta|/d^5\) 压到 \(\rho/d^2\)。三维角积分为 \(2\int_0^\pi\)，即得常数。

由平移的三维 Hardy 不等式
\(\int|\phi(x)|^2/|x-y|^2dx\le4\int|\nabla\phi|^2dx\)，有
\[
 \int|\mathcal U q| W_4^2d\mu\le 6\|q\|_1\mathcal D .              \tag{26}
\]
Hardy 式由 \(\operatorname{div}((x-y)/|x-y|^2)=|x-y|^{-2}\) 分部积分及 Cauchy–Schwarz 得到。这里使用三维到点的距离，没有使用二维到轴的 Hardy 式。常数 \(6\) 来自 \(3/(4\pi)\)、Hardy 系数 \(4\) 和输入角度 \(2\pi\)。

另一方面，把 (25) 在距离 \(R\) 处分开，得到 \(3R\|q\|_\infty+3\|q\|_1/(2R^2)\)。代入 (24) 及 \(R^2=\tau/(3C_S^2)\)，即有
\[
 \|\mathcal U\mathcal S(t,s)q\|_\infty
       \le C_H(t-s)^{-1}\|q\|_1,\qquad C_H=27C_S^2/2 .             \tag{27}
\]
入口 \(G(a)\) 不必属于 \(L^1\)。在固定正时间它有界且在 \(L^2(d\mu)\) 中，来自正则性及轴商控制。无源传递保持这两项有界，(25) 在单位球内用上确界，在外部用平方积分，故入口贡献为 \(O_a(1)\)，时间积分也有界。同样可把任一固定早段的真实场收至一个新的固定入口。

## 3. 一个可以按段使用的临界检验

记 \(h(t)=T_*-t,\ h_n=2^{-n}(T_*-a),\ t_n=T_*-h_n,\ I_n=[t_n,t_{n+1})\)，\(S(T)=\log((T_*-a)/h(T))\)。令 \(q(s)\) 是 (7) 右侧的一部分，已含轴向导数，从零入口演化。若
\[
                \int_{I_n}\|q(s)\|_1ds\le\delta
\]
对每一段成立，记 \(G_q(t)=\int_a^t\mathcal S(t,s)q(s)ds\)，那么
\[
 \boxed{\quad
       \int|\mathcal U G_q(t)|W_4^2d\mu
                     \le12\delta\mathcal D(t)+2C_H\delta/h(t) .
       \quad}                                                    \tag{28}
\]
在 \(t\in I_n\)，当段已发生部分和上一段共不超过 \(2\delta\)，用 (24)、(26)。在 \(j\le n-2\) 时，\(t-s\ge h_j/4\)，故由 (27) 费用不超过
\(4C_H\delta\sum_{j\le n-2}h_j^{-1}\le 2C_H\delta/h_n\le2C_H\delta/h(t)\)。早期缺段按空集处理。若仅从某一固定段开始满足条件，可从该段起点使用零入口估计，固定先前部分由 (24)、(27) 在晚期控制，或用上述真实入口处理。

定义
\[
    \delta_*=\min\{1/16,\ 1/(16C_H)\},\qquad
    T_n^{\rm ax}=\int_{I_n}\int |\partial_z[(f/r)^2]|\,d\mu ds ,
\]
其中绝对值内始终表示 \(\partial_z[(f/r)^2]\)。若 \(T_*\) 为首次奇异，则
\[
               \limsup_{n\to\infty}T_n^{\rm ax}\ \ge\ \delta_* . \tag{29}
\]
否则选严格小于 \(\delta_*\) 的 \(\delta\) 控制所有充分晚段。以 \(q=\partial_z J\) 用 (28) 及固定入口界，则 (23) 中剩余梯度系数 \(3/4-12\delta>0\)，且
\(\mathcal N(T)\le C_a+2C_H\delta S(T)\)。因 \(2C_H\delta<1/8\)，与[原必要增长](../joint-quartic-reception-20261225/proof.md) 矛盾。式 (29) 不要求每个晚段都有大变化。仅有总变差无穷还不能保证 (29)。

## 4. 用同段不可重复的真实耗散选择尺度

以下给出一项有符号结论，强于仅要求局部变化大。令
\[
 e_n=\int_{I_n}\int\{(f/r)^2+|\partial_z f|^2\}d\mu ds,\qquad
 \sum_n e_n\le E_a/2 .
\]
这是全场动能耗散中两项在不交时间段上的积分，每段只数一次。选任一非负光滑紧支撑的一维核 \(\varphi\)，支撑在 \([-1,1]\)，积分为一，\(\varphi_\ell(z)=\varphi(z/\ell)/\ell\)，\(C_\varphi=\max(1,\|\varphi'\|_{L^1})\)。先固定 \(0<\delta<\delta_*\)，令
\[
       \ell_n=C_\varphi e_n/\delta,\qquad
       J_{\rm rem}=\mathbf1_{\{r<\ell_n\}}
                     (J-\varphi_{\ell_n}*_z J),\quad s\in I_n .     \tag{30}
\]
若 \(e_n=0\)，该段源全为零，取余项零。于是 \(\sum_n\ell_n<\infty\)。所选长度依赖整个时间段，是事后分解。原始方程从未因选择尺度而改变。

对外侧 \(r\ge\ell_n\) 用
\[
 |\partial_z J|\le r^{-1}\{(f/r)^2+|\partial_z f|^2\}.
\]
内侧的平均项用 \(\|\partial_z\varphi_{\ell_n}\|_1\int J dz\) 控制轴向一范数。两侧为空间不交部分，故
\[
       \int_{I_n}\|\partial_z(J-J_{\rm rem})\|_1 ds
           \le C_\varphi e_n/\ell_n=\delta .                    \tag{31}
\]
切口仅依赖半径和时间，源只取轴向导数，未遗漏轴向边界项。这里只对输入切分，绝不把 \(\mathbf1_{\{r<\ell_n\}}G\) 当作输运解。所有段从同一个 \(a\) 接续，在换段时不置零。有限正规前缀上只有有限个相关段，输入可以按 (24) 的收缩逼近。

令 \(G_{\rm rem}\) 从 \(a\) 的零入口起，用 \(\partial_z J_{\rm rem}\) 及真实漂移生成。沿满足 \(\mathcal N(T)\ge(1/8-o(1))S(T)\) 的同一列终点，由 (23)、(28)、(31) 得到
\[
 \boxed{\quad
 \int_a^T\!\left[
     \int(\mathcal U G_{\rm rem}-r^{-2})W_4^2d\mu
           -(3/4-12\delta)\mathcal D\right]dt
          \ge(1/8-2C_H\delta-o(1))S(T).
 \quad}                                                         \tag{32}
\]
这是对全段真实接收的必要条件。保留了 \(-r^{-2}\)、剩余原梯度和反向贡献。两项损失都可由预定的 \(\delta\) 控制，代价是放大 (30) 的固定倍数。例如取 \(\delta=\delta_*/4\)，仍须至少留下 \((3/32-o(1))S\)，梯度系数至少 \(9/16\)。没有声称被去掉的部分本身为 \(o(S)\)。

同一取值还给
\[
   \limsup_n\int_{I_n}\int_{r<\ell_n}
        |\partial_z(J-\varphi_{\ell_n}*_z J)|\,d\mu ds
                       \ge 3\delta_*/4 .                        \tag{33}
\]
这由 (29)、(31) 的三角不等式得出。(33) 对幅度必要，(32) 进一步要求轴向反差经输运和反演后符号正确。不能把这两项当成两份收入。

## 5. 这一步是否得到耗散矛盾

没有。\(e_n\) 确实可加且总和有限，但 (30) 允许每段在越来越小的半径和轴向尺度上产生反差。按 NS 缩放 \(u_\lambda(x,t)=\lambda u(\lambda x,\lambda^2t)\)，相应段上的 \(e_n\) 和 \(\ell_n\) 都乘 \(\lambda^{-1}\)，\(T_n^{\rm ax}\) 则不变。因此不能只凭每段都要求固定无量纲代价便推出 \(\sum e_n=\infty\)。尚需检查同父解能否把这些越来越小尺度上的反差持续传到原四次接收中。式 (32) 与 [子午压力检验](gates.md) 适用于相同的假想奇异报告，但没有证明它们挑出同一批来源。
