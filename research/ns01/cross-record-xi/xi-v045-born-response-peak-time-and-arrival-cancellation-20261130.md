# Ξ v0.45 按滚动峰值时间筛除近出生功

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main 124f2a2c90df3d49eae4292fda8c5d36fa2cc970。直接输入为 [Ξ v0.44 的实际同区正功](xi-v044-same-window-local-work-and-cancellation-20261130.md)、[NS-154 的长耗散龄查询](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)、[NS-155 的实际传播及物理滞后](../radial-stretch/NS-155-two-clock-memory-20261129.md) 和 [Ξ v0.42 的滚动峰值](xi-v042-exact-peak-cover-and-heat-age-selection-20261130.md)。

本轮取得一个对所有接收权成立的近出生绝对功界。应用到 NS-154，可在保留固定正比例的同时，要求出生与接收之间通过一段统一的滚动峰值累计时间。应用到 v0.44，可在原接收区直接看到其余空间来源对同窗带标签到达的首阶抵消。

## 1. 真实出生响应与累计时间

取黏性一、全空间、无外力、严格轴对称、有限能量的同一正规 NS 父解，保留 NS-154／155 正规子区间的条件。设其有限环量界为 \(G_*=\sup_t\|ru^\theta(t)\|_\infty\)，固定正规截点 \(a>0\)。令
\[
m(t)=\max\left\{a^{-1/2},\ \sup_{0\le v\le t}\|u(v)\|_\infty\right\},\qquad
\mathcal T(s,t)=\int_s^t m(v)^2\,dv .
\]
\(\mathcal T\) 是出生至接收间按速度峰值平方累计的时间，量纲为零。下限 \(a^{-1/2}\) 给所有出生时刻留出同样的归一化平滑区间。高记录的 \(M_n\) 最终超过这一下限。

