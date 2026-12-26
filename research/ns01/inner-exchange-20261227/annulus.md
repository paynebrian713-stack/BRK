# 直接排查柱内压力，允许入口四次量相对尺度增长

2026-12-27 · NS-01 · [判断](README.md) · [分量能量 (1)–(6)](exchange.md)

本页用上轮时窗和压力界。后面另给在 \(\lambda d\) 有界时的整体排除，后者不依赖本页。

## 1. 范围，特别是小于内圈的压力来源

取[上轮 (7)–(9)](../axial-flux-20261226/selection.md) 的主条件，另有
\[
        \beta\le L_1,\qquad \lambda d\le L_1\eta^{-a_1},
                      \qquad 0\le a_1<1/4 .
\]
原族合计权重至少 \(\delta X\)，按上轮保留至少 \(\delta X/2\)。记 \(I=[s,u]\)，\(\ell\asymp d^2\)，
\[
 \mathfrak D=\lambda\ell\eta^{-4},\quad E(S)=\int_S Ydt,\quad
 A(S)=\int_S A_zdt,\quad P(S)=\int_S Vdt,\qquad b_*=\eta\sqrt\beta\asymp\eta.
\]
\(\alpha=E(I)/\mathfrak D\le L\)，\(P(I)\le Q_0\lambda\ell\)。全段合格分量的 \(W_0\) 满足短时控制，即存在固定 \(c_0>0\)，时间集长度不超过 \(c_0\ell\) 时其绝对功不超过 \(\gamma\lambda/8\)。

取上轮合格外环层 \(R<r<2R,\ R\asymp\sigma\)。令 \(S\) 为通过窗，\(\Delta=|S|=K R^2,\ d_S=\lambda\Delta\eta^{-4}\)，
\(g_R=b_*^3d_S/R=O(\eta^{-a_1})\)。通过窗满足
\(E(S)\asymp d_S,\ A(S)\le C b_*^2 d_S,\ P(S)\le C\eta^4d_S\)。
由[上轮压力全源求和 (14)](../axial-flux-20261226/scales.md) 及[储量上界 (18)](../axial-flux-20261226/bootstrap.md)，对 \(0<\xi_0\le1/2\)，
\[
 \frac1{d_S}\int_S\int_{\xi_0 R<r<2R}|h_z{\cal T}p|\,d\mu dt
 \le C\xi_0^{-1/2} b_*^{1/4}\sqrt{g_R(1+g_R)}+C b_*\eta^2 .           \tag{7}
\]
具体地，取目标尺度 \(l=2^{-j}R\)，源尺度为 \(q\)。上轮二倍求和中的
\(\max(\sqrt{q/R},\sqrt{R/q})\le\sqrt{R/l}\,2^{|\log_2(q/l)|/2}\)，
故对 \(l\le R\) 可把 (14) 的 \(\sqrt{l/R}\) 改为 \(\sqrt{R/l}\)。乘 \(\|h_z\|_{2,S}=\sqrt{A(S)}\) 后求几何和，得到第一项。全空间直接旋流压力给第二项。不同于穿柱功，乘子在这里是 \(h_z\)。所有源半径仍计入 \(p\)。

对固定 \(\xi_0\)，(7) 是 \(o(1)\)。甚至可取 \(\xi_0=\eta^\nu,\ 0<\nu<1/2-2a_1\)。若单靠 \(Q(2R)\) 需给出固定份额，超出此估计的转移必须发生在更内侧。此时不能直接删掉 \(Q(\xi_0R)\)。

## 2. 双柱面检验，径向三次项没有直接进入

取另一环层 \(r_0<r<2r_0,\ 2r_0<\sigma/2,\ r_0\asymp\sigma\)。由 (1)
\[
 \int_I\!\int \frac{|h h_r|}{r}d\mu dt\le C L\mathfrak D .
\]
故在外侧和内侧各可选一个环层，使各自的黏性绝对误差不超过 \(\epsilon\mathfrak D\)。在内侧从 \(\sigma/8\) 开始向下试固定个数的二倍层即可。外侧同时要求通过[上轮选窗](../axial-flux-20261226/selection.md) 的黏性检验，只需将两种绝对量一起筛选。比例常数允许依赖固定 \(\epsilon\)。具体次序是先定误差容限与网格常数，再对每个充分晚的分量选这两层，最后按上轮 (9) 在选好的外层平移网格并筛窗。第 1 节的界对这样选出的窗仍成立。

记时刻 \(t\) 的向内速度差输入为
\[
 F_l(t)=-\frac1{\log 2}\int_{l<r<2l}(v/r)L_h\,d\mu,\qquad
 F_{\rm band}=F_R-F_{r_0}.
\]
环层之间的储量、耗散分别记为 \(K_{\rm band},D_{\rm band}\)，是 (3) 第二行在外柱与内柱上相减后，按各自 \(dr/(r\log 2)\) 平均的量。均非负。对每个通过窗的任意前段 \(S_y=[s_i,y]\)，由 (3)–(4)、(7) 得
\[
 D_{\rm band}(S_y)
    \le K_{2R}^W(s_i)+\int_{S_y}F_{\rm band}dt+e_i,\qquad
 \sum_i e_i\le C\epsilon\mathfrak D+o(\mathfrak D).                 \tag{8}
\]
\(K_{2R}^W\) 为 \(v,h\) 平方和的一半在柱内的积分。这里用 \(\xi_0=r_0/R\)，按窗取绝对误差。两壁之间包含 \([\sigma/2,\sigma]\)，因此 (6) 中的主耗散在 \(D_{\rm band}\) 内。小柱里即使有很大的交换，进入这个环带的作用也要通过内壁项或式 (7) 中保留的真实压力。

