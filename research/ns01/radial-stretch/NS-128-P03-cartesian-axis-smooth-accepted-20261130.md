# NS-128 / P03：原标量与子午速度的完整三维轴端光滑提升

2026-11-30（Asia/Shanghai）。起始 main：08f2576b9cca14cde48d11be38d7a537206fa06b（PR #117）。接续[离轴实际 div/curl](NS-128-P03-offaxis-divcurl-accepted-20261130.md)，直接使用[论文 v0.2](manuscript-v0.2-20261129.md) 的原 q、Y、ρ、y。原稿、[轴端解析展开](manuscript-v0.2-p02-p03-axis-audit-20261129.md)和历史证书不覆盖、不改写。

本轮已在同一冻结目标内验收原角平均的圆盘表示、Yc 与原 yc 的全三维 C∞、实际偏导组成的全局子午速度 C∞、离轴原分量身份及完整轴值。

## 精确对象与冻结结论

沿用
\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\qquad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta.
\]
令 R(a,b)=√(a²+b²)、Yc(a,b,z)=Y(R(a,b),z)。冻结目标包含全部实 a,b,z 的实际恒等式
\[
Y(R(a,b),z)=\frac2\pi\int_0^1 t\int_0^\pi
q\bigl(t(a\cos\theta+b\sin\theta),z\bigr)\,d\theta\,dt,\tag{1}
\]
以及 **Yc 在完整 ℝ³ 上 C∞**，包括 a=b=0 的整个轴。ℝ³ 以 ((a,b),z) 的实乘积坐标编码。

对任意原实偶 C∞ cutoff ρ，保留 |r|≤1 时 ρ=1、|r|≥2 时 ρ=0 的全部前件，令 y=ρY、yc(a,b,z)=y(R(a,b),z)。定义真实笛卡尔偏导组成的全局速度
\[
\mathbf b=(-a\,\partial_z yc,-b\,\partial_z yc,
2yc+a\,\partial_a yc+b\,\partial_b yc).
\]
同一冻结目标证明 yc 与此三分量速度在完整 ℝ³ 上 C∞；全部偏导使用实际 `deriv`。对 R>0，另证与 PR #117 的原离轴分量一致：
\[
\mathbf b(a,b,z)=\bigl(-a y_z(R,z),-b y_z(R,z),2y(R,z)+R y_r(R,z)\bigr).\tag{2}
\]
对全部实 z，目标还给出实际轴值
\[
yc(0,0,z)=e^{-z^2},\qquad
\mathbf b(0,0,z)=(0,0,2e^{-z^2}).\tag{3}
\]
原 C∞ 阶为 N=↑(⊤:ℕ∞):WithTop ℕ∞，没有换成解析阶。没有新增待证的光滑性、角平均恒等式、导数身份、特殊 cutoff、非负性或单调性前件。目标对所有原 cutoff 成立；完整主定理中的 cutoff 选择与存在性仍随全定理实例单列。

## 圆盘平均恒等式的复算

证明不需要在轴点微分 √(a²+b²)。先对一般实 C¹ 函数 f 定义
\[
Z(r)=\frac2\pi\int_0^\pi\sin^2\theta f(r\cos\theta)\,d\theta,
\quad K(r)=\frac2\pi\int_0^\pi f(r\cos\theta)\,d\theta.
\]
真实参数求导和对 sinθ cosθ f(r cosθ) 的角向分部积分给
\[
2Z(r)+rZ'(r)=K(r).
\]
端点由 sin0=sinπ=0 消失。对 t²Z(rt) 在 0≤t≤1 应用真实微积分基本定理：
\[
Z(r)=\frac2\pi\int_0^1t\int_0^\pi f(rt\cos\theta)\,d\theta\,dt.\tag{4}
\]
(4) 对全部实 r 成立，包含 r=0，没有除以 r。

原 q 对 s 偶。令 c=a+ib、φ=arg c；实际恒等式 |c|cosφ=a、|c|sinφ=b 在 c=0 也成立。于是
\[
a\cos\theta+b\sin\theta=R\cos(\theta-\varphi).
\]
对偶 f，f(Rt cosθ) 具有 π 周期；长度 π 的积分不随起点改变。因此角积分的平移把 (4) 变成 (1)。arg 只用于逐点相等证明，未对 arg 或轴点的平方根求导。

若写成整个圆盘的均匀面积平均，(1) 的系数为 1/π；用偶性缩为半周角积分后正是 2/π。径向 Jacobian **t** 不可遗漏。f=1、s²、s⁴ 时分别恢复 1、R²/4、R⁴/8。[精确系数辅助检查](lean/NS128-cartesian-axis-smooth-20261130/independent-disk-audit.py)核对了13个径向矩和91个旋转多项式系数，[输出](lean/NS128-cartesian-axis-smooth-20261130/independent-disk-audit.json)全部相等。这是有限算术检查，完整 C¹ 恒等式及实际 q 的绑定以本轮形式证明为准。

