# 从根梯度到热能量损失：实际快照、缩放与 NS 压力余项

日期：2026-11-28（Asia/Shanghai）。初始基准 `b14fbcd21887b9815bd83dcd1638f163e499ed02`；集成基准 `a1c25db37b0d6e7f8a4de41552d03c45d6c213b3`，保留径向 NS-137 记录。接续 [native 候选检验](heat-native-candidate-test-20261128.md)，保持 [Hall 加权对偶主任务](ah25-ah133-hall-dual-adapter-20261128.md)。本篇是一次有界的解析审查，不增加主任务进展计数，不替换消费者。

## 1. 来源、范围和本轮问题

重新读取 AH25 原件 §6、§12–16：`E:/download/AH25.md`，SHA-256 `93928bdedb11ab855d6985e1692d8af7fe7a89ff78736ba6bbb72761b2b34982`。§16.1 已给标量热 carré-du-champ 恒等式。本篇不是重新发现该恒等式，而是完成它对上轮具体候选的向量查询估计、物理尺度核对，以及向真实 NS 迁移时剩余项的精确计算。未取得 AH26 原件，不声称解决或推翻它。

上一轮的 H¹ 上界是充分估计，不是必须满足的梯度前件。这里检验能否改用已有的实际耗散。所有空间均为全空间 R³，黏性归一为1，H 为实 L² 散度自由向量场；P_a=e^{aΔ} 表示热半群，不是 Leray 投影。η 是固定实 Schwartz 散度自由测试，S=Sym∇η，K=||S||∞，矩阵用点态 operator norm。记

\[
q_\eta(w)=-\int w^\mathsf TS w,\qquad
\mathcal L_a(w)=\|w\|_2^2-\|P_aw\|_2^2\ge0.
\]

下面的热候选 P_aη 是否属于原 native catalogue，仍须核对；光滑、散度自由本身不是 catalogue 授权。

## 2. 热候选：不需要预先给根梯度上界

**命题1。** 对每个 w∈H、a>0，

\[
\boxed{|q_\eta(P_aw)-q_{P_a\eta}(w)|\le K\mathcal L_a(w).}\tag{1}
\]

证明：逐分量应用 AH25 §16.1，得到对称半正定矩阵场

\[
C_a=P_a(w\otimes w)-(P_aw)\otimes(P_aw)
=2\int_0^aP_{a-s}\!\left[\sum_k(\partial_kP_sw)\otimes(\partial_kP_sw)\right]ds.
\]

热质量保持及能量恒等式给

\[
\int\operatorname{tr}C_a
=2\int_0^a\|\nabla P_sw\|_2^2ds=\mathcal L_a(w).
\]

由热自伴性及 S_{P_aη}=P_aS，查询之差恰为 ∫C_a:S。对半正定 C，有 |C:S|≤K tr C，故得(1)。先对光滑数据证明，再用 L² 逼近、L²×L²→L¹ 乘积连续性和有界 S 延拓即可；不把 w 的 H¹ 归属加入假设。

因此上轮的根梯度假设可以被更弱的热能量损失诊断替代。该结论不与整个能量球的误差下界冲突：在能量球上，sup_{||w||²≤E} L_a(w)=E（取越来越高频的真实散度自由数据）。这里没有得到 unrestricted uniform bonding。

## 3. 精确频谱诊断与物理尺度

取 unitary Fourier 约定。由 Plancherel，

\[
\mathcal L_a(w)=\int(1-e^{-2a|\xi|^2})|\widehat w(\xi)|^2d\xi.
\]

令

\[
\mathcal T_a(w)=a\int_{|\xi|\le a^{-1/2}}|\xi|^2|\widehat w|^2
+\int_{|\xi|>a^{-1/2}}|\widehat w|^2.
\]

由 (1−e^{-2})min(x,1)≤1−e^{-2x}≤2min(x,1)，

\[
\boxed{(1-e^{-2})\mathcal T_a(w)\le\mathcal L_a(w)\le2\mathcal T_a(w).}\tag{2}
\]

