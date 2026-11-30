# NS-128 / P03：全阶 Gaussian 控制与原场 Schwartz 解析闭合

2026-11-30（Asia/Shanghai）。起始 main：b3e0730497601b2d8e2bf596fdbbf19ba7cfa6bc（PR #122）。接续[全空间 div/curl 与物理 Ω 延拓](NS-128-P03-global-divcurl-axis-accepted-20261130.md)和[实际圆盘表示及全三维光滑提升](NS-128-P03-cartesian-axis-smooth-accepted-20261130.md)，对象仍为[论文 v0.2](manuscript-v0.2-20261129.md) 的原 q、Y、任意原偶 C∞ cutoff ρ、y=ρY、子午速度 b 及物理 Ωc。原稿及历史证据保持原样。

本轮新增形式验收原 q 的全部混合导数、两求导次序一致、任意多项式权重的 strip 一致半 Gaussian 界，以及每阶实际 s 导数的轴向 SchwartzMap 切片。原 yc、子午 b、物理 Ωc 的三维 Schwartz 归属另由下文完整解析组合支付；整体 Cartesian SchwartzMap 实例尚未形式认证。

**证据分层。** 下文给出上述原三维物理场的全阶快速衰减与 Schwartz 归属的完整解析证明。新增形式目标覆盖原 q 的全部混合导数、带任意多项式权重的 strip 一致 Gaussian 界，以及每个实际 s 阶导数的轴向 `SchwartzMap` 切片；三维角积分的全阶预算、cutoff 组合与整体 `SchwartzMap ((ℝ×ℝ)×ℝ) ...` 实例尚未在同一形式目标内验收。解析闭合不写成完整场的 Lean 认证。

## 1 精确全阶核目标

保留原定义 q(s,z)=Re exp((s+iz)²)。令复多项式
\[
P_0(w)=1,\qquad P_{n+1}=P_n'+2wP_n,\qquad E_n(w)=P_n(w)e^{w^2}.
\]
定义真实混合导数 Dᵢⱼ(s,z)=∂ₛⁱ∂zʲq(s,z)，在 Lean 中直接使用两次 `iteratedDeriv`。冻结目标同时给出全部 i,j∈ℕ、全部实 s,z 的
\[
D_{ij}(s,z)=\Re\{i^jP_{i+j}(s+iz)e^{(s+iz)^2}\},\qquad
\partial_z^j\partial_s^i q=D_{ij}.\tag{1}
\]
此处公式内 i^j 的 i 为虚数单位；下标 i 是自然数求导阶，Lean 以 `Complex.I^j` 消歧。

任意 i,j,k∈ℕ 和任意 R≥0，目标还证明存在 C=C(i,j,k,R)>0，使
\[
\sup_{|s|\le R}(1+|z|)^k|D_{ij}(s,z)|
\le C e^{-z^2/2}\quad(z\in\mathbb R).\tag{2}
\]
量词是先固定任意阶与 strip，再取常数，对全部 s,z 一致；没有新增待证包络前件。最后，对每个 i 和每个实 s，目标实际构造 f∈SchwartzMap(ℝ,ℝ)，逐点等于 z↦∂ₛⁱq(s,z)。这最后一项是轴向切片，不是整空间 q(s,z) 的 Schwartz 断言；未截断的 q 沿 z=0 随 |s| 增长。

形式证明从 Eₙ′=Eₙ₊₁、真实复到实链式法则和两次自然数归纳得到 (1)，不以形式符号求导代替实际 `deriv`。一般有限多项式的 strip 范数有 C₀(1+|z|)ᵈ 界，且 |exp((s+iz)²)|=exp(s²−z²)。对任意 ℓ，指数级数的真实不等式 x^ℓ/ℓ!≤eˣ 给方便界
\[
(1+|z|)^\ell e^{-z^2}
\le4^\ell\ell!e^{1/2}e^{-z^2/2}.\tag{3}
\]
取 x=(1+z²)/2，使用 1+|z|≤4x 即可。将 ℓ=k+d 代入便得 (2)。这是有限性方便常数，不回填 P03 原锐常数预算。切片的 `SchwartzMap.decay'` 通过真实 `norm_iteratedFDeriv_eq_norm_iteratedDeriv` 和 (1)(2) 支付，光滑性由实际复多项式与指数的 C∞ 得到。

