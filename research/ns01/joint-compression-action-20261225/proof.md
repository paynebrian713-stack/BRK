# 固定接收位置的实际压缩积分和早晚配对

2026-12-25，NS-01。基准 [aaac3d0](https://github.com/paynebrian713-stack/BRK/commit/aaac3d01255bc67a59f6ce562fa755650edc7e75)。[概要](README.md) · [解析引理](variation.md) · [复算](check.py)。以下为探索性解析候选，所用前稿结论和本次推导均待独立复核。

## 1. 同一条解、同一列报告

在三维全空间考虑无外力、黏性一、轴对称不可压 NS，光滑有限能量强解，无散初值属 \(H^k,\ k\ge3\)。假设 \(T_*\) 为有限首次奇异时刻。固定 \(0<a<T_*\)，取非零旋流分支，记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad d\pi_t=W^2d\mu,\quad X(t)=\|\nabla W(t)\|_{2,\mu},\\
 S(t)=\log\frac{T_*-a}{T_*-t},\qquad
 \mathcal N(t)=\tfrac14\log\frac{V(t)}{V(a)},\qquad
 \mathcal G(T)=\int_a^T X^2dt,\qquad B_T=S(T)+\mathcal G(T).
 \end{gathered}
\]
以下 \(S=S(T)\)，用原来的同一列 \(T\uparrow T_*\) 满足 \(\mathcal N(T)\ge(1/8-o(1))S\)。依据见[空间稿 §1](../joint-quartic-reception-20261225/proof.md)、[#414 的续解输入](../paired-production-review-20261214/proof.md)及 [Shahmurov v1 §3 的四次恒等式](https://arxiv.org/html/2610.24142v1#S3)。其中
\[
 \mathcal N'=\int(-u^r/r-r^{-2})d\pi_t-\tfrac34 X^2 .
 \tag{1}
\]

沿用 [#414 的生产纪录、层高与标签](../paired-production-review-20261214/renewal.md)。\(h_n=(T_*-a)4^{-n},\ t_n=T_*-h_n,\ I_n=[t_n,t_{n+1})\)。在晚块中，\(g_n^+\) 用真实子午漂移，从纪录 \(q_n\) 处的零入口和源 \(\partial_z((f/r)^2-L_n)_+\) 在五维扩散下生成。\(U_g=-\partial_z(-\Delta_5)^{-1}g_n^+\)，在该纪录以前取零。每个块内定义
\[
 v_1=-u^r,\qquad v_2=-rU_g,\qquad
 p=[\min(v_1,v_2)-1/r]_+,\qquad q=p/r,\qquad
 \mathfrak W(D)=\int_a^T\int_{D(t)} q\,d\pi_tdt .
 \tag{2}
\]
这里把 \(q\) 定义到整个块的所有位置，便于回看。正功已扣当地角向黏性，未扣梯度、反向流或其他位置的费用。\(q_n\) 是时刻，\(q\) 是压缩率。固定早块按空间稿取 \(v_2=v_1\)，后文可付出有界费用略去。

沿用[空间稿 (4)–(9a)](../joint-quartic-reception-20261225/proof.md)的集合 \(\mathcal C\)、\(\mathcal A_T\) 和非负余项 \(\mathcal L\)，不修改其中任何筛选。取 \(E_0=\int|u(a)|^2d\mu\)。在 \(\mathcal C(t)\) 上 \(q>0,\ r\le R,\ f^2>(1+S(t))V/E_0\)，且两场有同一对端点 \(z_-<z<z_+\)，对 \(I=[z_-,z],[z,z_+]\) 同时有
\[
 \int_I v_i(t,r,\zeta)d\zeta\ge(1+|I|/r)/4\qquad (i=1,2).
 \tag{3}
\]
有两个可选的前稿输入。第一个来自空间稿 (7)，第二个来自[时间稿 (4)、(6)](../joint-chord-duration-20261225/proof.md)。固定时间稿的 \(K,\eta\)，记其中的集合为 \(D_T^*\subset\mathcal A_T\subset\mathcal C\)。则
\[
 \begin{aligned}
 \mathfrak W(\mathcal C)&=\mathcal N(T)+\tfrac38\mathcal G(T)+\mathcal L(T)-o(S),\\
 \mathfrak W(D_T^*)&\ge \mathcal N(T)+\tfrac{1487}{4096}\mathcal G(T)
                 +\mathcal L(T)-\tfrac{53}{4096}S-o(B_T).
 \end{aligned}\tag{4}
\]
两行按需选用。第一行及下面对 \(\mathcal C\) 的证明不需要时间稿的持续时长结论。不得把两行相加。

## 2. 在固定端点失效或接收明显变化以前

固定 \(0<\eta<1/16\)。对晚块中 \((t,x)\in\mathcal C,\ x=(r,z)\)，向过去回看同一块、同一标签，窗口下端不得早于 \(\max(t_n,q_n)\)。对窗口每一时刻 \(s\) 要求
\[
 \begin{aligned}
 |v_i(s,x)-v_i(t,x)|&\le\eta p(t,x) \quad(i=1,2),\\
 \left|\int_I (v_i(s,r,\zeta)-v_i(t,r,\zeta))d\zeta\right|
      &\le(\eta/4)(1+|I|/r) \quad(i=1,2,\ \text{任意有限轴向区间 }I),\\
 |f(s,x)-f(t,x)|&\le(\eta/32)|f(t,x)|,\qquad
 |\mathcal N(s)-\mathcal N(t)|\le\eta/32 .
 \end{aligned}\tag{5}
\]
定义实际积分
\[
 \boxed{\quad
 \mathfrak a_\eta(t,x)=
 \sup_{\text{上述合格的 }[b',t]}\ \int_{b'}^t q(s,x)\,ds .
 \quad} \tag{6}
\]
只要更早部分有一次失效，就不能越过去继续相加。退化窗允许取零。所有要求都用物理时间。正则前缀上用连续代表，点位和取迹的例外按[附录 C](variation.md)及前稿 (V6) 略去。区间可用有理端点、时间可用稠密点逼近，合格时长向下封闭，故 (6) 可测。若早期某点 \(s=q_n\)，标签速度为零，与 (5) 及 \(p(t)>0\) 矛盾。

这些条件比仅跟踪两段端点差更严格。它们给出全窗的
\[
 (1-\eta)q(t,x)\le q(s,x)\le(1+\eta)q(t,x),\qquad
 (1-\eta)W(t,x)\le W(s,x)\le(1+\eta)W(t,x).
 \tag{7}
\]
后式用 \((1\pm\eta/32)^2 e^{\pm\eta/16}\) 夹住比值。原 (3) 的同一对端点在每一刻至少保留 \(1-\eta\) 比例的门槛，线积分内的负速度没有删掉。下文还保证原高旋流门在整窗成立。回看的点无需重新通过全部四向空间检验。

## 3. 小积分能承担多少正功

取[附录 A](variation.md)的
\(M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2})\)，
\(A(T)=\int_a^T M^2dt\)。从 \(a\) 开始依次取长度 \(l_i=c_0/M_i^2\)，其中 \(M_i=M(s_i)\) 为左端值。截到 \(T\)，再按每个 \(t_n\) 和位于块内部的本块 \(q_n\) 切段。每段从左端起每累计 \(\eta/32\) 的 \(\int|\mathcal N'|\) 再切一次，余段照留。所得互不交子段记为 \(J\)，\(b_J\) 为左端，\(i(J)\) 为原段编号。边界单点在时间积分中略去。

对任一可测 \(F\subset\mathcal C\) 定义
\[
 \mathcal R_T(F)=\sum_J \int_J
 \frac{M_{i(J)}}{\sqrt{t-b_J}}\ \pi_t(F(t))^{7/8}\,dt .
 \tag{8}
\]
这个量只用速度、时间划分和受测质量，不用 (6) 的成败。每段至多 \(2\sqrt{c_0}\)，故在所取报告上 \(\mathcal R_T(F)\le C_\eta(1+A(T))\)。它允许大速度时原接收质量很小。 \(M_i\) 仍取全空间峰值，不能把 \(\mathcal R_T\) 当作基础动能耗散。

**命题。** 存在 \(D\subset\mathcal C\)，使 \(\mathfrak W(\mathcal C\setminus D)=o(B_T)\)，其上 (5) 的每个合格窗口都满足原高旋流门。对任意 \(F\subset\mathcal C\) 有
\[
 \boxed{\quad
 \int_a^T\int_{D(t)\cap F(t)}
 \frac{q(t,x)}{\sqrt{\mathfrak a_\eta(t,x)}}\,d\pi_tdt
 \le C_\eta\mathcal R_T(F).
 \quad}\tag{9}
\]
同一 \(D\) 对全部阈值有效，故对任意 \(d_0>0\)，包括随报告改变的 \(d_0\)，
\[
 \mathfrak W\big(F\cap\{\mathfrak a_\eta<d_0\}\big)
 \le C_\eta\sqrt{d_0}\,\mathcal R_T(F)+o(B_T).
 \tag{10}
\]
(9) 对所有小尺度同时积分，比对单个阈值做一次筛选更强。以上常数未作数值优化。

### 证明第一步　标签与接收门的例外

先去掉固定早块和 \(f^2\le 2(1+S(t))V/E_0\) 的点。后者由[空间稿 (3)](../joint-quartic-reception-20261225/proof.md)的低振幅估计只需 \(o(S)\)，因为代价至多
\[
 \frac{2\Gamma_R}{E_0}\int_a^T (1+S(t))
            \|u^r/r\|_2\|f/r\|_2dt=o(S),\qquad
 \Gamma_R=\sup_{t\ge a,\,r\le R,\,z}|rf|<\infty
\]
其中时间限在 \(T_*\) 以内。于是 (5) 蕴含 \(f(s,x)^2>(1+S(s))V(s)/E_0\)，用了 \(2(1-\eta/32)^2 e^{-\eta/8}>1\)。再去掉 \(q<\sqrt{\epsilon_n}/h_n\)，代价至多 \(\sum_{t_n\le T}\sqrt{\epsilon_n}=o(S)\)。这里 \(\epsilon_n\to0\) 为 #414 的实际递推量。

有正功的晚点一定在 \(q_n\) 后。令 \(b=b_J,\ d=t-b\)，\(U_D=U-U_g\) 在本小节表示差场，与集合 \(D\) 无关。若
\[
 \sup_{b\le s\le t}|U_D(s,x)-U_D(t,x)|>(\eta/2) q(t,x),
\]
去掉该点。由[附录 (C1)](variation.md)、三维插值
\(\|W^2\|_2\le C X^{3/2}\) 及 \(d\le h_n\)，在时刻 \(t\) 的损失至多
\(C_\eta\sqrt{\epsilon_n}\,h_n^{-1/4}X(t)^{3/2}\)。
时间 Hölder 给总损失至多
\[
 C_\eta\left(\sum_{t_n\le T}\epsilon_n^2\right)^{1/4}\mathcal G(T)^{3/4}
 =o(B_T).
 \tag{11}
\]
由[附录 (C2)](variation.md)，余下点在整个 \([b,t]\) 上，差场的归一化轴向积分变化至多 \(C\epsilon_n^{1/8}\le\eta/8\)，再略去固定早块即可。如此得到 \(D\)。没有假定差场在任意指定半径上逐点一致小。

### 证明第二步　真实速度和接收从同一时刻向前回看

固定 \(t\in J\) 和 \(x\in D(t)\)，写 \(M_i=M_{i(J)}\)。因 \(p\le2M_i,\ 1/r\le2M_i\)，有
\[
 q\le M_i^2,\qquad \min(p,1/r)\ge q/(2M_i).
\]
第一式用 \(p+1/r\le2M_i\)。取
\[
 l_u=c_\eta d\, q(t,x)/M_i^2\le d/2 .
\]
由[附录 (B2)](variation.md)可选固定小 \(c_\eta>0\)，使真实速度变化至多
\((\eta/8)\min(p,1/r)\)。这同时给真实场的点位界和对任意 \(I\) 的积分变化界 \((\eta/8)|I|/r\)。标签速度等于真实向内速度加 \(rU_D\)。结合第一步，(5) 的前两行对 \([t-l_u,t]\) 全程成立。

令 \(l_f(t,x)\) 是在 \([0,d/2]\) 内使 (5) 的旋流条件全窗成立的最大时长。对于 \(f(t,x)=0\) 的点可任意定义，因其 \(\pi_t\) 质量为零。对任意 \(0<l\le d/2\)，[附录 (B2)](variation.md)给
\[
 \pi_t\{l_f<l\}
 \le \frac{(32/\eta)^4}{V(t)}
 \int\sup_{s\in[t-l,t]}|f(s)-f(t)|^4d\mu
 \le C_\eta(l/d)^4 .
 \tag{12}
\]
特别地 \(Y=(d/l_f)^{1/2}\) 满足 \(\pi_t\{Y>y\}\le\min(1,C_\eta y^{-8})\)，调大常数覆盖 \(0<y<\sqrt2\)。与任一质量为 \(P\) 的集合相交，按高度积分 \(\min(P,C_\eta y^{-8})\)，得到 \(\int_{\rm 集合} Yd\pi_t\le C'_\eta P^{7/8}\)。这里全窗在先，空间平均在后。

最后一项 \(\mathcal N\) 的变化已由分段保证。取 \(l_*=\min(l_u,l_f)\)，由 (7)
\[
 \mathfrak a_\eta(t,x)\ge (1-\eta)q(t,x)\,l_*,
 \qquad
 \frac{q(t,x)}{\sqrt{\mathfrak a_\eta(t,x)}}
 \le C_\eta\left(\sqrt{q/l_u}+\sqrt{q/l_f}\right)
 \le C'_\eta \frac{M_i}{\sqrt d}(1+Y).
\]
对 \(D(t)\cap F(t)\) 积分，取 \(P=\pi_t(F(t))\)，因 \(P\le P^{7/8}\)，再对时间积分即得 (9)。在小积分点上乘回 \(\sqrt{\mathfrak a_\eta}<\sqrt{d_0}\)，加回第一步的例外，得 (10)。这一步使用窗口内逐时下界，未将终点速率乘保证时长当成实际积分的上界。

## 4. 放回原有符号预算

在 (9) 取 \(F=D_T^*\)，记 \(R_T=\mathcal R_T(D_T^*)\)，令 \(C_\eta\ge1\) 为 (9) 中可用的常数。定义
\[
 d_T=\left(\frac{B_T}{1024 C_\eta(B_T+R_T)}\right)^2,\qquad
 E_T=D_T^*\cap D\cap\{\mathfrak a_\eta\ge d_T\}.
 \tag{13}
\]
从 \(D_T^*\) 到 \(E_T\) 的正功损失至多 \(B_T/1024+o(B_T)\)。由 (4)，
\[
 \begin{aligned}
 \mathfrak W(E_T)
 &\ge\tfrac{455}{4096}S+\tfrac{1483}{4096}\mathcal G(T)+\mathcal L(T)-o(B_T)\\
 &\ge\tfrac7{64}S+\tfrac13\mathcal G(T)+\mathcal L(T)
 \qquad\text{沿该列充分晚的报告}.
 \end{aligned}\tag{14}
\]
两个系数分别有严格余量，故即使 \(\mathcal G/S\) 很大也可吸收 \(o(B_T)\)。无需上轮两档物理时长时，可从 (4) 第一行直接取 \(F=\mathcal C\)，重算 \(R_T,d_T\) 并把 \(E_T\) 的第一项换成 \(\mathcal C\)。得到的两份结论不能合并计费。

**可证的分界。** 若沿所取报告的一条子列 \(R_T/B_T\) 有界，则在该子列上 (14) 可以使用同一固定正的积分门槛。只要 \(A(T)=O(B_T)\) 就足够，但 \(R_T\) 的要求允许更大的全空间速度峰值。反之，若有 \(e_T\downarrow0\) 且 \(\mathfrak W(D_T^*\cap\{\mathfrak a_\eta<e_T\})\ge c B_T\)，则 (10) 强迫
\[
 R_T/B_T\ge (c-o(1))/(C_\eta\sqrt{e_T}).
 \tag{15}
\]
这是具体的必要条件。大比值本身并不证明发生了交接。若要检验必须更换端点，还应注意 (5) 中任何一项的变化都可能提前结束本次保证。\(A\) 与 \(R_T\) 都不是能量恒等式中的不可重复耗散。

## 5. 按实际压缩量退回，避免同一份功被多次读取

固定报告，令 \(d_*=d_T/2\)。在每一块、每一位置 \(x\) 上记
\[
 Q_x(t)=\int_{t_n}^t q(v,x)\,dv .
\]
对 \(E_T\) 的每个晚点沿同一位置回到 \(s<t\)，使
\[
 Q_x(s)=Q_x(t)-d_* .
 \tag{16}
\]
由 (6)、(13)，存在一个积分严格大于 \(d_*\) 的合格窗，故所求 \(s\) 在该窗内部，且由 (7) 唯一。即使窗外有零速率的平台，仍可取广义逆。对每个 \(x\)，\(Q_x\) 将 \(q(t,x)dt\) 推到其值域的 Lebesgue 测度，零速率平台在此测度下无贡献。因而 (16) 的平移保持 \(q\,dt\)，不同晚点在本位置不会读取同一个早点。不同块或不同位置的点也不会重合。可用广义逆将选集写在 \((x,Q)\) 坐标中，再由 Fubini 返回原变量，所有集合按完备测度理解。

以 \(H_T\) 表示回到的早点集合。由 (7)
\[
 \mathfrak W(H_T)\ge(1-\eta)^2\mathfrak W(E_T).
 \tag{17}
\]
\(q\) 已被换元精确处理，故只有 \(W^2\) 的比例损失。早、晚两集可能重叠，(17) 两侧不能直接相加。若要求两集完全分开，在每块的每个位置按 \(\lfloor Q_x(t)/d_*\rfloor\) 的奇偶分组，统一取总正功较大的一组 \(E_T'\)。其像 \(H_T'\) 必落在另一组。因此
\[
 E_T'\cap H_T'=\varnothing,\quad
 \mathfrak W(E_T')\ge\tfrac12\mathfrak W(E_T),\qquad
 \mathfrak W(H_T')\ge(1-\eta)^2\mathfrak W(E_T').
 \tag{18}
\]
(18) 给的是两个不交的时空读数集。中间经过的时间区间仍可重叠，不能把每个区间的积分都当作新增消耗。早点保有高旋流、共同压缩和放宽后的相同端点门，不保证属于 \(D_T^*\) 或 \(\mathcal C\)。以上严格固定空间位置，没有跟随流体质点，也未把任意两处不同的结构当成一次真实交接。

## 6. 结论的边界与下一项

本稿把原先的短时长条件改成了对实际积分的分布限制。得到固定正量的充分条件仍缺无条件上界。特别是[位移复盘 (1)](../ns01-maintenance-review-20261225/proof.md)给 \(A(T)\gtrsim S\log S\) 的候选下界，故在 \(\mathcal G=O(S)\) 的分支，单用全空间 \(A=O(B_T)\) 会与该下界冲突。不能把这个充分条件默认为真。若只知 \(A=O(S\log S)\)，粗界至多保证可选 \(c_\eta/(\log S)^2\) 量级的门槛，真实 \(R_T\) 仍可能小得多。

下一步优先隔离 (8) 因全空间速度峰值过大的部分。可按每个 \(J\) 上实际接收区内 \(q/M_i^2\) 的大小分层，检查低比值层是否仍能在保留全部 \(\mathcal L\) 和梯度后承担 (14)。若能，需检验高速轴向输运把接收带走时，随同一真实子午漂移移动的位置是否仍保有功，并扣除移动端点的通量。固定点失效不证明物质结构更换。未给出全前缀严格 \(1/8\) 上界、轴对称续解或一般三维结论。
