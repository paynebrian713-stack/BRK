# 四次旋流的共享出生区间与旧源交叉功

2026-12-09（Asia/Shanghai），NS-01。解析基准 main d31ef79ff16d7d114ef022f59bba86644448e6e4。沿用 [#389 的联合高幅与扩散标记](../quartic-high-amplitude-birth-20261209/README.md)、[#388 的近期时间检验](../quartic-recent-axial-absorption-20261209/README.md)，固定同一严格轴对称、无力、黏性一的强父解、原截点 \(a\)、有限终点 \(T_*\) 和原四次旋流接收。所有估计统一于报告前缀 \(a<T<T_*\)。外部延拓条件取自 [Shahmurov 定理 1.1](https://arxiv.org/html/2610.24142v1)。

记 \(f=u^\theta\)、\(F=f/r\)、\(U=b^r/r\)、\(d\mu=r\,dr\,dz\)、\(V(s)=V_4(s)\)。阈值 \(K_n\) 与半径 \(R_n\) 固定为 #389 的版本。令 \(m(s)=(s+T_*)/2\) 分开近期 \(s<v<m(s)\) 与旧源 \(m(s)\le v\)。\(Y_o,Y_h,Y_q\) 采用 #389 (40) 的归一化，分别表示旧源、#388 未支付的近期源和已用时间测试的近期源；各自只积分到同一个报告前缀 \(T\)。\(X=\sqrt{3/V}\,f f_z\)，\(\mathcal D_z(T)=\|X\|^2\)，\(\mathcal D_\perp\) 为原径向与角向四次耗散累计。时空内积和范数均用 \(ds\,d\mu\)。

## 1. 同一出生的一段实际共同轴向区间

固定出生时刻 \(s\) 与出生点 \((r,z)\)。联合标记为
\[
 \mathcal J(s,v,r,z)=\mathbf1_{\{|F(s,r,z)|>K_{n(v)}\}}\,
 \mathbf1_{\{r<R_{n(v)},\ L\omega_{s,v}(r)>\Theta(s,v)\}}.
\]
这里 \(L,\omega,\Theta\) 沿用 #389 (28)–(29)。随接收 \(v\) 后移，\(K_{n(v)}\) 增、\(R_{n(v)}\) 减、\(\Theta\) 不减。实际 \(\alpha_{s,(s+v)/2}\) 增，故 \(\omega_{s,v}(r)\) 减。因此整个 \(\mathcal J\) 对 \(v\) 不增。定义共享的出生区域
\[
 E(s,r)=
 \begin{cases}
 \{z:\ |F(s,r,z)|>K_{n(m(s))}\},&
        r<R_{n(m(s))},\ L\omega_{s,m(s)}(r)>\Theta(s,m(s)),\\
 \varnothing,&\text{其余 }r.
 \end{cases}
\tag{1}
\]
旧源支撑在 \(E\)。对于 \(z\in E(s,r)\)，全部近期 \(v\in(s,m(s))\) 的联合幅度与扩散标记均为一。于是共享出生处的近期伴随只保留其原时间测试，空间门在那里已经满足。

对进入旧源年龄的接收，\(\Theta=\varkappa(s)>0\)。其径向扩散门也可精确读成
\[
 0<\varkappa(s)r/L<1,\qquad
 \alpha_{s,(s+v)/2}<\frac{r^2}{4[-\log(1-\varkappa(s)r/L)]}.
\]
因此固定出生点在旧源段的扩散截止与幅度截止可以同时使用。式 (1) 取这两道门在共同源龄起点的实际交集。


对固定 \(s,r\)，沿 \(z\) 把 \(E(s,r)\) 分解为开区间 \(I\)。由物理有限能量，对几乎每个 \(r>0\)，每个 \(I\) 都有有限长度。因 \(f^2\) 在两个端点均等于 \(r^2K_{n(m(s))}^2\)，
\[
 \int_I X(s,r,z)\,dz
 =\sqrt{3/V(s)}\int_I \tfrac12\partial_z(f^2)(s,r,z)\,dz=0 .
\tag{2}
\]
令 \(P\) 为在每个 \(I\) 上减去轴向平均、在 \(E\) 外取零的正交投影。区间端点可用有理点和连续水平集取可测表示。因此 \(P X=\mathbf1_E X\)，对选出的子区间同样成立相应的限制恒等式。

因为 \(Y_o\) 支撑在 \(E\)，\(c=(I-P)Y_o\) 在每段区间上是常数，且 \(\langle X,c\rangle=0\)。在原完整有符号净额中可精确地用 \(Y_o^\circ=P Y_o\) 代替 \(Y_o\)。原式正平方与负相位平方中由 \(c\) 产生的差额同为一次 \(-2\langle X,c\rangle=0\)。原未投影的单独交叉内积可因均值改变，这里的精确不变量是完整净额。[原同一有符号配平方](../quartic-high-amplitude-birth-20261209/README.md#7-已有近期吸收怎样接入本联合标记)

## 2. 真实伴随在共同区间上的轴向变化

用 \(p_v(s)\) 表示 #388 的实际五维伴随，在物理 \(L^2(d\mu)\) 中作以下估计。设 \(d=v-s>0\)、\(m_{sv}=(s+v)/2\)，沿用其 \(Z(v)=D_{4,z}(v)/V(v)\)、\(B_+(s,v)\)、\(\beta_{s,v}\) 与 \(\chi_{\beta_{s,v}}(v)\)。定义实际梯度系数
\[
 B_z(s,v)=1+
  \left(d\int_s^{m_{sv}}\|\partial_z b(u)\|_\infty^2du\right)^{1/2}
       +\sqrt d\int_s^{m_{sv}}\|\partial_z U(u)\|_\infty du .
\]
则
\[
 \|\partial_z p_v(s)\|_{2,\mu}
 \le C d^{-5/4}B_z(s,v)
            e^{2B_+(s,v)}\sqrt{Z(v)}\,\chi_{\beta_{s,v}}(v).
\tag{3}
\]
证明在反向后半段 \(m_{sv}\to s\) 除掉势项上包络的指数，归一化伴随 \(g\) 的势变为 \(2(U-M_+)\le0\)。物理 \(L^2\) 收缩与梯度耗散给
\(\sup\|g\|_2^2+2\int\|\nabla g\|_2^2\le C\|p_v(m_{sv})\|_2^2\)。
从该半段的前一半选一时刻，\(\|g_z\|_2\le C d^{-1/2}\|p_v(m_{sv})\|_2\)。\(g_z\) 的真实源为
\((\partial_z b)\cdot\nabla g+2(\partial_z U)g\)，其余算子仍物理耗散。用时间 Cauchy–Schwarz 与上述收缩积分源，再恢复势项指数，即得到 \(Cd^{-1/2}B_z\) 倍的半程 \(L^2\) 范数。对这个半程范数应用 [#388 (3)](../quartic-recent-axial-absorption-20261209/README.md#2-终端势的轴向估计和反向扩散)。该式此时的反向扩散积分在 \([(m_{sv}+v)/2,v]\)，其正被积函数随积分变量增大而不减，故积分至少是 \(\beta_{s,v}\) 的一半。相应 \(\chi\) 至多增一个固定倍数。这给出 (3)。轴向求导与 \(L_5\) 交换，轴端能量项仍有利。可在正规前缀先作光滑近似，再用物理能量界还原。

任取 \(\varepsilon>0\)。记 \(h_s=T_*-s\)、\(\ell_s=\sqrt{h_s}\)，沿用 #388 的
\(G(s,v)=\sqrt{\ell_s V(s)} e^{2B_+(s,v)}\chi_{\beta_{s,v}}(v)\)，设
\[
 M_1(s)=\operatorname*{ess\,sup}_{s<v<m(s)}G(s,v)B_z(s,v)^{1/4},
 \qquad d_\varepsilon(s)=\ell_s
             \left(\frac{\varepsilon}{\max\{\varepsilon,M_1(s)\}}\right)^4 .
\tag{4}
\]
每个固定正规出生时刻的 \(M_1(s)\) 有限。接收时间只用到 \(m(s)<T_*\)，并可用 \(\chi_\beta(v)\le\sqrt{J(v)/Z(v)}\) 消除 \(v\downarrow s\) 时的表观奇点。宽度选择使用固定父史到 \(m(s)\) 的局部上界，适用范围为事后判据估计。

令 \(P_S\) 表示只选 (1) 中 \(|I|\le d_\varepsilon(s)\) 的区间并在各段去均值的投影；令 \(P_L=P-P_S\)。在共享区域的近期标记恒为一，故对 \(P_SY_h\) 可以逐对读 \(P_S p_v(s)\)，仍保留原高系数时间门。对每个短区间用轴向 Poincaré，再与投影的范数收缩合计。式 (3) 使每对的范数在 #388 原上界上增加因子至多
\[
 C\min\{1,B_z(s,v)d_\varepsilon(s)/\sqrt d\}
 \le C\left(B_z(s,v)d_\varepsilon(s)/\sqrt d\right)^{1/4}.
\]
这个因子是估计 \(P_S p_v(s)\) 时得到的，未对任何移动门或区间投影求导。代入 (4) 后，归一化的时间算子由
\[
 C\varepsilon \, h_s^{-1/8}(v-s)^{-7/8}
                   \mathbf1_{\{0<v-s<h_v\}}
\tag{5}
\]
支配。行列积分都至多 \(8C\varepsilon\)。例如固定 \(s\) 的积分上端为 \(h_s/2\)，固定 \(v\) 时 \(h_s\ge h_v\)、\(v-s<h_v\)。以 \(\sqrt{Z(v)}\) 为时间输入，Schur 给到任意前缀
\[
 \boxed{\qquad \|P_S Y_h\|\le C\varepsilon\sqrt{\mathcal D_z(T)} .\qquad}
\tag{6}
\]
这里仍允许 \(Y_h\) 是先前时间检验留下的高系数近期源。新小量来自共同出生区间的轴向宽度与真实伴随的梯度。

## 3. 高系数交叉的剩余位置与全前缀净额

写
\[
 o=P Y_o,\qquad A=(I-P)Y_h,\qquad B=P_LY_h,\qquad
 Q=Y_q+P_SY_h .
\]
有 \(\langle o,A\rangle=0\)，而 (2) 原样保留一份轴向耗散。完整净额精确为
\[
 \begin{split}
 N_{\rm joint}(T)={}&\|o\|^2+\|A+B\|^2+2\langle o,B\rangle
       +2\langle o+A+B,Q\rangle+\|Q\|^2\\
     &-\|X+o+A+B+Q\|^2-\mathcal D_\perp(T).
 \end{split}
\tag{7}
\]
因此未由本轮窄区间估计处理的旧源与高系数近期源交叉，精确落在共同的长区间 \(P_L\) 上。窄区间的混合项仍在 \(2\langle o+A+B,Q\rangle\)，负相位保持原式。非共享分量 \(A\) 仍可独自产生净功。

若沿用 #389 (39) 的扩展近期测试，(6) 只与该界合计一次，
\[
 \|Q\|^2\le C\big[(\eta+\varepsilon)^2\mathcal D_z(T)
                              +\eta^2\tau(T)\big].
\tag{8}
\]
窄区间的原压缩配对幅度至多 \(2C\varepsilon\mathcal D_z(T)\)。在 (7) 内使用 (8) 时，这个配对估计无需再次计费。

还可由原角向能量限制长区间的占据。若 \(n_>(s,r)\) 是 (1) 中长度 \(>d_\varepsilon(s)\) 的区间数，则
\[
 K_{n(m(s))}^2 d_\varepsilon(s)\int n_>(s,r)r\,dr
            \le \int F(s)^2\,d\mu .
\tag{9}
\]
每段长区间的 \(\int_I F^2dz\) 至少为阈值平方乘长度。原四次角向耗散还给出
\[
 K_{n(m(s))}^4 d_\varepsilon(s)\int n_>(s,r)r^3\,dr
       \le \int f(s)^4/r^2\,d\mu .
\]
两条占据界使用原物理预算与原四次负项。由于 \(d_\varepsilon(s)\) 由实际伴随系数和剪切决定，物理总能量给出这个加权占据界；长区间上的净相位与累计还需别的估计。

将 (7) 的 \(\|Q\|^2\) 单独以 (8) 上界，其余项合称 \(\mathcal B_*(T)\)。在 #389 已有的统一有界误差下，
\[
 \limsup_{T\uparrow T_*}
   \frac{\mathcal B_*(T)+C(\eta+\varepsilon)^2\mathcal D_z(T)}{\tau(T)}
       <\tfrac18-C\eta^2
\tag{10}
\]
足以接原延拓定理。若续解失败，(10) 的分子至少沿某个真实父史序列达到右侧乘 \(\tau(T)\) 再减一个固定常数。该必要净超额仍允许非共享自项单独承担。

## 4. 实质进展与下一项

建立了实际旧源与近期源共同出生区域上的精确去均值，以及窄轴向分量的全前缀耗散估计。仍需估计的是长共同区间上的 \(2\langle o,P_LY_h\rangle\)、未付对角项及其与原负相位的合计。严格 \(1/8\) 缺口、Ξ 的 \(P_c/256+C\)、原续解桥和同族 Hall 开放。下一项优先在 (9) 的实际占据内，以原四次角向负项检验长区间的有符号配对，使用 (10) 的净额验收。

有限复算包括 7,000 组区间去均值与原净额、66,297 组单调门的有理上包络，以及 992 组近期时间归一化。连续部分待独立复核。BRK 状态、契约与前沿同头 945c0429…，该研究契约恢复范围仍是历史瞬时场快照。

## 5. BRK 独立内核验收

本轮冻结 (7) 所用的实内积空间恒等式。冻结命题只需要 `inner ℝ x c = 0` 与 `inner ℝ o a = 0` 两条正交关系。它证明删除旧源均值后完整差平方相等，并且展开式 (7) 保持 \(2\langle o,b\rangle\) 以及与 \(q\) 的实际交叉。

- 研究头 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`，工作区 `ws_39a5734d86ea413a82c66fb698f8c4ba`。
- 修订 `51ad95a01d3b84d06a724f554897efee5625b6cca35b9a667e056bf7624fc993`，正式任务 `lean_11fb4594ec5847c1beb5e6567932dfdc`，尝试 `attempt_d313910fb1dc4f20b8fef8993daf6210`。
- 回读状态为 `verified-lemma`，`current=true`。独立内核五阶段均通过，实际公理为 `Classical.choice、Quot.sound、propext`。本次正式审计的实际用户态 CPU 为 47.90625 秒。
- 生成源码 SHA-256 `83e466c41835423a8c71f71fd5ff7ecb4bd34d3ffb014f58333148e06c415b16`，已回读并复算。审计工件 SHA-256 `bcfcdc4a7f0e0170747b9b7d4060e3bb3cd2aa7c12ce861903eea4a3432ea85b`，验收标识 `91799e88a5fbd1d03511963b9958693a85072c2b61a1b989ab304ea4a27bb924`。

证书范围是实内积空间的正交分账恒等式。真实 NS 伴随、轴向区间的函数投影和连续估计 (3)–(10) 仍为本稿解析推导，根义务状态未变。