这把所需热损失分为低频加权矩与高频能量尾。它是热损失的精确等价诊断，不是某个特定有符号查询误差的必要条件；查询可因抵消更小。

固定一个 root 快照 u(r)，采用常尺度、常中心换图

\[
V(z)=\ell u(r,X+\ell z),\quad \ell>0.
\]

只在本次快照和相应固定尺度时间窗口使用它，不冒充 AH25 的任意移动 chart。直接换元和热缩放给

\[
\|V\|_2^2=\ell^{-1}\|u(r)\|_2^2,\qquad
\mathcal L_\theta(V)=\ell^{-1}\mathcal L_{\ell^2\theta}(u(r)).\tag{3}
\]

若查询 K_n 有统一上界，则保证 chart 中热候选误差为 o(1) 的充分条件是

\[
\boxed{\mathcal L_{a_n}(u(r_n))=o(\ell_n),\qquad a_n=\ell_n^2\theta_n.}\tag{4}
\]

仅仅证明物理热损失趋零不够。K_n 若增长，应使用 K_n L_{a_n}/ell_n→0；不能省略查询常数。对固定实际快照，L_a→0；对逼近首次奇异终时的变动快照与给定 ell_n，没有从这一点得到所需速度。条件(4)也是对真实快照的要求，而不是要求任意能量球成立。

## 4. 已知耗散能给什么：可移动根的有限结论

设实际轨迹在 root 窗口 J 上满足

\[
D_J=\int_J\|\nabla u(s)\|_2^2ds<\infty.
\]

若 F⊂J 是可测的合法 root 集，|F|≥β|J|>0，并且每个 s∈F 使用的物理热时长 α(s) 满足 0<α(s)≤a_max，则 L_α(w)≤2α||∇w||² 给

\[
\int_F\mathcal L_{\alpha(s)}(u(s))ds\le2a_{\max}D_J.
\]

因此存在一个有限梯度的 s∈F，使

\[
\boxed{\mathcal L_{\alpha(s)}(u(s))\le\frac{2a_{\max}}{\beta|J|}D_J.}\tag{5}
\]

这是从实际轨迹积分预算得到的严格 good-root 结论，不是已冻结 root 上的估计。只有原记录规则允许在 F 中选根并保持同一个 source quotient、终端查询和 replay 身份，才可使用；当前没有取得此授权与正测度 β。不能把“几乎每时刻有限梯度”升级为“指定根有统一梯度”。

若 a_max/|J| 与 β^{-1} 统一有界，(3)–(5)只给 chart 热误差 ≤C K D_J/ell。因此需要额外 D_J=o(ell)，或更有利的 a_max/|J|，才能由此得 o(1)。有限总耗散仅推出缩小时窗 D_J→0，不推出 D_J/ell→0。

一个仅检验此逻辑的标量例子是 g(s)=(T−s)^{-1/2}：它在终时可积，但 J=(T−h,T)、ell=√h 时 ∫_Jg/ell=2。它不是 NS 轨迹或反例。即便 J_n 互不相交、D_{J_n}≥c ell_n，也只推出 Σell_n<∞；几何尺度本可满足这一点。不能把它当作 Hall anti-Zeno。

## 5. 真实 NS 的精确转移：压力项不能被热恒等式删除

现在取真正的光滑无外力 NS 解

\[
\partial_su+(u\cdot\nabla)u+\nabla p=\Delta u,\qquad\nabla\cdot u=0
\]

于固定正规区间 [r,t]；例如 u∈C([r,t];H^m)、m≥4，并有通常的强解正则性，压力取 p=Σ_{i,j}R_iR_j(u_i u_j)。这些假设只保证下列积分和分部积分合法，不预设终时统一高阶界。令 η_s=P_{t-s}η，S_s=Sym∇η_s，重复指标求和，定义

\[
\begin{aligned}
\mathcal V&=2\int_r^t\!\int \partial_ku_i\partial_ku_j(S_s)_{ij},\\
\mathcal A&=-\int_r^t\!\int u_i u_j u_k\partial_k(S_s)_{ij},\\
\mathcal P&=-2\int_r^t\!\int p\,\partial_i\bigl(u_j(S_s)_{ij}\bigr).
\end{aligned}
\]