## 2 从原圆盘表示得到全部 Cartesian 导数

写 x=(a,b,z)、Rₕ=√(a²+b²)，Yc(x)=Y(Rₕ,z)。此前证书已经证明对全部 a,b,z（含轴）
\[
Y_c(a,b,z)=\frac2\pi\int_0^1t\int_0^\pi
q\bigl(t(a\cos\theta+b\sin\theta),z\bigr)\,d\theta\,dt.\tag{4}
\]
对任意多重指标 α=(α₁,α₂,α₃)，令 h=α₁+α₂、j=α₃。被积参数区间固定且紧；q 的任意阶导数连续，在任意局部 x 紧集与参数紧集上有一致有限界。因此每一步参数求导均可用紧集支配交换，有限归纳给出
\[
\partial^\alpha Y_c(x)=\frac2\pi\int_0^1t^{h+1}\int_0^\pi
(\cos\theta)^{\alpha_1}(\sin\theta)^{\alpha_2}
D_{hj}\bigl(t(a\cos\theta+b\sin\theta),z\bigr)\,d\theta\,dt.\tag{5}
\]
没有在轴点微分 Rₕ。Cauchy–Schwarz 与 cos²+sin²=1 给 |t(a cosθ+b sinθ)|≤Rₕ。当 Rₕ≤2，由 (2) 取 strip R=2，任意 k 得
\[
(1+|z|)^k|\partial^\alpha Y_c(x)|
\le\frac{2}{h+2}C(h,j,k,2)e^{-z^2/2}
\le C(h,j,k,2)e^{-z^2/2}.\tag{6}
\]
归一化来自 (2/π)·π·∫₀¹t^{h+1}dt=2/(h+2)；径向 Jacobian t 保留。h=0 时系数为1，不产生额外2π。

## 3 原 cutoff 与真实标量的 Schwartz 归属

对任意原偶实 C∞ ρ，保留 |r|≤1 时 ρ=1、|r|≥2 时 ρ=0 的前件。设 χ(a,b)=ρ(Rₕ)。在轴的 Rₕ<1 邻域它恒为1，离轴使用普通平方根复合，故 χ∈C∞(ℝ²)。χ 及每阶水平导数在 Rₕ>2 为零，支撑于闭圆盘 Rₕ≤2；连续性及该圆盘紧性给每阶导数的全局有限上界。这里没有要求 ρ 非负、单调或具有跨 cutoff 的一致导数预算。

原实际标量 yc=χYc。有限阶 Leibniz 公式为
\[
\partial^\alpha y_c=
\sum_{\gamma_1\le\alpha_1,\ \gamma_2\le\alpha_2}
\binom{\alpha_1}{\gamma_1}\binom{\alpha_2}{\gamma_2}
(\partial^{\gamma_1,\gamma_2}\chi)
\partial^{\alpha_1-\gamma_1,\alpha_2-\gamma_2,\alpha_3}Y_c.
\]
χ 不依赖 z。结合 (6)，对每个 α,k 存在有限 Bρ,α,k，使全空间上
\[
(1+|z|)^k|\partial^\alpha y_c(x)|
\le B_{\rho,\alpha,k}e^{-z^2/2},\qquad
\partial^\alpha y_c=0\ \text{于 }R_h>2.\tag{7}
\]
这包括轴上的每阶导数和截断边界，不是仅在正半径或每个固定 r 的估计。