对通过窗上任意一批前段的并 \(J_0\)，由 (6) 及 \(P(I)\) 界
\[
 \frac{\int_{J_0}|W_0|dt}{\lambda}
   \le C\left[\sqrt{D_{\rm band}(J_0)/\mathfrak D}
                +\eta^3\sqrt{A(I)/(\lambda\ell)}+\eta^2\right]
   \le C\sqrt{D_{\rm band}(J_0)/\mathfrak D}+O(\eta^2).              \tag{9}
\]
这里 \(A(I)/(\lambda\ell)=\beta/\eta^2\)。

## 3. 达到门槛后的真实时间间隔

沿用上轮网格平移法，可令 \(\sum_i K_{2R}^W(s_i)\le C_L\mathfrak D/K\)。先取 \(\epsilon\) 小，再固定 \(K\) 大。上轮通过窗的有符号总功至少为 \(\gamma\lambda/2\)，总长至多 \(Q_0\ell\)。在每窗令 \(t_i\) 为 \(\int_{s_i}^{t_i}F_{\rm band}\) 首次达到 \(c_2d_S\) 的时刻。未达到的把整个窗作前段，累计量仍至多为门槛。于是 (8) 给前段总耗散至多
\((C_L/K+C\epsilon+Q_0c_2+o(1))\mathfrak D\)。
依 (9) 可令前段的绝对功不超过 \(\gamma\lambda/16\)。取常数时 (9) 不依赖两壁间隔，(7) 中随间隔增大的常数只乘晚期小量。

在每个达到的时刻后再去掉至多 \(c_3\Delta\)，取 \(Q_0c_3<c_0\)。这些间隔再失至多 \(\gamma\lambda/8\)。剩余后段至少有 \(\gamma\lambda/4\) 的有符号功，去掉合计贡献不超过 \(\gamma\lambda/16\) 的低功窗，按短时控制得到至少 \(c\ell/\Delta\) 个内部不交窗满足
\[
 \boxed{\qquad
 \int_{s_i}^{t_i}(F_R-F_{r_0})dt\ge c_2d_S,\qquad
 \int_{t_i+c_3\Delta}^{u_i}W_0dt\ge c_4\lambda\Delta/\ell .
 \qquad}                                                         \tag{10}
\]
这次首达量只用轴向速度差的对流。可以从外向内，也可以由更内侧向外，不能断言是外壁独供。

## 4. 短暂的径向峰值够不够

对 \(l=r_0,R\)，任意可测 \(J_1\subset S\)，有
\[
 \int_{J_1}|F_l|dt
 \le C l^{-1} U^{3/4} A(S)^{3/4}|J_1|^{1/4},\quad
 U=\sup_{t\in S,\,q\ge R}(R/q)^2K_q^W(t).                           \tag{11}
\]
由不可压，\(\sup_r\|v(r,\cdot)\|_{2,z}\le C\sqrt{A_z}\)。逐半径用一维平方积分和基本定理
\(\|h\|_{4,z}^2\le C\|h\|_{2,z}^{3/2}\|h_z\|_{2,z}^{1/2}\)。
于是 \(\int_{r<2l}\|h^2(r,\cdot)\|_{2,z}rdr\le C U^{3/4} A_z^{1/4}\)。对 \({\cal M}h^2\) 在 \([l,2l]\) 积同一范数也受此界控制，由交换次序即可。乘 \(C\sqrt{A_z}/l\) 并积时得到 (11)。代入上轮 (18) 得
\[
 \frac{\int_{J_1}|F_l|dt}{d_S}
       \le C\sqrt{g_R}(1+g_R)^{3/4}(|J_1|/\Delta)^{1/4}.             \tag{12}
\]
常数允许依固定的 \(K,R/r_0\)。

取[上轮径向高能时刻](../axial-flux-20261226/order.md)，即窗内 \(R/2<r<4R\) 上 \(v^2\) 积分大于固定小常数乘 \(R b_*^{-3}\) 的时刻。其时长比例至多 \(C b_*^2 g_R\)。由 (12)，即使把这些时刻的两壁输入都按绝对值计算，除以 \(d_S\) 也至多
\(C b_*^{1/2}g_R^{3/4}(1+g_R)^{3/4}=O(\eta^{1/2-3a_1/2})=o(1)\)。
因此 (10) 的前段必须在这批峰值时间之外留下固定份额。

若在所测整个圆盘内始终 \(m(r,z,t)=P_0(r,t)g_0(z,t)\)，则两壁 \(L_h\) 均是径向系数乘 \(g_0^2\)，与 \(v/r\) 的轴积分为零。故这样的可分形状无法通过 (10)，即使允许上轮的强径向峰值。这个结论没有排除不可分形状，也没有证明来源必须更换。
