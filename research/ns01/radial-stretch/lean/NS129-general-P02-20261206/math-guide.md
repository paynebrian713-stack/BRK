# 一般 Schwartz 频率层的平方恒等式

本轮接 #275 的全类上界缺口，以 main `0f4c68ff768dea0455a3654afbbf2205f0ca38c5` 中原 P02 为来源，只完成一个频率层引理。R、C 是本轮新冻结目标，分别覆盖真实实值、复值 SchwartzMap，而不是自由命名的导数数组。原稿、旧证书和 FREEZE 不改写。

## 精确陈述

任意 `v : SchwartzMap ℝ ℝ` 或 `SchwartzMap ℝ ℂ`，假设真实导数 `v'(0)=0`，任取实数 k。令

\[
p=v',\qquad G(r)=p(r)/r,\qquad
A_kv=v''+G-k^2v,\qquad L_kv=v''+3G-k^2v.
\]

测度固定为 `radial = (volume.restrict (Ioi 0)).withDensity (ofReal r)`，即正半轴的 \(r\,dr\)，没有角向 \(2\pi\)。`n2 f` 是该实际测度上 `eLpNorm f 2 radial` 的 `toReal`。目标先证明 A、L、G 的加权平方可积与 MemLp，再证明

\[
\int_0^\infty r|L_kv|^2\,dr
=\int_0^\infty r|A_kv|^2\,dr
+8\int_0^\infty\frac{|v'|^2}{r}\,dr
+2k^2|v(0)|^2,
\]

及真实范数版本与两个推论

\[
\|G\|_{L^2(rdr)}\le\frac{\|L_kv\|_{L^2(rdr)}}{\sqrt8},\qquad
|k v(0)|\le\frac{\|L_kv\|_{L^2(rdr)}}{\sqrt2}.
\]

量词包括 k=0 和负 k。没有 Gaussian、径向紧支撑、输出可积性、预设无穷远边界或平方恒等式前件。`v'(0)=0` 是明确输入；本轮未在原三维速度类上替读者证明它。

## 解析复算与形式证明的对应

实值时取 \(H=(v')^2-k^2v^2\)、\(D=H'=2v'v''-2k^2vv'\)。在 r>0 直接展开得到

\[
r L^2=r A^2+8r G^2+2D.
\]

Schwartz 导数衰减给 H(∞)=0，实际轴条件给 H(0)=−k²v(0)²。因此 \(\int_0^\infty D=k^2v(0)^2\)，轴端项的符号为正。这个步骤未把 v(0) 设成零。

可积性不从待证恒等式倒推。真实 v'' 是 Schwartz，存在有限全局界 K。FTC 与 v'(0)=0 给 \(|v'(r)|\le Kr\)，故近轴 \(|G|\le K\)；在 r>1，\(rG^2=(v')^2/r\le(v')^2\)。其他加权平方由 Schwartz 乘积及乘多项式闭合得到；然后由实际 withDensity 引理建立 MemLp 和范数平方的积分表示。因此 `toReal` 没有被用于掩盖无穷范数。

复值证明在同一个目标中逐字重放整个实值证明，再使用实际 Schwartz 的 re/im 连续线性后合成、实际一二阶导数交换和 \(|z|^2=(\Re z)^2+(\Im z)^2\) 组合。C 的定理前件只有实际 v、轴条件和 k，没有“假定 R 成立”前件，也不引用历史任务 ID 充当定理。两者不是两份独立科学证据。

Lean 的除法在 r=0 总定义为零；经典 \(v'/r\) 的轴极限一般是 v''(0)，例如 exp(−r²) 时为 −2。本轮积分只使用 r>0/a.e. 等式，轴值单独取 v(0)。没有把零测集上的总定义冒充经典正则延拓。

## 尺度和证据

若 \(v_\lambda(r)=c\,v(r/\lambda)\)、\(k_\lambda=k/\lambda\)、λ>0，则三个加权平方范数和轴项同时乘 \(|c|^2/\lambda^2\)。复数 c=2−i 的实际剖面缩放由独立脚本精确复算。脚本还包含非偶但 v'(0)=0 的 r³ 修正，说明冻结目标的输入没有偷偷换成 Gaussian 或偶剖面。

R：`lean_d4745a65946a44a6ba8a843350c623ba`；C：`lean_f7053357cbcf4e84b884d656cf72426f`。两项导出时 verified-lemma/current=true，五阶段均 exit 0，实际公理依赖只有 Classical.choice、Quot.sound、propext。完整目标、候选与 FrozenBase/Statements、实际日志及回执哈希见各模块；具体执行史见 execution-history.json。形式验收对应本节精确陈述，不升级原根契约。

## 原 P02 还缺什么

本轮先形式核验原 P02 的一般 Schwartz **频率层平方核**。尚待形式连接：所有 r 的 \(|k v(r)|\) 统一 \(1/\sqrt2\) 迹估计；原三维轴对称速度恢复 U 的一般 Schwartz/轴正则识别；实际轴向 Fourier、导数、Fubini、Plancherel 及 \(L_k\hat U=\widehat{\Omega_z}\) 的绑定；W 的全类 FTC 与对数预算。本轮尚未形式核验整个原类上的解析上界，#275 的有限实数 minimax 表示所需全类消费者界仍未在形式组合中支付。原 NS128/129 解析闭合候选的地位不变。

下一有限项优先给出复值一般频率剖面的全半径迹界，保留原常数、k=0 和真实范数，再接 U/Fourier 桥。可从原 P02 的 Hankel 论证或二维 Fourier 迹估计推进；本轮没有核验该连接。

原 eps/K/eta、两条独立平方范数渐近、三消费者 (C,Pi)、(|C|,Pi)、(C,Pi_Q)、完整同记录反射/平移、静态范畴、固定正 eps 的非统一物理能量边界均保持。原 NS127 与 Gaussian 阻塞/修复历史、并发 Ξ/Pc 和有符号功原义务保留。没有新增 (|C|,Pi_Q) 下界、同父历史排除、支付或生产消费者替换。
