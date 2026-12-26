# NS-01 · 峰值再窄，完整回落也要付费

2026-12-26 · [基准 f08b896](https://github.com/paynebrian713-stack/BRK/commit/f08b896a0c66af6e0715cb1d6814bf1a8098f364) · [上轮窄峰问题](../inward-shell-flux-20261226/peaks.md) · [回落证明](proof.md) · [跨环合计](returns.md) · [原功及预算](budget.md) · [有限复算](check.py)

**本轮回答。** 即使极早跌破半峰，随后把余下的回落拖得任意长，只要旋流四次量真正从峰值降至其 \(e^{-4}\) 倍，原反向功与梯度的这份加权和就有统一正下界。这个结论不要求给出半峰持续时间的下界。

## 1. 不依赖受测路径的回落估计

全空间、无外力、黏性一的光滑有限能量轴对称有旋流 NS 强解，取任意紧正规时间段 \([p,q]\) 且 \(V>0\)。记
\[
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad
 V=\int f^4\,d\mu,\quad W=f^2/\sqrt V,\quad
 d\mathfrak R=\int(u^r/r)_+W^2d\mu\,dt,\quad
 dG_j=\|\partial_j W\|_2^2dt\quad(j=r,z).
\]
置 \(\mathcal G=G_r+G_z,\ \mathcal C=\mathfrak R+3\mathcal G/4\)。[回落稿 (1)、(7)](proof.md) 给
\[
 V(p)\le\tfrac43 V(q)+
       \int_p^q V\left(\tfrac{17}3\,d\mathfrak R+27\,dG_r+4\,dG_z\right),
 \qquad
 \boxed{\ V(q)\le e^{-4}V(p)\ \Longrightarrow\
                    \mathcal C([p,q])>1/18\ } .
\]
做法是从任意起点令径向权沿 \(\sqrt{t-p}\) 变化，再用径向分部积分配方。向内压缩保留有利符号，实际耗费进入原反向功和梯度。常数未作最优性主张。对上轮选出的同一轨道上 \(n\) 个细格，\(n-1\) 次回落在时间上内部不交，故 \(\mathcal C(J)>(n-1)/18\)。其他轨道不能再用相同的时间段收费。

## 2. 接回全部受测读数

沿用[上轮受测范围](../inward-shell-flux-20261226/proof.md)，包括同一假定首次奇异报告列、固定外带与近场损失前件、极小接收档、单端越限受控、出生与接收的半径比和四次量比限制。先把所有活跃细格合并到一条时间轴，利用每个起点都成立的估计构造介于 \(V\) 和 \(4V/3\) 之间的时间函数。未再回落的增长只在[全前缀稿 §3–4](returns.md) 指定的时间组内删去，由固定出生的前向时钟证实原功误差为 \(o(B)\)。

[预算稿 (2)–(4)](budget.md) 给这一分支的原有符号功
\[
 \boxed{\quad |P|\le C_{\rm op}\delta e^\Lambda
 \sqrt{G_z\left(\tfrac{17}9\mathfrak R+9G_r+\tfrac43G_z\right)}+o(B).\quad}
\]
这一步去掉了上次对接收后未来增长倍数的额外限制，允许任意远处补入和任意向外回程。若 \(P\ge cB\)，现须有 \(\mathcal C\gtrsim e^{-\Lambda} B\)，常数依赖原固定参数。若 \(G_z=O(e^{-2\Lambda}B)\)，更须有 \(\mathcal C\gtrsim B\)。原来的 \(C_0\delta e^\Lambda\sqrt{BG_z}\) 上界仍可并用，反向功很大时旧界可能更紧。

## 3. 进展与尚未结算的部分

上轮因窄峰导致的单次回落下界退化已在上述条件内处理。有限能量没有直接给出全前缀 \(\mathcal C\) 的统一上界。原同格分账中 \(\mathfrak R_{\rm rest}\) 可能很大，\(\delta e^\Lambda\) 连同核常数能否被剩余系数吸收也未核实。不能由回落次数增长直接排除首次奇异。限额外、完整 \(D_+^2\)、严格 \(1/8\)、旧 Ξ、同族 Hall 和续解仍开放。

[同半径抵消稿 (4)–(6)](overlap.md) 已在取正负上界之前先沿轴合并。原来整笔反向功的 \(17\mathfrak R/9\) 可换成 \(17\Sigma/9+\Omega\)。其中 \(\Sigma\) 是从原同格上界中实际留出的余额，\(\Omega\le\mathfrak R_{\rm rest}\) 是未结算部分，只有真实接收需求超过同格上界及同半径的额外余量时才出现。没有证明它在所有实际接收上都很小。

**下一项。** 直接查 \(\Omega\) 的支撑。区分两次访问时刻与中间时段，逐时比较实际投影接收密度的平方、同格正余额和其余向内功能抵消的反向功。检验是否可把缺额压到原剩余系数以内，同时保留核常数和 \(e^\Lambda\) 的损失。

## 4. 证据状态

AI 探索性解析候选，连续论证与上游依赖待独立复核。未作首创判断。Python 3.11、SymPy 1.14.0 执行 `python check.py`，复算四次方方程、时变权、径向配方、无漂移标量热方程剖面、300 组运行上界、900 组带重启的时间记录、两个边界例、预算系数及 25,686 组同半径标量分账。另重跑上游十七份脚本通过。有限检查均为事后复算，标量剖面不代表完整 NS 解。当前会话无法刷新 BRK 服务端 get_research_state、contract、frontier。没有新增 Lean 或 M5 验收。
