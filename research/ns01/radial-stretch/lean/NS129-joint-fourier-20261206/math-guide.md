# 一般联合 Schwartz 的实际部分 Fourier 接口

固定 U∈S(R_r×R_z;C)，其含义是所有联合导数都有全部阶快速衰减，不要求可分离、有限秩或 Gaussian。以实际 Fréchet 导数定义 R1(r,z)=dU(r,z)[(1,0)] 和 R2(r,z)=dR1(r,z)[(1,0)]。J 构造轴向 Schwartz 行 rows(r)(z)=U(r,z)，以及真实径向 Schwartz 截面

\[
q_\xi(r)=\int_{\mathbb R}e^{-2\pi i z\xi}U(r,z)\,dz
=\mathcal F_z\bigl(\mathrm{rows}(r)\bigr)(\xi).
\]

每个 xi 都得到实际 SchwartzMap，而非只得到一个有衰减数值的函数。一、二阶导数满足

\[
q_\xi'(r)=\int e^{-2\pi iz\xi}R1(r,z)\,dz,
\quad q_\xi''(r)=\int e^{-2\pi iz\xi}R2(r,z)\,dz.
\]

若同一实际 U 满足 R1(0,z)=0 对所有 z 成立，则所有 xi 的 q'_xi(0)=0。联合 Schwartz 不自动带有这个轴条件；径向偶性是解析上足够的来源，但本轮目标不把原场的偶性或轴条件当成已经证明。所有 r、xi 均为实数，零、负频率不裁去。

证明中的支配不是新增假设。令 D 为 r 方向的实际 Schwartz 导数，N 由 Lebesgue 测度的 temperate-growth 证明选出，使 w(z)=(1+|z|)^(-N) 真正可积。对每个 G=D^nU 和每个 k，联合半范数给出一个 C>=0，使

\[
|r|^k|G(r,z)|\le Cw(z)\qquad(\forall r,z).
\]

使用乘积空间的 max 范数时，|r|^k(1+|z|)^N≤(1+max(|r|,|z|))^(k+N)，从而得到这个界。实际连续性给出可测性，k=0 的界支付微分移入积分的全局可积支配。再对 D^nU 递归得到任意阶径向导数；积分同一支配给出它的所有径向加权界。最后构造真正的 SchwartzMap。N、C 可以依赖导数阶、权阶与 U，不是原 NS 尺度上的统一常数。

O 在同一份候选源码内重放完整 J（见目标及源码逐字比较），再对同一 rows/q 构造每个 r 的 Schwartz 源行

\[
H(r,\cdot)=R2(r,\cdot)+\frac3rR1(r,\cdot)+\partial_z^2\mathrm{rows}(r).
\]

在 r>0，实际 Fourier 满足

\[
\widehat H(r,\xi)=q''_\xi(r)+\frac3r q'_\xi(r)-(2\pi\xi)^2q_\xi(r).
\]

轴向导数的两个 2pi i xi 相乘产生负平方，径向导数与积分交换没有虚数乘子。识别 k=2pi xi 后，这正是 #285 B 的径向谱算子；无输出预算前件，无抽象代理源。这里的 H 是源，不是 NS 漂移。

轴端须分开审查：Lean 的 3/r 在 r=0 总定义为0，因此本轮 H(0,z)=R2(0,z)+U_zz(0,z)。若 U_r(0,z)=0，经典连续源应取 4R2(0,z)+U_zz(0,z)。二者只差轴上的取值；物理 r dr dz 的 L² 不受该零测集改值影响，但不能将这个事实改称已经形式证明了经典延拓或源的整体正则。O 的物理算子结论明确只在 r>0。每行是 Schwartz 也不自动证明 H 的联合可测或乘积 L²。

与 #285 的准确交接：J/O 对一般联合 Schwartz U 支付 rows、真实 q、径向 Schwartz、微分交换及有实际轴前件的 q 轴条件和正半轴算子接口；#285 仍以完整 F/C 为前件，原场 U∈S(R²)、原 H=Omega_z、物理源 HP/HS 联合可测及实际源 MemLp 仍需独立支付。本轮没有把这项子类输入冒充原三维类的结论，也没有重新支付任何 Pc 或有符号功。下一有限任务是处理轴商的经典延拓与源的实际加权 L²/可测接口，再接原三维识别。

原 eps/K/eta、两独立平方范数渐近、三个 minimax 消费者及同记录构造、静态范畴和固定 eps 的非统一能量范围均保持。原 P02/W/上界及完整形式组合仍开放，NS127/Gaussian 历史及并发 Xi 原门不改。此项是标准 Fourier 分析接口的具体核验，不宣称新 Fourier 定理、原创性确认、sqrt3 最优性、整篇 Lean/NS 或外部同行评审。