在支撑内 ‖x‖≤2+|z|，故 (1+‖x‖)ᴺ≤3ᴺ(1+|z|)ᴺ。取 (7) 的 k=N，得到全部多重指标和任意幂的全空间一致有界性。对 ℝ³ 的坐标基，n 阶 Fréchet 导数展开为3ⁿ个坐标项，每项坐标系数的绝对值不超过各方向范数的乘积，故
\[
\|D^ny_c(x)\|\le3^n\max_{|\alpha|=n}|\partial^\alpha y_c(x)|.
\]
该估计对本文的乘积最大范数以及标准 Euclidean 范数均适用。因此所有 ‖x‖ᴺ‖Dⁿyc(x)‖ 有限，正是 mathlib 的 Schwartz 定义；原 yc 属于三维 Schwartz 类。常数可以依赖 ρ、α、N，不宣称对所有 cutoff 或缩放参数统一。

## 4 原子午速度的全部导数

使用已在全部点证明与原分量相同的真实 Cartesian 公式
\[
\mathbf b=(-a\,\partial_z y_c,-b\,\partial_z y_c,
2y_c+a\,\partial_a y_c+b\,\partial_b y_c).
\]
任意 α 的 b₁ 导数恰为
\[
\partial^\alpha b_1=-a\,\partial^{\alpha+e_z}y_c
-\alpha_1\partial^{\alpha-e_a+e_z}y_c,
\]
α₁=0 时第二项省略；b₂ 同理。第三分量为
\[
\partial^\alpha b_3=(2+\alpha_1+\alpha_2)\partial^\alpha y_c
+a\partial^{\alpha+e_a}y_c+b\partial^{\alpha+e_b}y_c.\tag{8}
\]
所有项仍在 Rₕ≤2 支撑，|a|,|b|≤2。由 (7) 得每阶导数、任意 z 权重的 Gaussian 界，再按上一节转换为全空间 Schwartz 半范数。所以每个 b 分量及向量 b 均为 Schwartz。U=−∂zyc 和 V=−∂²zyc 也得到同样结论；本项不覆盖其他旋流参数族的全部组合。

## 5 物理 Ωc：先消除轴奇性，再作全阶估计

物理 Ωc 在 Rₕ>0 等于原 −L₅(ρY)，轴上取0。此前形式证书已经支付它的全空间 C∞ 与 Rₕ<1、Rₕ>2 的消失。定义水平系数（轴上皆取0）
\[
A(a,b)=-\rho''(R_h)-3\rho'(R_h)/R_h,\qquad
C(a,b)=-2\rho'(R_h)/R_h.
\]
由于原 ρ 在内外开区局部恒定，ρ′、ρ″ 在其中为零。A、C 在 Rₕ<1 的整个邻域恒零，离轴为普通光滑复合；因此它们是全局 C∞，各阶水平导数均支撑在紧环带 1≤Rₕ≤2，且有有限上界。

真实 cutoff 乘积公式及 Euler 径向身份 a∂aYc+b∂bYc=RₕYr(Rₕ,z) 在正半径给
\[
\Omega_c=A Y_c+C(a\partial_aY_c+b\partial_bY_c).\tag{9}
\]
轴上两边皆零，所以 (9) 是全空间恒等式；两边光滑后才求任意阶导数。有限 Leibniz 展开中的系数及其水平导数都有上述紧环带上界，Yc 的各阶项由 (6) 控制。由此得到与 (7) 同型的每阶、任意多项式权重 Gaussian 界，再得 Ωc 属于三维 Schwartz 类。整个论证没有把 raw L₅ 在 r=0 的默认值当作物理延拓，也没有把本来只在 r>0 成立的公式直接拿到轴上微分。

## 6 文献对照及独立辅助复算

