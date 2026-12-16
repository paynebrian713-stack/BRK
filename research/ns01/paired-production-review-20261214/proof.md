# 配对涡量的两项生产与跨时间段必要条件

固定 [#413 所在主线](https://github.com/paynebrian713-stack/BRK/commit/2005fa60428a23298ba10462053850e559c7f6f4)。这是复盘时从配对能量重新推导的解析候选，附[路线判断和证据边界](README.md)。下文以延拓为检验目标。所有结论都针对一条解。符号 \(J,G\) 表示两个涡量分量，不代表两批出生时刻不同的源。

## 1. 对象与结论

取 [Shahmurov v1 §1–2](https://arxiv.org/html/2610.24142v1#S2) 的无外力全空间光滑轴对称强解，初值有限能量、无散度、属 \(H^m\)，\(m\ge3\)。取黏性一，固定正规截点 \(a>0\) 和有限候选首次奇异时刻 \(T_*>a\)。除标有环量假设的部分外，不要求环量全局有界。记
\[
 h=T_*-t,\quad S=\log((T_*-a)/h),\quad
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad F=f/r,\quad U=u^r/r,\quad M=\|f\|_\infty,
\]
\[
 J=\omega^r/r=-F_z,\quad G=\omega^\theta/r,\quad
 Y_i=\|i\|_{2,\mu}^2,\quad
 Z_i=\|\nabla i\|_{2,\mu}^2+\|i(0,\cdot)\|_{L^2(dz)}^2
 \quad(i=J,G).
\]
未标分量的 \(Y,Z\) 是两项之和。\(V_4=\int f^4d\mu\)，
\(H(S)=C_4\int_a^{t(S)}V_4^2dt\)。沿用原论文 (16) 的同一组正 GN、Hodge 常数和 \(C_4\)。

假设 \(T_*\) 是首次奇异时刻。本文得到三个可分别检验的必要条件。

1. **有符号生产的前缀最高值。** 若 \(0<\Gamma_*=\|ru^\theta_0\|_\infty<\infty\)，令
   \[
   W_i(t)=\max_{a\le q\le t}\left(Y_i(a)+2\int_a^q I_i(v)\,dv\right).
   \]
   其中 \(I_i\) 在 (1) 定义。则
   \[
   \boxed{\quad hW_J(t)\longrightarrow\infty,\qquad hW_G(t)\longrightarrow\infty.\quad} \tag{A}
   \]
   不要求 \(H(S)=O(S)\)。两次最大值可在不同时间取得。
2. **原平均阈值的纠正。** 不要求环量界。取 \(\kappa=(4/7)^{1/2}(3/7)^{3/8}\)。有
   \[
   \boxed{\quad H(S)\ge (192/\kappa^4)S-C.\quad} \tag{B}
   \]
   即使不优化分量权，取同权已给 \(H(S)\ge192S-C\)。常数只按原式 (16) 解读，不能看成物理奇异阈值。特别地，原 \(H(S)-3S/2=o(S)\) 不可能出现在该首次奇异分支。
3. **两项生产在同一批时间段内的必要总量。** 不要求环量界。沿任一 \(S\to\infty\) 且 \(H(S)=O(S)\) 的序列，对每个前缀的任意连续时间分段，段数 \(m(S)=o(S)\)，有
   \[
   \boxed{\quad \liminf\frac1S\sum_{k=1}^{m(S)}\sqrt{a_k b_k}\ \ge\ \frac34 .\quad} \tag{C}
   \]
   \(a_k,b_k\) 是 (12) 的两份正生产强度积分。若每段至多一项有正贡献，左边为零。结论容许段内错时、空间错位、极少数段承受绝大部分质量，也容许 \(H(S)/S\to\infty\) 时没有可用子列。

## 2. 同一解上的两个符号和一次耗散

在正规切片上，
\[
 \tfrac12 Y_i'+Z_i=I_i,\qquad
 I_J=\int f(J_z U_r-J_r U_z)\,d\mu,\qquad
 I_G=-2\int FJG\,d\mu . \tag{1}
\]
这里撇号对物理时间。用 \(D_b=\partial_t+b\cdot\nabla-\Delta_5\)，原方程是
\(D_b F=-2UF,\ D_bG=\partial_z(F^2)\)，\(\Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。
由 \(b^r=rU,\ b_z^z=-2U-rU_r\) 得
\(D_bJ=(f_r+f/r)U_z-f_z U_r\)。乘 \(J\) 分部积分时混合导数相消，得到 (1)。\(\Delta_5\) 相对物理拉普拉斯多出的 \(2r^{-1}\partial_r\) 给正轴端耗散。漂移在 \(d\mu\) 下无散度。正时刻正规前缀上可用空间截断和光滑逼近，轴上取正则迹。所用轴商来自一阶圆周模态，\(J,G\) 的物理 \(H^1\) 由速度 \(H^3\) 控制，参见 [#406 §3](../cross-record-xi/quartic-energy-memory-window-20261214/README.md)。

因此
\[
 W_i(t)=\max_{a\le q\le t}\left(Y_i(q)+2\int_a^q Z_i\,dv\right).
 \tag{2}
\]
它同时控制全前缀的 \(\sup Y_i\) 和 \(2\int_a^t Z_i\)。负生产已包含在每次取最大之前的真实积分中。两项各自的历史最大值相加不表示同一切片上的和。\(Z_i\) 是加权涡量耗散，不能在 Leray 动能预算中再领取一份。

以下仅用原方程、[配对能量与 Hodge 估计](https://arxiv.org/html/2610.24142v1#S2)、
[角速度分量的延拓理论](https://www.aimsciences.org/article/doi/10.3934/dcds.2017081) 和常规插值。具体输入为
\[
 \|U\|_\infty\le C_H(Y_G Z_G)^{1/4},\qquad
 \|\nabla U\|_2\le\|G\|_2,\qquad
 Y'+Z\le C_4 V_4^2Y,\qquad V_4'\le 4\|U\|_\infty V_4 .
 \tag{3}
\]
第一式可沿 [#382 §3 的物理核证明](../cross-record-xi/xi-joint-shear-and-quartic-origin-cut-20261209/README.md) 只用 \(G\)。用 (3) 得到 \(\int_a^{T_*} V_4^2dt<\infty\) 即可续解，也可直接引用原文定理 2.2。下文 \(C\) 可依固定数据和 \(a,T_*\)，与前缀终点、分段及所选权重无关。

## 3. 一个末段小量检验

设 \(t=t(S)\)，\(Y\) 在 \([a,t]\) 上的上确界和 \(\int_a^t Z\) 都不超过 \(B\)。对任意 \(a\le s<t\)，由 (3) 和 Hölder，
\[
 \int_s^t\|U\|_\infty\,dv\le C_H (t-s)^{3/4}\sqrt B .
 \tag{4}
\]

先说明在 \(h V_4(t)^2\) 或 \(hM(t)^2\) 有给定上界时，充分小的 \(h^{3/2}Y(t)\) 保证续解。从该时刻向未来考察 \([t,q]\)，先假定 \(\int_t^q\|U\|_\infty\le1\)。于是 \(V_4\le e^4 V_4(t)\)，\(M\le e M(t)\)。前一种情形用 (3)，后一种用原文 (11) 的 \(Y'+Z\le9M^2 Y\)。两者都给 \(\sup_{[t,q]} Y+\int_t^q Z\le C Y(t)\)，常数仅需相应的给定上界及固定不等式常数。再用 (4) 的区间版本可将漂移积分压到 \(1/2\)。由连续性延至 \(T_*\)，从而 \(V_4\) 在尾部有界，得到续解。

有环量界时取 \(s=t-h\)，限 \(S\ge\log 2\)。原文 (14) 给
\[
 M'\le\|U\|_\infty M-M^3/\Gamma_*^2 .
 \tag{5}
\]
它来自 \(|f|\) 正最大点的角向黏性，轴上 \(f=0\)，用上 Dini 导数或几乎处处最大点可得。若任一时刻 \(M=0\)，随后无旋流，直接续解。若 (4) 右边至多一，积分 \(M^{-2}\) 得 \(h M(t)^2\le e^2\Gamma_*^2/2\)。结合刚才的小量检验，首次奇异必须有
\[
 h^{3/2}B\ge c>0 . \tag{6}
\]
特别可取 \(B=W_J+W_G\)。

不要求环量界时，令 \(L=1+\log(1+H(S))\)。若 \(S\ge L\)，在对数区间 \([S-L,S-L+1]\) 可找 \(x\) 满足 \(h_x V_4(t(x))^2\le H(S)/C_4\)，其中 \(h_x=T_*-t(x)\)。若 \((h e^L)^{3/2} B\) 足够小，(4) 使该点至 \(t\) 的漂移积分至多一。因此
\[
 h V_4(t)^2\le e^8 e^{1-L}H(S)/C_4\le e^8/C_4 .
\]
又有 \(h^{3/2}Y(t)\) 小，矛盾。故首次奇异要求
\[
 (h e^L)^{3/2} B\ge c>0\quad(S\ge L). \tag{7}
\]
还有一版局部结论。若 \(S\ge1\) 且 \(H(S)-H(S-1)\le D\)，改取 \([S-1,S]\) 内一点，得到 \(h V_4(t)^2\le e^8D/C_4\) 或 (4) 已大。此时 (6) 成立，常数可依 \(D\)，仍不需环量界。

## 4. 两个有符号前缀都必须增长

本节要求有限环量。令 \(W_i=W_i(t)\)。由 (1) 的第一项和 (3)，
\[
 W_J\le Y_J(a)+ C \sqrt{W_J W_G}\left(\int_a^t M^2\,dv\right)^{1/2}.
\]
对任意固定的速度 \(m_0>0\)，积分 (5) 给出的 \(\log(1+M/m_0)\) 上界。由 \(M^3/(m_0+M)\ge (M^2-m_0^2)/2\)，
\[
 \int_a^t M^2\,dv\le C\left(1+\int_a^t\|U\|_\infty\,dv\right).
\]
最后一项为 \(O(\sqrt{W_G})\)，且当 \(W_G\to\infty\) 时为 \(o(\sqrt{W_G})\)。确实，固定 \(a<b<T_*\) 的前段积分有限，后段由仅含 \(G\) 的 (4) 估成 \(C(T_*-b)^{3/4}\sqrt{W_G}\)，最后令 \(b\uparrow T_*\)。吸收含 \(\sqrt{W_J}\) 的一项，得
\[
 W_J\le C(1+W_G^{3/2}),\qquad W_J=o(W_G^{3/2})\ \text{若 }W_G\to\infty . \tag{8}
\]

反向使用真实关系 \(J=-F_z\)。令 \(A_F(r)=\|F(r,\cdot)\|_{L_z^2}\)，类似定义 \(A_J,A_G\)。一维基本定理给 \(\|F(r,\cdot)\|_\infty^2\le2 A_F A_J\)。在 \(r\,dr\) 上用 Hölder 指数 \(4,4,2\)，再对二维径向函数 \(A_J\) 用 GN 不等式，
\[
 |I_G|\le C\int A_F^{1/2} A_J^{3/2} A_G r\,dr
 \le C\|F\|_2^{1/2}\|J\|_2^{1/2}\|J_r\|_2\|G\|_2 .
\]
具体地 \(|A_J'|\le\|J_r(r,\cdot)\|_{L^2_z}\) 几乎处处，
\(\|A_J\|_{L^6(rdr)}^{3/2}\le C\|A_J\|_{L^2(rdr)}^{1/2}\|A_J'\|_{L^2(rdr)}\)。
动能恒等式的角向部分给 \(\int_a^{T_*}\|F\|_2^2dt<\infty\)。在 \([b,t]\) 上积分得
\[
 \int_b^t |I_G|\,dv\le
 C W_G^{1/2} W_J^{3/4}\left(\int_b^{T_*}\|F\|_2\,dv\right)^{1/2}.
\]
将该式接到 \(W_G(b)\)，用 Young 吸收 \(W_G/2\)。先取 \(b=a\) 给全程上界，再固定 \(b\)、令 \(t\uparrow T_*\)，最后 \(b\uparrow T_*\)，得
\[
 W_G\le C(1+W_J^{3/2}),\qquad W_G=o(W_J^{3/2})\ \text{若 }W_J\to\infty . \tag{9}
\]
(6) 迫使至少一项无界，(8)–(9) 和单调性使两项都趋于无穷。若其中一项沿某列 \(O(h^{-1})\)，另一项沿该列即为 \(o(h^{-3/2})\)，两者之和违反 (6)。这证明 (A)。

**量词。** 对任何固定的更晚截点 \(b\)，旧前缀最高值有限。新高值必须在 \(b\) 之后取得。因此两个 \(I_i\) 各自都有任意晚的正积分区间，也各自可以抽出不交的正增量区间。这里无共同载体、同刻同号、排他轮换或物理动能不可和的推论。

### 4.1 真实高幅源在不交区间的正生产

再看 \(G\) 分量，下面第一步不需要环量界。必有
\[
 \limsup_{t\uparrow T_*} h^{3/2}W_G(t)>0 .
 \tag{G1}
\]
否则在每个晚对数单位段，以右端 \(t\) 的 \(W_G(t)\) 代入只含 \(G\) 的 (4)，物理段长为 \((e-1)h\)，故每段漂移积分为 \(o(1)\)。合计得 \(\int_a^t\|U\|_\infty=o(S)\)。于是 \(V_4(t)\le V_4(a)e^{o(S)}\)，由 \(dt=h\,dS\) 得 \(H(\infty)<\infty\)，违反首次奇异。此处仅得上极限。

在 \(W_G\) 首次达到某固定正水平后，每次取该水平的四倍，记相邻首次到达时刻为 \(s,q\)。两个端点都由 (2) 的当前值实现。于是
\[
 W=W_G(s),\quad W_G(q)=4W,\qquad
 2\int_s^q I_G=3W,\qquad \int_s^q Z_G\le 2W .
 \tag{G2}
\]
由 (G1) 可选无限多个这样的不交段使 \(h_q^{3/2}W\ge c>0\)。事实上对任一足够晚的高读数 \(t\)，最近一个已达四倍端点 \(q\le t\) 满足 \(W_G(q)>W_G(t)/4\) 且 \(h_q\ge h_t\)。固定端点不能覆盖无界水平。

在这些段上令 \(e_{s,q}=\int_s^q\|F\|_2^2dv\)。由 (G2) 它非零，且沿不交段可和。取 \(L=W/(8e_{s,q})\)。原 \(I_G=-\int F^2 G_z\,d\mu\)，且
\[
 \left|2\int_s^q\int\min(F^2,L)G_z\,d\mu\,dv\right|
 \le 2\sqrt{L e_{s,q}}\sqrt{2W}=W .
\]
因此
\[
 \boxed{\quad-\int_s^q\int (F^2-L)_+\,G_z\,d\mu\,dv\ge W,\qquad
             Lh_q^{3/2}\longrightarrow\infty .\quad} \tag{G3}
\]
Cauchy–Schwarz 还给 \(\int_s^q\int(F^2-L)_+^2d\mu\,dv\ge W/2\)。这已保留同一解的 \(G_z\)，包括所有继承史，无须把真实解在 \(s\) 重新启动。

同段还可检验新生成的场本身。对 \(D_b g=\partial_z Q,\ g(s)=0\)，取真实 \(b\)，令
\(\|g\|_{\mathcal X}^2=\|g(q)\|_2^2+2\int_s^q Z(g)\)，其中 \(Z(g)\) 用与 \(G\) 相同的梯度和轴端。能量配对给 \(\|g\|_{\mathcal X}^2\le2\int_s^q\|Q\|_2^2\)。对 \(Q=F^2\) 的全生成场，补上原齐次继承场即为 \(G\)。继承场的 \(\mathcal X\) 范数为 \(\sqrt{Y_G(s)}\)，实际全场为 \(\sqrt{3W+Y_G(s)}\)，故全生成场的范数至少为 \(\sqrt W\)，用了 \(Y_G(s)\le W\)。低帽 \(Q=\min(F^2,L)\) 的生成范数至多为 \(\sqrt W/2\)，于是高帽 \((F^2-L)_+\) 真实生成场的 \(\mathcal X\) 范数至少为 \(\sqrt W/2\)。同一正规段上的线性场可由光滑源逼近和该能量界取得，见 [实际标签的能量证明](../cross-record-xi/xi-joint-shear-and-quartic-origin-cut-20261209/README.md)。此范数包含段内耗散，单独的终端范数没有这个下界。

有环量上界时，按 [#389](../cross-record-xi/quartic-high-amplitude-birth-20261209/README.md) 固定 \(L_0=\sqrt{T_*-a}\)，\(K_n=\Gamma_*L_0^{-2}2^{3n/2}c_n^{-2}\)，\(c_n\ge1\)，\(n(q)=\lfloor S(q)/\log4\rfloor\)。则 \(K_{n(q)}^2\le\Gamma_*^2 L_0^{-1}h_q^{-3/2}\)。故 (G3) 的非零出生通过该幅度门，且 \(r<\sqrt{\Gamma_*}L^{-1/4}=o(h_q^{3/8})\)。把 \(L\) 降为 \(K_{n(q)}^2\) 仍得 (G3) 的正下界，因为低帽绝对估计仍成立。这里没有依赖“多保留源必使符号更好”。

还可直接对 \(F^2\) 取随出生 \(v\in[s,q]\) 变化的帽
\(K_{n(q)}^2+\Lambda_{n(v)}h_v^{-3/2}\)，其中 \(\Lambda_n\) 满足 [#405](../cross-record-xi/quartic-weighted-high-cap-20261214/README.md) 的 \(\sum_n\Lambda_n e_n<\infty\)。低帽的时空平方积分至多为
\[
 h_q^{-3/2}\left(\Gamma_*^2 L_0^{-1} e_{s,q}
             +\sum_{n\ge n(s)}\Lambda_n e_n\right)=o(W).
\]
故这一版高帽的二倍带符号生产至少为 \((3-o(1))W\)。只迁移了数值幅度阈值，并未把 #405 的其他选择条件换成新定义。

**这里的限制很关键。** (G3) 的接收是同一时刻的 \(-G_z\)。#413 读的是旋流四次概率在真实漂移下对应的伴随导数，接收时刻还可晚于出生。过了幅度门不能保证通过其传播、区域和净功条件。另由 \(F^2>L\) 在段内非空可得 \(W/\sup_{[s,q]}\|F\|_\infty^2\le 8e_{s,q}\)。这个物理价格可和，(G2) 的几何增长尚未造成动能矛盾。

## 5. 可切换的配对能量

设 \(C_{\rm GN},C_{H,4}>0\) 取原文 (16) 的常数，
\(K_0=C_{\rm GN}(C_{H,4}+4)\)，\(C_4=7^7 K_0^8/4^8\)。
分开保留原文 (16)–(17) 所用各范数，
\[
 |I_J|\le C_{\rm GN} C_{H,4} V_4^{1/4} Z_J^{1/2}Y_G^{1/8}Z_G^{3/8},\quad
 |I_G|\le 8C_{\rm GN} V_4^{1/4}(Y_JY_G)^{1/16}(Z_J Z_G)^{7/16}. \tag{10}
\]
第二项系数 \(8\) 来自 \(2\) 乘两次原文 (17) 的 \(2\)，这里还没有把两个分量合并。定义
\[
 \alpha=\frac{\kappa (I_J)_+}{K_0 V_4^{1/4} Z_J^{1/2}Y_G^{1/8} Z_G^{3/8}},
 \qquad
 \beta=\frac{(I_G)_+}{2K_0 V_4^{1/4}(Y_JY_G)^{1/16}(Z_JZ_G)^{7/16}} .
 \tag{11}
\]
分母为零按 (10) 取零。于是
\(\alpha\le\alpha_*=\kappa C_{H,4}/(C_{H,4}+4),\ \beta\le\beta_*=4/(C_{H,4}+4)\)。
对对数时钟上的连续区间分割 \(\{B_k\}_{k=1}^m\) 定义
\[
 a_k=\int_{B_k}\alpha^8\,dH,\qquad b_k=\int_{B_k}\beta^8\,dH.
 \tag{12}
\]
它们读的是各分量真实正生产的归一化强度。正部在这里只用于上界，不能作为有符号净功的等价替换。

在各段内给定任意实常数 \(\lambda=\lambda_k\)，写
\[
 Y_\lambda=e^\lambda Y_J+e^{-\lambda}Y_G,\quad
 Z_\lambda=e^\lambda Z_J+e^{-\lambda}Z_G,\quad
 I_\lambda=e^\lambda I_J+e^{-\lambda}I_G .
\]
由 \(\max_{0\le x\le1} x^{1/2}(1-x)^{3/8}=\kappa\) 和两次乘积均值不等式，
\[
 (I_\lambda)_+\le K_0 V_4^{1/4}Y_\lambda^{1/8}Z_\lambda^{7/8}
          (e^\lambda\alpha+e^{-\lambda}\beta).
 \tag{13}
\]
事实上 \(Z_J^{1/2}Y_G^{1/8}Z_G^{3/8}\) 在给两分量加互逆权时权重完全抵消，至多为 \(\kappa Y_\lambda^{1/8}Z_\lambda^{7/8}\)。另一乘积至多为 \(Y_\lambda^{1/8}Z_\lambda^{7/8}/2\)。令 \(\xi_\lambda\) 为 (13) 左边除以 \(K_0 V_4^{1/4}Y_\lambda^{1/8}Z_\lambda^{7/8}\) 的实际比值，零分母仍置零。保留段内的原符号相消可用 \(\xi_\lambda\) 本身。

以物理时间定义 \(g_\lambda=\xi_\lambda^8 C_4 V_4^2/128\)。每一段内有
\[
 Y_\lambda'\le g_\lambda Y_\lambda,\qquad
 Y_\lambda'+ Z_\lambda\le128 g_\lambda Y_\lambda .
 \tag{14}
\]
第一式由在 \(z\ge0\) 上最大化 \(2Bz^{7/8}-2z\) 得到，最大值 \(2(7/8)^7 B^8/8\)，这里 \(B=K_0 V_4^{1/4}Y_\lambda^{1/8}\xi_\lambda\)。同一最大化将 \(-2z\) 改成 \(-z\) 就多出 \(2^7\)。两式读取同一 (1)，下一步只用第一式控制增长、再把增长上界放入第二式。不能相加后宣称多出一份耗散。

令
\[
 R(S)=\frac1{128}\int_0^S \xi_{\lambda(x)}^8\,dH(x),\qquad
 D_\lambda=|\lambda_1|+\max_k|\lambda_k|+\sum_{k=2}^m|\lambda_k-\lambda_{k-1}|.
\]
对固定一份分割和权值，\(R\) 是 \(\int g_\lambda\,dt\)。记 \(L(t)\) 为到 \(t\) 为止的该积分加已发生的跳跃绝对量之和。每次切换 \(Y_{\rm new}\le e^{|\Delta\lambda|}Y_{\rm old}\)。故 \(Y_{\lambda(t)}(t)\le Y_{\lambda_1}(a)e^{L(t)}\)。在各常值段上把此界代入 (14) 第二式，右边的积分至多为 \(128Y_{\lambda_1}(a)\) 乘 \(e^L\) 的对应增量。每个跳点，\(Y_{\rm new}-Y_{\rm old}\) 至多为 \(Y_{\lambda_1}(a)\) 乘 \(e^L\) 的跳量。相加并换回无权范数，在前缀所有时刻 \(a\le u\le t(S)\) 得
\[
 Y(u)+\int_a^u Z\,dv\le128 Y(a)\exp(R(S)+D_\lambda).
 \tag{15}
\]
若 \(Y(a)=0\) 则 (3) 使其恒零并可续解。以下 \(Y(a)>0\)。由 (6)–(7) 得
\[
 \boxed{\quad R(S)+D_\lambda\ge \tfrac32 S-C-
 \begin{cases}
 0 & 0<\Gamma_*<\infty,\\
 \tfrac32\log(1+H(S)) & \text{不假设环量界}.
 \end{cases}\quad} \tag{16}
\]
小 \(S\) 或 (7) 的 \(S<L\) 由增大 \(C\) 覆盖。若 \(H(S)-H(S-1)\le D\)，也可只用常数 \(C(D)\)。该不等式对每个固定前缀、每个有限分割和所有权值都成立。选权可读取整个前缀，不要求先验在线决策。\(D_\lambda\) 是变更范数的上界，正负切换均按绝对值估计。它不下界实际耗散。

## 6. 原常数的含义与同段条件

取 \(\lambda=0\)，有 \(\xi_0\le\alpha_*+\beta_*\le1\)。再取固定的
\(\lambda_*=\tfrac12\log(\beta_*/\alpha_*)\)，有
\[
 \xi_{\lambda_*}\le 2\sqrt{\alpha_*\beta_*}\le\sqrt\kappa,
 \qquad R(S)\le c H(S),\qquad c=\kappa^4/128 .
\]
最后一个不等式用 \(16 C_{H,4}\le (C_{H,4}+4)^2\)。若有环量界，(16) 已给 (B)。一般情形，在任意 \([0,S]\) 上取 \(cH(x)-3x/2\) 的最小点 \(s\)。若 \(s\ge1\)，必有
\(H(s)-H(s-1)\le3/(2c)\)，故 (16) 的局部版本给 \(cH(s)-3s/2\ge-C\)。若 \(s<1\)，直接下界为 \(-3/2\)。于是 (B) 对每个前缀成立。同权照此取 \(c=1/128\) 即给较松版本。

对 (C)，先取 \(a_k,b_k>0\)。由 (13) 与 \(L^8(dH)\) 三角不等式，
\[
 R(S)\le\frac1{128}\sum_k
       (e^{\lambda_k}a_k^{1/8}+e^{-\lambda_k}b_k^{1/8})^8 .
\]
若取 \(\lambda_k=\tfrac1{16}\log(b_k/a_k)\)，每段右边为 \(2\sqrt{a_k b_k}\)。不能直接略去 (16) 的跳量。统一处理零量和大比值时，令 \(H_k=\int_{B_k}dH\)，把两个段量分别增为 \(a_k+\epsilon H_k,b_k+\epsilon H_k\)，\(0<\epsilon\le1\)，用增大后的值选权。\(H_k=0\) 时取零权。则
\[
 |\lambda_k|\le L_\epsilon=\tfrac1{16}\log((1+\epsilon)/\epsilon),
 \qquad D_\lambda\le2m L_\epsilon ,
\]
\[
 R(S)\le 2\sum_k\sqrt{a_k b_k}+2\sqrt{3\epsilon}\,H(S).
 \tag{17}
\]
这是因为 \(a_k,b_k\le H_k\)，两项相乘后的增量至多 \(3\epsilon H_k^2\)。合并 (16)–(17)，先固定 \(\epsilon\) 沿题定序列取极限下确界，再令 \(\epsilon\downarrow0\)，得到 (C)。无需在无限时间上一开始就选定一个权重序列，也不累加不同报告的费用。

若 \(H(S)\le C_0 S\)，Cauchy–Schwarz 还给
\[
 \left(\sum_k\sqrt{a_k b_k}\right)^2
 \le \left(\sum_k\min(a_k,b_k)\right) H(S),
\]
因为 \(\max(a_k,b_k)\le H_k\)。故较弱一侧按段合计至少为 \((9/(16 C_0)-o(1))S\)。固定一个充分小的 \(\epsilon\) 后，(16)–(17) 还表明，若每段只有一项可能为正，必要段数至少与 \(S\) 同阶。它没有证明真实动力学存在这样的排他分段。若两项始终同时生效，一直用同一权值也可能符合这些不等式。

### 不切换的标量检验

取 \(V_4=v h^{-1/2}\)，并对两个分量都置
\[
 Y_i=h^{-3/2},\qquad Z_i=\tfrac{21}{4}h^{-5/2},\qquad I_i=6h^{-5/2}.
\]
则 (1) 的两条标量能量等式成立，\(W_i=8h^{-3/2}-7h_a^{-3/2}\)。当固定 \(v\) 充分大时 (10) 和 (B) 成立。由于两组时程完全一致，(13) 中实际比值 \(\xi_\lambda\) 不随权值变化。直接计算
\[
 h g_\lambda=\frac{2\cdot7^7}{8^8}\frac{6^8}{(21/4)^7}=\frac32 .
\]
所以对任意分段恒有 \(R(S)=3S/2\)，取恒零权就无切换费。两份 (12) 分别为 \(192\kappa^8|B_k|\) 与 \(3|B_k|/4\)，(C) 的左边为 \(12\kappa^4>3/4\)。这给 (1) 的标量等式、(10) 及三个结论之间的相容性检验。没有构造 \(F,J,G,U\) 的空间实现，未验证真实 NS、原源门或其他全套动力学条件。因此仅凭这些估计，既不能要求发生一次排他的源切换，也不能排除两个作用同时持续。

### 校准与尚缺的动力学

- (B) 修正的是原论文 (16) 在本项目中的使用方式。原定理 2.2 作为充分判据保持有效。\(C_4\) 随所取 GN、Hodge 上界变化，\(192/\kappa^4\) 也只相对于这里的 \(H\) 有意义，未主张锐常数。取常数 \(A=\sqrt h\,V_4\) 足够大就能满足 (B) 的标量增长率，同时 \(\tfrac14\log(V_4/V_4(a))=S/8\)。这不是一条 NS 解。
- (A) 限制两个真实分量的有符号生产。(C) 限制按段分别取正部后的强度。有界平均子列上，任何 \(o(S)\) 段的分法都不能把两项几乎完全分离。它并不保证每段有两项，也没有锁定同一个出生标签或同一个物理圆柱。
- 即使 (A) 逼出无界的两个 \(W_i\)，(2) 中的 \(Z_i\) 含除轴半径后的涡量导数，和原四次耗散、Leray 耗散是不同量。(16) 中的变权损失也不是不可复用的物理消耗。要排除奇异，仍须从方程给出违反某项必要条件的上界。允许 \(H(S)/S\to\infty\) 的分支另需覆盖。
- [辅助检查](check.py)与[输出](check.json)只验证有限代数、尺度和分段例，未计算任何 NS 演化。整个解析链依赖所引强解理论及本文的连续推导，待外部独立复核，尚无本命题的 Lean 证书。
