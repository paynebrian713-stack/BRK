# 同一次回落的重复读取和净增长

2026-12-26 · NS-01 · [摘要](README.md) · [独立径向估计](envelope.md) · [原有符号路径与净增长](budget.md)

## 1. 沿用的报告和具体要量的东西

沿用[上次分账 (1)–(6)](../matched-paths-20261226/split.md) 的设定。三维全空间、黏性一、无外力的轴对称有旋流不可压 NS，光滑有限能量强解，初值无散且在 \(H^k,\ k\ge3\)。取 \(0<a<T<T_*\) 的正规前缀和非零旋流，写
\[
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad F=f^2,\quad U=u^r/r,\quad
 V(t)=\int F^2d\mu,\quad W=F/\sqrt V,\quad \Pi_t=W^2,
\]
\[
 n(t)=\log\frac{V(t)}{V(a)},\quad \mathcal N(t)=n(t)/4,\quad
 S=\log\frac{T_*-a}{T_*-T},\quad
 G_j=\int_a^T\|\partial_jW\|_{2,\mu}^2dt,\quad B=S+G_r+G_z ,
\]
\[
 Z=1+\int_a^T\max\{\|u(t)\|_\infty^2,(T_*-t)^{-1}\}\,dt,\quad
 \kappa=B/(B+Z),\quad L=\log(1/\kappa),\quad \mathcal L=1+L .
\]
在使用路径估计时，仍在假设有限首次奇异的报告列上，\(\mathcal N(T)\ge(1/8-o(1))S,\ \kappa\to0\)。保留原固定外带独立供给、移去固定比例近场高源标签造成指定损失的前件，见[匹配 (M1)–(M2)](../route-audit-20261226/match.md)。这些前件未从首次奇异推出。

原匹配下降 \(Y_{\rm lo}\) 是在同一解的同一接收位置，拿原先已扣除余项的低层份额与删标签使正输入减少的部分逐点匹配。用 \(y(t)\) 表示它的时间密度，\(A(t)=\int a_{\rm lo}(t,r)r\,dr\) 表示全部已选低层余额的时间密度。沿用原逐点权 \(w\)，原覆盖取小及区间分配均固定。按[逐点归属 (15)](../matched-paths-20261226/dense.md)，
\[
 0\le y(t)\le A(t)\le b_*(t),\qquad b_*(t)=\int B_*(t,r)r\,dr.
 \tag{1}
\]
这里 \(B_*\) 含各格中 \(H_j\) 的正输入、所有候选 \((\Delta_I)_+\) 和格端点绝对上界，尚未作最后几次删除。不要把 \(b_*\) 等同于原最终的高层加低层。对时间集合 \(D\) 简写 \(Y(D)=\int_D y\,dt\)，类似地写 \(\mathfrak D_{\rm lo}(D)=\int_D A\,dt\)。

## 2. 恢复逐时恒等式