Gaussian 高阶导数中的多项式因子是标准 Hermite 结构。NIST [DLMF 18.5.13](https://dlmf.nist.gov/18.5.E13) 给物理规范 Hₙ 的有限展开；据此或直接核对递推与初值，本轮 Pₙ(w)=(-i)ⁿHₙ(iw)。DLMF 的 Hₙ 与本轮 Pₙ 的系数符号不同，不能直接混用。

固定 mathlib 版本中的 [Hermite/Gaussian 源码](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/RingTheory/Polynomial/Hermite/Gaussian.lean) 已证明 Gaussian 实导数与 Hermite 多项式的关系；[定义源码](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/RingTheory/Polynomial/Hermite/Basic.lean)明确采用概率规范 Heₙ，与 exp(−x²/2) 配套。本轮重新绑定原复指数 q、两个真实求导次序和 strip 一致性；这些目标与单变量 Gaussian 定理的范围不同。以上对照说明方法的标准来源，不确认整篇论文原创性或文献覆盖完整。

[辅助复算](lean/NS128-schwartz-decay-20261130/independent-schwartz-audit.py)和[输出](lean/NS128-schwartz-decay-20261130/independent-schwartz-audit.json)检查有限阶 Pₙ、混合导数、圆盘导数归一化及速度 Leibniz 系数。有限检查不替代全称证明；[内部自审](lean/NS128-schwartz-decay-20261130/self-audit.md)明确哪些结论是形式验收、哪些是上述解析组合。

## 7 形式证据及失败保留

当前工作区 `ws_f02760ab1870445fa6127afdd08ac616`，revision `c31238782be89d01aee822e83c3966fb8da9becf6d0dd6ac1c4ab9f2300277ab`；
target digest `44cb3a5f7f65663fe0d07f6f220e4b771a8dd58c5bff4601dc4f46f35607bb86`。
Formal 任务 `lean_82d5668549ee4e6a95297c99eb0a8eb9`，attempt `attempt_e1de9371d7d64a1388e6a4511fc410b0`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 59.208 秒、user CPU 26.668598 秒。

[实际 Candidate](lean/NS128-schwartz-decay-20261130/Candidate.lean) SHA-256 `058b96ef2fada8f010774ac27e79c9b56ad51f00d8e12f793555773d9869cbd8`；
[实际 FrozenBase](lean/NS128-schwartz-decay-20261130/FrozenBase.lean) SHA-256 `4dbbc94f7d8e0454eb7545e037715d244e2046ba667d77b6d54d83b6c18b4f1e`。
[正式回读](lean/NS128-schwartz-decay-20261130/formal-readback.json)、[分阶段回读](lean/NS128-schwartz-decay-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-schwartz-decay-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-schwartz-decay-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-schwartz-decay-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-schwartz-decay-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


[探索记录](lean/NS128-schwartz-decay-20261130/history-readback.json)保留实际诊断／编译修正、源码／日志身份与已知成本。本轮保留4个不可变探索修订：前两次为带有意停止的分段诊断，保留真实导数接口、指数不等式参数与多余化简的编译修正；第三次完整源码修正了 Schwartz 结构构造与实到复线性映射的光滑性接口；第四次完整 Explore 编译通过，再对同一修订运行本正式任务。没有资源失败、增加前件、改动原数学 term、SDK 或执行限额；诊断停止没有提交 Formal。

## 8 完成边界与下一有限项

本轮在解析层闭合原 yc、子午 b、物理 Ωc 的三维 Schwartz 归属，并形式支付全阶实际核界和每阶实际轴向 Schwartz 切片。**整体三维 SchwartzMap 实例、全阶角积分预算与 cutoff 组合尚未形式验收**；下一有限项应将 (5)(6) 的实际角积分全阶导数与统一预算接入形式目标，再组合原三维 SchwartzMap 实例。

五项实际残差、两条独立 mS+O(1) 平方范数、完整 T 和完整 NS-128/129 继续单列。生产契约仍为归一化周期光滑瞬时场；本整空间结果不自动绑定生产消费者，五项根义务不结清。原三类 minimax、全部 η/ε 量词、同记录反射／平移、静态范畴及固定 ε 的非统一能量边界保持；旧 NS-127、Gaussian 与其他历史证书不自动升级。不称完整 Lean、已确认原创、独立同行评审或 NS 时间历史结论。

整合基准 main：fb9a985c86f60b9843d386407838c510e9f6bfdf。只追加 STATUS 原 NS-01 行，保留并发 Ξ 与 CloudLab。