## 全局光滑性与原速度连接

(1) 右侧的积分区间固定为 [0,1]、[0,π]；被积函数在 a,b,z,t,θ 中 C∞。对原实核 q=e^(s²−z²)cos(2sz)，两次实际参数积分的光滑性定理给 Yc 全局 C∞。此处不是从 signed r 的偶性或有限轴端 jet 直接跳到三维光滑。

对于 yc=ρ(R)Yc，离轴处使用 R 的普通光滑性。轴点处利用 R 的连续性取得 R<1 的邻域，那里原 ρ(R)=1，故 yc 与已光滑的 Yc 在邻域内精确相等。这样使用原 cutoff 的局部恒值条件完成轴端连接，无需给 √ 本身增加轴端可微性假设。

实际笛卡尔偏导用 Fréchet 导数沿固定坐标方向的取值辨认；C∞ 的 Fréchet 导数仍为 C∞，乘坐标并求和得到全局速度光滑性。R>0 时，链式法则和 R_a=a/R、R_b=b/R、R²=a²+b² 给
\[
a\partial_a yc+b\partial_b yc=R y_r(R,z),
\]
从而得到 (2)。轴上乘坐标的项为零，角权质量为1且 q(0,z)=e^(−z²)，给 (3)。

## 实际形式证据与失败保留

当前工作区 `ws_73eaf7726da943c7827950533c6b3c36`，revision `ab6c9d71000aa9d1861c2e39fba2e678a94e6ac61bd8e2ed7d11e6b2003c5374`；
target digest `ae823d03cb5af7ff6d5cea361c61d472ea44823233c6dab59f852f5f8efad0db`。
Formal 任务 `lean_1e8b60110a4a4dcf82c3321827b7a5e3`，attempt `attempt_bbb0b146afc448da89f91a273a355b1c`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 75.345 秒、user CPU 40.906496 秒。

[实际 Candidate](lean/NS128-cartesian-axis-smooth-20261130/Candidate.lean) SHA-256 `cea7e5a32baa43a99e284b752836062675f84e4dc9f8a9b442affb6fae2dc35c`；
[实际 FrozenBase](lean/NS128-cartesian-axis-smooth-20261130/FrozenBase.lean) SHA-256 `7235c84bfaab07177ba11bbb7f141ebf97eaa7a01a0e519e1cf5355330a8a8e1`。
[正式回读](lean/NS128-cartesian-axis-smooth-20261130/formal-readback.json)、[分阶段回读](lean/NS128-cartesian-axis-smooth-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-cartesian-axis-smooth-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-cartesian-axis-smooth-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-cartesian-axis-smooth-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-cartesian-axis-smooth-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


[内部自审](lean/NS128-cartesian-axis-smooth-20261130/self-audit.md)说明原对象、轴点、归一化、实际偏导和范围。[全部探索历史](lean/NS128-cartesian-axis-smooth-20261130/history-readback.json)保留诊断停止、编译错误、资源失败、实际源码与日志身份及已知成本。本轮共保留19个不可变探索修订：10次资源限额失败、7次含有意停止的诊断检查（其中也保留编译修正）、1次完整源码的坐标导数类型转换错误，以及最终1次完整 Explore 编译通过。最终同一修订再单独运行本正式任务。资源失败的空日志不解读为数学反例；诊断停止不提交 Formal。限制未放宽；通过封闭通用切片引理避免原核实例化的展开耗时，并用预期类型固定坐标方向导数。

## 已完成边界与下一有限任务

本轮取得完整三维 C∞ 提升及实际速度连接；不把 signed 平面 C∞、有限阶轴向 jet 或 r>0 的光滑性冒充这个结论。另一方面，目标没有认证整空间 Schwartz 归属、所有阶 Gaussian 衰减预算、物理 Ω 的轴端平滑延拓、全空间 div/curl 恒等式、五项实际残差、两条独立 mS+O(1) 平方范数或完整 T 的组合。

尤其此前以 3/r 编码的总函数 L₅ 在 r=0 的默认值仍不是物理轴延拓；(2) 明确限定 R>0。下一有限目标是连接全局速度的散度／涡量与物理 Ω 的轴端延拓；随后补全 Schwartz 与原范数、残差及完整消费者组合。

生产契约仍为归一化周期光滑瞬时场，本文整空间对象不自动绑定消费者，五项根义务不结清。旧 NS-127、Gaussian 与早期包络证书保留其历史状态；本项不升级它们。原三类 minimax、全部 η/ε 量词、同记录反射／平移、静态范畴、固定 ε 的非统一能量边界及并发 Ξ 主轨保持。不宣称完整 NS-128/129、完整 Lean、原创性确认、独立同行评审或 NS 时间轨道结论。

整合基准 main：124f2a2c90df3d49eae4292fda8c5d36fa2cc970。仅追加 STATUS 的原 NS-01 行，保留并发 Ξ 与 CloudLab。