写 \(F=u^\theta/r\)、\(H_j=(F^2-j^2)_+\)、\(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。对任何 \(\ell\ge k>0\)，定义实际单位出生时间响应
\[
G_\ell(t;s)=S_b(t,s)\,\partial_z H_\ell(s),\qquad
U_\ell(t;s)=-\partial_z(-L_5)^{-1}G_\ell(t;s)
\quad (a\le s<t).
\]
这里 \(S_b\) 始终是原父解子午漂移下的齐次传播。原功对一个实际因果配对集合 \(\mathcal E\) 及 \(0\le q(t,r,z)\le1\) 可写为
\[
\mathcal W_{\mathcal E}^{q}(J)
=-\int_{t\in J}\int_{s:(s,t)\in\mathcal E}
     \int q\,U_\ell(t;s)H_k(t)r^2\,dr\,dz\,ds\,dt .
\]
源密度此处取全空间的 \(H_\ell\)。接收权 \(q\) 可任取可测权。记
\[
P_c^{q}(J)=\int_J\int q\left(r^2|\nabla F|^2+\tfrac12 F^2\right)\,dr\,dz\,dt,
\qquad P_c(J)=P_c^1(J).
\]
同一出生响应及其全空间恢复见 NS-155 §1；升维形式的原轴对称方程见 [Hou–Jin–Liu，式 (2.3)–(2.5)](https://users.cms.caltech.edu/~hou/papers/HJL-JNLS-2017.pdf)。

## 2. 短累计时间的全空间界

存在仅依赖 \(G_*\) 的常数 \(C_G\)。对 \(\mathcal T(s,t)\le1\)，有
\[
|G_\ell(t;s;r,z)|\le \frac{C_G m(s)^5}{(1+m(s)r)^3},\qquad
|U_\ell(t;s;r,z)|\le \frac{C_G m(s)^4}{(1+m(s)r)^2}.
\tag{1}
\]
特别地，\(r^2|U_\ell(t;s;r,z)|\le C_G m(s)^2\)。对 \(0<\theta\le1\)，若 \(\mathcal E\subset\{\mathcal T(s,t)\le\theta\}\)，任意正规接收时段 \(J\) 上有
\[
\int_{t\in J}\int_{s:(s,t)\in\mathcal E}
     \int q\,|U_\ell(t;s)|H_k(t)r^2\,dr\,dz\,ds\,dt
\le C_G\theta\,P_c^q(J).
\tag{2}
\]
上式常数允许统一增大。它逐出生时刻取绝对值，所以对额外限制实际耗散年龄的子查询也成立。

**出生端。** 固定 \(s\)，按 \(m_s=m(s)\) 做 NS 缩放，将 \(s\) 放在时间零。在它之前 \(|V|\le1\)，有至少一单位归一化历史。由有界 mild 局部平滑，在出生切片上 \(V,\nabla V,\nabla^2V\) 有统一界。具体可在出生前一个固定的短归一化间隔重启 mild 公式，再用相应正时间导数估计。[KNSS，Proposition 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)

在 \(r'\le1\)，轴对称光滑性使 \(V^\theta\) 和 \(\partial_{z'}V^\theta\) 在轴上为零，沿固定径向射线除以 \(r'\) 后，两者仍分别由一、二阶导数控制。在 \(r'\ge1\)，\(r'V^\theta=\Gamma\) 给 \(|F'|\le G_*/r'^2\)，平滑给 \(|\partial_{z'}F'|\le C/r'\)。对 \(\ell'=\ell/m_s^2\)，由阈值截断的弱链式法则得到
\[
|\partial_{z'}(F'^2-\ell'^2)_+|
\le 2|F'||\partial_{z'}F'|
\le C_G(1+r')^{-3}.
\tag{3}
\]
可用一阶 Lipschitz 常数至多一的正部平滑逼近取极限。阈值不进入常数。

**传播。** 在同一个出生单位内，扩散时长 \(D=m_s^2(t-s)\) 至多为 \(\mathcal T(s,t)\)。五维实际漂移的积分上界是 \(m_s\int_s^t m(v)\,dv\)，也至多为 \(\mathcal T(s,t)\)。这两条界都来自 \(m(v)\ge m_s\) 于 \(v\ge s\)。从接收点读回出生切片的 Itô 表示中，逆时间漂移的路径位移绝对值因而至多为一，布朗位移为 \(\sqrt2 B_D\)。正规区间内的升维漂移光滑有界。对有界初值的公式可先由平滑逼近及停时得到，随后用有界收敛。

设 \(y'\) 是五维接收点，径向变量是前四维向量的长度，\(X'\) 为上述过程的出生端。沿路径
\[
1+|y'_\perp|\le (1+|X'_\perp|)(1+|X'-y'|),\qquad
\mathbb E(1+|X'-y'|)^3\le C .
\]
故 (3) 的径向衰减在实际传播后由同一个 \((1+r')^{-3}\) 控制。还原 \(\partial_zH_\ell\) 的出生尺度 \(m_s^5\) 得到 (1) 的第一式。

**Hodge 恢复。** 在出生单位，五维 Newton 导数绝对核由 \(C|x-y|^{-4}\) 支配。在轴向变量积分后，只余四维径向变量上的核 \(C|x_\perp-y_\perp|^{-3}\)。所需的绝对卷积界为
\[
\int_{\mathbb R^4}\frac{(1+|y|)^{-3}}{|x-y|^3}\,dy
\le C(1+|x|)^{-2}.
\tag{4}
\]
当 \(|x|\le2\)，可积的近端奇性和 \(|y|^{-6}\) 的尾给常数。当 \(R=|x|>2\)，在 \(|y|\le R/2\) 用 \(C R^{-3}\) 的核及 \(O(R)\) 的权积分。在 \(|x-y|\le R/2\) 用 \(C R^{-3}\) 的权及 \(O(R)\) 的核积分。两距离皆至少 \(R/2\) 且 \(|y|\le 2R\) 的部分有界于 \(C R^4 R^{-6}\)，最后 \(|y|>2R\) 积分 \(|y|^{-6}\) 给 \(C R^{-2}\)。这也验证了恢复的绝对尾。\(U_\ell(t;s)\) 对一单位物理出生时间，缩放因子是 \(m_s^5\) 乘一阶势因子 \(m_s^{-1}\)。于是得到 (1) 的第二式。

**功。** 固定 \(t\)，\(s\mapsto\mathcal T(s,t)\) 连续严格递减，\(-d_s\mathcal T=m_s^2\,ds\)，故 \(\int_{\{\mathcal T\le\theta\}}m_s^2\,ds\le\theta\)。用 \(r^2|U_\ell|\le C_G m_s^2\) 及 \(H_k\le F^2\) 得 (2)。这个证明留下原接收权 \(q\)，无须对 \(q\) 求导或估计边界通量。

## 3. 长耗散龄正功必须越过两道时间限制

若同一父解在有限 \(T_*\) 首次不可续，固定 \(a,\ell,k\)，则 NS-154 给 \(P_c(a,T)\to\infty\)。原耗散年龄为
\[
\operatorname{age}_k(s,t)=P_{k/2}(a,t)-P_{k/2}(a,s).
\]
取固定 \(\eta>0\)、\(\tau_0>0\) 及 \(0<\theta\le1\)。设
\[
\mathcal E_*=\left\{(s,t):
a\le s<t,\quad
\operatorname{age}_k(s,t)>\eta,\quad
\mathcal T(s,t)>\theta,\quad
0<t-s<\tau_0
\right\}.
\]
NS-154 (154.9) 给出长耗散龄功相对 \(P_c\) 的下极限至少为 \(2/3-16\sqrt2\,\eta\)。由 (2)，去掉 \(\mathcal T\le\theta\) 的实际出生配对损失至多 \(C_G\theta P_c(a,T)\)。由 NS-155 (155.2)，去掉 \(t-s\ge\tau_0\) 的绝对损失一致有限。于是
\[
\liminf_{T\uparrow T_*}
\frac{\mathcal W_{\mathcal E_*}^1([a,T])}{P_c(a,T)}
\ge \frac23-16\sqrt2\,\eta-C_G\theta .
\tag{5}
\]
例如 \(\eta=1/(96\sqrt2)\)，\(\theta\le\min(1,1/(6C_G))\) 时，保留功的下极限至少为 \(1/3\)。对每个固定 \(\tau_0>0\) 均成立，取极限时先固定 \(\tau_0\)。又因 \(m\) 非减，\(\mathcal T(s,t)>\theta\) 强迫 \(t-s>\theta/m(t)^2\)。因此这些实际高源在物理时间上可以任意近，但仍须跨过以接收时刻滚动峰值定标的正时间下界。结论同时要求原长耗散龄查询。

式 (5) 还使同一查询的实际压缩场 \(U_*(t)=\int_{s:(s,t)\in\mathcal E_*}U_\ell(t;s)\,ds\) 在任意晚段的超接收阈值区，有正测度的点满足 \(-r^2U_*\ge1/8\)。否则该晚段的正功至多 \((1/8)\int H_k\le P_c/4\)，前缀有限，与 \(1/3\) 冲突。此点态后果使用的是该查询自己的场，作用位置仍需与原首达配对。

## 4. 回到 v0.44 的同一个接收区

沿用 v0.44 的内窗起点 \(t_b\)、终点 \(\hat t\)、后半段 \(J\)、接收权 \(q\le Q\) 和同一个实际来源 \(pH_\ell\)。\(\hat t-t_b=\delta^2/M_n^2\)，且所有时刻在原峰值记录以前。充分高时 \(m(v)\le M_n\) 于内窗。因此同一内窗中的所有出生／接收对满足 \(\mathcal T\le\delta^2\)，不论实际耗散年龄。

把内窗内所有空间来源加回。对其全空间密度 \(H_\ell\)，由 (1) 的第一式，
\[
\left|\int_{t_b}^{\hat t}G_\ell(\hat t;s)\,ds\right|
\le C_G M_n^3\int_{t_b}^{\hat t} m(s)^2\,ds
\le C_G M_n^3\delta^2 .
\]
v0.44 的接收权 \(q\) 的物理体积 \(\int q\,r\,dr\,dz\) 为 \(O(\delta^2 M_n^{-3})\)。所以在 v0.44 的同一个接收点集和终端，
\[
\int q\,\left|\Omega_{[t_b,\hat t]}(\hat t)\right|\,r\,dr\,dz
\le C\delta^4 .
\tag{6}
\]
另一方面，v0.44 的原标签满足 \(\sigma\int q\Omega_p(\hat t)\,r\,dr\,dz\ge c\delta^3\)。全密度的来源恒等式 \(H_\ell=pH_\ell+(1-p)H_\ell\) 在同一实际传播下精确可加。故对充分小的统一 \(\delta\)，
\[
\sigma\int q\,\Omega_{1-p}(\hat t)\,r\,dr\,dz
\le C\delta^4-c\delta^3\le-\tfrac{c}{2}\delta^3 .
\tag{7}
\]
式 (7) 与 v0.44 的周边接收功抵消是两个实际等式上的信息。这里是同一接收区内，互补出生来源抵消标签的到达主阶。全体新生到达上界 \(\delta^4\) 与 v0.44 实际源内部线性分项的到达量级一致。

同一 \(Q,J\) 上，全部 \(\mathcal T\le\delta^2\) 的高源绝对功至多 \(C_G\delta^2 P_c^Q(J)=O(\delta^6)\)。这里 \(P_c^Q(J)\) 的 \(\delta^4\) 上界直接来自 v0.44 源小窗内的统一导数和面积时间缩放。若同一 \(Q,J\) 的实际长耗散龄查询达到 \(c_*P_c^Q(J)\)，其中 \(c_*>0\) 独立于内窗尺度 \(\delta\)，选 \(\theta\) 使 \(C_G\theta\le c_*/2\)。则至少 \(c_*P_c^Q(J)/2\) 的净功必须跨越 \(\mathcal T>\theta\)。当 \(\delta^2<\theta\)，这些出生必早于内窗起点 \(t_b\)。这是检验实际净功的必要条件。数值上同量级的 \(\delta^6\) 周边负功仍可由同一内窗其余来源的功抵消；当 \(\delta\downarrow0\)，内窗近出生可承担的正比例至多为 \(O(\delta^2)\)。

## 5. 实质进展评估

- **全局时间限制。** 对同一实际父解，给出了原正功消费者的无空间截断近出生预算。NS-154／155 的正功必要性由此带有量化的非零滚动峰值时间门槛，结论覆盖整个实际时间前缀。
- **同区抵消。** 在 v0.44 的原接收区，带标签到达虽有 \(c\delta^3\) 下界，互补出生来源抵消其主阶，全内窗新生到达绝对量至多 \(C\delta^4\)。这补上了接收者保持不变时的来源加回检验。
- **余项和下一动作。** (5) 的全局正功仍需定位到实际首达 \(I_n\) 的接收者。下一项在原 \(Q\) 上只追踪 \(\operatorname{age}_k>\eta\) 且 \(\mathcal T>\theta\) 的出生响应，核对其净功和 \(P_c^Q(J_n)/P_c(I_n)\) 的轴向分布。发散热龄及早期耗散尾继续开放。
- **证据。** 手工解析结合原实际传播、Hodge 与物理缩放，待独立复核。在线 BRK 未公开 NS-01 的同父历史契约，本轮数学输入固定在所列仓库版本。