则实际函数精确满足

\[
\boxed{q_\eta(u(t))-q_{P_{t-r}\eta}(u(r))=\mathcal V+\mathcal A+\mathcal P.}\tag{6}
\]

证明：对 −∫u_i u_j(S_s)_{ij} 求导。S_s'=-ΔS_s 抵消两个 Laplacian 的测试导数项，剩 +2∫∂_ku_i∂_ku_j S_s。实际速度散度为零，将输运导数移给 S_s 后得到 A。压力给 +2∫(∂_ip)u_j(S_s)_{ij}，再分部积分得到 P。积分时间即得(6)。这保留 actual pressure，未用自由标量代替函数。

尤其

\[
|\mathcal V|\le2K D_{[r,t]},\qquad
\mathcal P=-2\int p\bigl[(\partial_i u_j)(S_s)_{ij}+u_j\partial_i(S_s)_{ij}\bigr].\tag{7}
\]

不能用 div u=0 删除第一项：它的指标收缩是 ∂_i u_j S_{ij}，不是 div u。η 散度自由也不使 div(S_s u)=0。故热能量损失并没有单独支付真实 Oseen／NS 查询差；真实同父回拉仍精确存在，但与该 native 热候选的差含 A 和 P。

更具体地，令 E=sup_{[r,t]}||u||²_2，G(s)=||∇u(s)||²_2，J_η=||∇S||∞，H=t−r。热收缩保持 K、J_η。Sobolev 插值给 ||u||³_3≤C E^{3/4}G^{3/4}；Riesz 在 L² 和 L^{3/2} 有界给 ||p||_2≤C E^{1/4}G^{3/4}、||p||_{3/2}≤C||u||²_3。因此

\[
\begin{aligned}
|\mathcal A|&\le C J_\eta E^{3/4}H^{1/4}D_{[r,t]}^{3/4},\\
|\mathcal P|&\le C K E^{1/4}\int_r^tG(s)^{5/4}ds
+C J_\eta E^{3/4}H^{1/4}D_{[r,t]}^{3/4}.
\end{aligned}\tag{8}
\]

第一项压力估计需要比 ∫G 更强的时间输入。式(8)不是证明没有更好的结构抵消，而是说明这次标准估计尚未仅靠基本能量闭合。不能把正规区间上 ∫G^{5/4} 有限当作逼近终时有统一界；这正是新的未付输入。对数加权、原 AH131 transport subtraction 或 source bundle 是否提供抵消，需要在其原对象上另证。

## 6. 验收结论及接续

本轮实际完成：向量热候选误差由热能量损失控制(1)；精确频谱诊断(2)及物理 o(ell) 尺度(3)–(4)；有合法选根正测度前件的 good-root 界(5)；真实 NS 函数的输运／压力缺陷恒等式(6)–(8)。这修正了“先获得统一根 H¹ 才能继续”的过强要求，但没有证明原冻结根满足所需速率，也没有把热基线升级为 NS。

证据为手工解析证明／未 Lean／未独立同行复核／未 core binding；无程序数学实验，没有新增 formal certificate。经典 Fourier、热半群、Sobolev 和 Riesz 性质在推导中使用，不声称这些标准分析工具是本项目首创。本轮没有进行新颖性检索，未穷尽历史 AH26 的重合。

BRK state、contract、frontier 实际同 head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；revision 1，契约 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，仍只覆盖周期光滑瞬时场。budget mapping 未建立、general sharing 不支持；相关债务文本无匹配不代表数学上无依赖。未写生产账本、未结清五项根债务。

主目标仍是 XI-FIRST-SINGULAR-HALL-DUAL-01，不把 good-root、单查询小误差或时间积分耗散当作 joint nonduplication。下一责任：在冻结的实际 source quotient 上确认 root 允许集与尺度，再核对 AH131 residual transport 的 pressure／advection adapter 是否独立支付(6)剩余项。缺任一项时保留 unknown；没有这些真实对象绑定，不继续重算纯热例子或从有限耗散推断 Hall 下界。