从[四向比较 (3)、(6a)](../joint-quartic-reception-20261225/proof.md) 取原非负误差率 \(e_0=\mathcal E'\)，\(\int_a^T e_0=o(S)\)。记 \(g\) 为原带符号空间量，
\[
 L_*=\int(g\Pi_t/r^2-\tfrac14|\partial_zW|^2)\,dz,\quad
 S_*=B_*-L_*\ge0,\quad
 D_0(t)=\int S_*\,r\,dr+\tfrac38\|\nabla W\|_{2,\mu}^2
       +L_1(t)+\tfrac14\|\partial_rW\|_{2,\mu}^2 .
\]
\(L_1\) 为四向比较留下的非负平方及余项。\(S_*\) 的非负性用[同格差额 (L2)](../outer-return-rigidity-20261225/ledger.md) 与[格端上界 (1)](../full-peak-drop-20261226/overlap.md)。这里用整个差额，不能换成其中较小的 \(\sigma_*=\min(o,S_*)\) 还保留等号。按原格选择在整个报告上取这些量。若任何固定早段未设格，可在那一段令 \(y=A=0,\ b_*=(\mathcal N')_+,\ D_0=(\mathcal N')_-,\ e_0=0\)。

逐时有
\[
 \boxed{\qquad \mathcal N'=b_*-D_0+e_0=y+u_0-D_0,\qquad
                  u_0=b_*-y+e_0\ge0 .\qquad}                     \tag{2}
\]
确实，(6a) 中的 \(5/8\) 份总梯度，扣掉 \(L_*\) 已含的 \(1/4\) 份轴向梯度，留下 \(3/8\) 份总梯度和 \(1/4\) 份径向梯度。带符号格端项改为绝对上界的差已在 \(S_*\) 内。这里只重排逐时等式，没有对带 \(o(S)\) 的前缀不等式求导。\(u_0\) 还包括没有匹配的原收入与各类放宽，所以称它为其余收入时只指这份账。

## 3. 跨所有接收半径合并回落

写
\[
 m(t)=\max_{a\le p\le t}n(p),\qquad d(t)=m(t)-n(t),\qquad
 O_\tau=\{d>\tau\},\quad \tau\ge0 .
\]
原回看取 \(a\le v\le t\)，见[双向时钟 (9)](../matched-paths-20261226/test.md)。若还有固定早段的出生，亦可用 \(\max\{m(t),\sup_{0\le v\le a}\log(V(v)/V(a))\}\) 作纪录，零值略去。公式中由此引入的初始深度至多固定常数，须保留或在渐近式中计 \(O_a(1)\)。以下取 \(m(a)=0\)。

\(m\) 绝对连续，在 \(d>0\) 处局部恒定。每个 \(O_\tau\) 的连通分支 \(J\) 起点 \(l\) 满足 \(n(l)=m(l)-\tau\)。若回到界面完整结束，\(n\) 的增量为零，若止于 \(T\) 则增量非正。由 (2)，
\[
 \boxed{\quad\int_{O_\tau}(y+u_0)dt+\tfrac14(d(T)-\tau)_+
                       =\int_{O_\tau}D_0\,dt .\quad}             \tag{3}
\]
各分支即使可数无穷也可加，正规前缀上各项可积。若另要估计最深处，对每个 \(J\) 有
\[
 \int_J D_0\,dt\ \ge\
 \sup_{s\in\overline J}
 \left\{\int_l^s(y+u_0)dt+\tfrac14(d(s)-\tau)\right\}.            \tag{4}
\]
因此触及深度 \(D>\tau\) 的不同分支数至多 \(4\int_{O_\tau}D_0/(D-\tau)\)。不能把整个 \(J\) 上的收入再加到最大深度上，恢复阶段本来就可能使用这一深度。

**一段回落能被多少档读取。** 对固定 \(p<q\)，若同一段 \([p,q]\subset[v,t]\)，原回看宽度 \(t-v\le3\mathcal L^3 R^2\) 要求
\(R\ge R_{\min}=\sqrt{(q-p)/(3\mathcal L^3)}\)。若实际二进接收档上界为 \(R_{\max}\)，至多有
\[
 \max(0,1+\lfloor\log_2(R_{\max}/R_{\min})\rfloor)
\]
个不同档。仅这个必要条件不提供与 \(q-p\) 无关的常数，也不控制档内读取次数。(3) 覆盖全部物理接收量，使用的是接收时刻所属分支，不按出生、半径档、端点或对数水平的穿越次数重复收取费用。一个出生区间也可能跨越几个分支。

## 4. 只用一组真实四次量水平筛除密集接收

沿用[原接收量 (7)](../matched-paths-20261226/test.md) 的 \(b_R(t)\ge0\) 及
\[
 m_R(t)=\int_{\{|s-t|\le3\mathcal L^3R^2,\ |n(s)-n(t)|\le1\}}
            b_R(s)\,\frac{ds}{R^2},\qquad
 M_0=\sum_R\int_a^T b_R(t)\frac{dt}{R^2}\le C\kappa B .
\]
按[半径修订 §2](radius.md) 用重新合成后固定的逐点权计算一次。取 \(\Lambda=\log(\mathrm e+\mathcal L),\ \sigma=\kappa\Lambda\)，比旧稀疏门略严。把所有含有某个 \(m_R(t)>\sigma\) 的 \(n(t)\) 的半开整数单位区间并成 \(\mathcal I\)。设区间数为 \(N_I\)。每个入选区间及左右相邻区间合计的全档 \(b_R\,dt/R^2\) 质量超过 \(\sigma\)。求和时每份质量至多使用三次。于是
\[
 N_I\le3M_0/\sigma\le CB/\Lambda=o(B) .
 \tag{5}
\]
整组水平一并取走会包括一些稀疏接收。补集的每一档都稀疏。这里没有重置原传播权。

令
\[
 \mathcal B_\tau=O_\tau\cup\{t:n(t)\in\mathcal I\},\qquad
 \mathcal C_\tau=[a,T]\setminus\mathcal B_\tau .
\]
则有局部费用上界
\[
 \boxed{\quad Y(\mathcal B_\tau)\le \mathfrak D_{\rm lo}(\mathcal B_\tau)
 \le\int_{\mathcal B_\tau}D_0\,dt+N_I/4 .\quad}                  \tag{6}
\]
证明只需 \(\int_{\mathcal B_\tau}n'\le N_I\)。在 \(n\in\mathcal I\) 上的积分是函数 \(x\mapsto\int_0^x\mathbf1_{\mathcal I}\) 的端点差，至多 \(N_I\)。在每个 \(O_\tau\) 分支内只积 \(n\notin\mathcal I\) 的部分，得到互补指示函数的原函数的端点差，非正。链式法则在有限个边界水平上可用 \(n'=0\) 几乎处处处理。再用 (1)–(2)。特别地，各段费用只在并集上计一次。这里也可以保留更小的 \(\int_{\mathcal B_\tau}(D_0-u_0)\,dt+N_I/4\) 来界 \(Y\)，但它使用了含 \(y\) 的 \(u_0\)，不当成独立小量。

以上精确结果没有给出 \(\int D_0=o(B)\)。下一页给出[另一条只依赖较小同半径差额和两向梯度的上界](envelope.md)，最后在[原有符号估计](budget.md)中分别对照两者。
