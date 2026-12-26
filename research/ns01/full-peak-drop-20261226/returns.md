# 所有活跃环共用一份随时间变化的上界

接[回落估计 (6)](proof.md)。本节不对路径计次。先在同一父解上得到全前缀控制，最后再把可忽略的时间集合接到原有符号功。结论对[上稿主文 §1](../inward-shell-flux-20261226/proof.md) 的整个受测分支成立，包括任意快涨、回落和任意远处来路。超出受测分支的涡量路径未被估计。

## 1. 固定条件和共同时间划分

沿用[上稿主文](../inward-shell-flux-20261226/proof.md) 的同一解、固定外带和近场移除损失、好配对及极小接收档，原接收选择不变。令
\[
 \begin{gathered}
 0<a<T<T_*,\quad S=\log\frac{T_*-a}{T_*-T},\quad
 \tfrac14\log\frac{V(T)}{V(a)}\ge(1/8-o(1))S,\qquad
 B=S+\mathcal G([a,T]),\\
 Z=1+\int_a^T\max(\|u\|_\infty^2,(T_*-t)^{-1})dt,\quad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad\mathcal L=1+L,\\
 H_0=1+\log\mathcal L+\epsilon_TL+\ell_T=o(L),\quad
 \Lambda=(3\epsilon_TL+\ell_T)/4,\qquad
 \xi=\kappa e^{64H_0},\quad\zeta=\kappa e^{48H_0}.
 \end{gathered}
\]
[上游固定出生检验](../signed-reuse-20261225/proof.md) 给出涡量出生 \(v,r'\) 到接收 \(t,R\) 的限制
\[
 |\log(V(v)/V(t))|\le\epsilon_TL,\qquad
 \kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T},\qquad
             0\le t-v\le3\mathcal L^3R^2 .                       \tag{1}
\]
\(\epsilon_T,\omega_T\ge0\) 趋零，\(0\le\ell_T=o(L)\)。\(R\) 二进，每个 \(r'\) 的候选 \(R\) 至多 \(C\mathcal L\) 个。原功中两端的越限、核和选择见[预算稿](budget.md)。

记 \(\mathcal J_R\) 为该档所有原保留接收的时间集合。由[快接收 (S1)](../receiver-turnover-20261226/space.md) 与[上稿格数估计](../inward-shell-flux-20261226/arrival.md)，
\[
 F_{R,t}=\{R\le r<2R,\ -\kappa R u^r(t,X)\ge b_0\},\quad b_0>0,\qquad
           \sum_R|\mathcal J_R|/R^2\le C\kappa B .
\]
全部实际接收支撑在 \(F_{R,t}\) 内。按上稿在长至多 \(e^{-32H_0}R^2\) 的格中，从左起取长 \(\xi R^2\) 的细格 \(I\)，末格可截短。留下 \(\mathcal E=\{(R,I): |I\cap\mathcal J_R|\ge\zeta R^2\}\)。由上式
\[
             N_E=\#\mathcal E\le C e^{-48H_0}B .                  \tag{2}
\]
其余细格的全部原功绝对误差至多 \(C\delta e^\Lambda(\mathcal L^4\zeta/\xi)^{1/2}B=o(B)\)，证明见[上稿 §1](../inward-shell-flux-20261226/arrival.md)。此处和下面都不改变原时间格权。

将所有留下细格的左右端点连同 \(a,T\) 一次性排序去重，得到至多 \(2N_E+1\) 个分段 \(J=[l,b_J]\)。分段内部不会更换活跃细格，边界可按半开处理。记
\[
 A(t)=\sum_{(R,I)\in\mathcal E}\mathbf1_{I\cap\mathcal J_R}(t)
                   \int_{F_{R,t}} U_-\Pi_t\,d\mu,\qquad
             d(t)=d\mathcal D/dt .
\]
这里 \(A\) 是同一时刻的真实向内功密度。不同 \(R\) 对应的半开环不交。即使很多出生读取同一接收点，此处也只计一次。\(d\) 只在本稿表示费用率。

## 2. 使每个起点的估计同时有效

对同一 \(J\) 中任意 \(l\le p\le q\le b_J\)，在 \(p\le t\le q\) 的活跃环上 \(r\ge R\)，且 \(t-p\le |J|\le\xi R^2\)。因此[回落稿的径向权](proof.md) 满足
\[
 s\ge1/(1+16\xi)\ge1/2,\qquad
 \chi-4=4(1-s)(3s^2+s-1)\ge0
\]
对充分晚的报告成立。无活跃环时 \(A=0\) 也成立。由该稿 (6) 及环的不交性，
\[
             V(p)+\int_p^q V(t)(4A(t)-d(t))dt\le\tfrac43 V(q).
                                                                    \tag{3}
\]
所有起点都能用同一个 \(A(t)\)。起点一变，测试权就改变，但右边 \(4V(q)/3\) 及左边积分中的 \(A,d\) 不变。这是把逐段估计接上的关键。

在 \(J\) 上定义
\[
 Y(t)=\int_l^t V(w)(4A(w)-d(w))dw,\qquad
 H(t)=Y(t)+\max_{l\le p\le t}\{V(p)-Y(p)\}.
\]
本节的 \(H\) 是时间函数，与[回落稿 §3](proof.md) 的径向配方函数分开。绝对连续函数的运行最大值绝对连续且非降。取 \(p=t\) 及对所有 \(p\) 用 (3) 得
\[
      H(l)=V(l),\qquad V\le H\le\tfrac43V,\qquad
                       H'\ge V(4A-d).
\]
置 \(h(t)=\log(H(t)/V(a))\)，则
\[
                      h'\ge 3A-d\quad\text{几乎处处}.             \tag{4}
\]
这里对正向项用 \(V/H\ge3/4\)，对负项用 \(V/H\le1\)，不对符号未知的差直接乘同一个下界。每个内部分段点用新段右连续的起值，\(T\) 用末段的末值。因 \(V\) 连续，\(h\) 只有向下的跳跃，每次大小至多 \(\log(4/3)\)。

## 3. 只删除以后没有回落的部分读数

直接积分 (4) 会带入 \(\log(V(T)/V(a))\)。为避免把这个待估增长算进可用费用，令
\[
                m(t)=\min_{t\le w\le T}h(w).
\]
这是事后使用的未来最小值。\(h\) 有限分段且只向下跳，最小值可取到。\(m\) 连续非降，在每段上绝对连续。具体地，从右向左在各段取该段内的运行最小值与右侧已知的最小值两者之小。段末左极限不低于跳后值，故 \(m\) 没有边界跳跃。在段内
\[
 m'=0\text{ 于 }\{h>m\},\qquad h'=m'\ge0\text{ 于 }\{h=m\}
                      \quad\text{几乎处处}.                      \tag{5}
\]
前者用严格分离处的局部常值性，后者用绝对连续函数之差在零集上导数几乎处处为零。

按半开单位区间 \([k,k+1)\)，\(k\in\mathbb Z\)，分组 \(m\) 的值。若该组包含任一内部分段点处的 \(m\) 值，称这组保留。保留组至多 \(2N_E\) 个。其余每组的时间原像限于一个共同分段，因为 \(m\) 连续非降。定义
\[
 \mathcal X=\{t:h(t)=m(t),\ \lfloor m(t)\rfloor
                   \text{ 所在组未保留}\},\qquad
                  K=[a,T]\setminus\mathcal X .
\]
取 \(K\) 时仍保留所有 \(h>m\) 的时刻。由 (5)，
\[
 \begin{split}
  \int_K h'(t)dt
  &=\int_a^T(h'-m')dt+\int_Km'dt\\
  &\le -(h(a)-m(a))+\sum_{c}(h(c-)-h(c))+2N_E\\
  &\le 2(1+\log(4/3))N_E .
 \end{split}                                                      \tag{6}
\]
第一行用 \(\mathcal X\) 上两导数几乎处处相等。第二行用 \(h(T)=m(T)\)，内部分段点记为 \(c\)，以及每个保留组内 \(m\) 的增量至多一。故
\[
 \boxed{\quad \int_K A\,dt
 \le \tfrac{17}9\mathfrak R+9G_r+\tfrac43G_z
                       +\tfrac23(1+\log(4/3))N_E .\quad}          \tag{7}
\]
右侧三个原积分在 \([a,T]\) 上只出现一次。此式没有要求峰后回落需在某一细格内完成，也没有使用整条时间轴上 \(V\) 的总变差上界。

## 4. 被删时间的原功确实小

不能仅因 \(h=m\) 就删除该处的向内功。此步只证明限定涡量分支的有符号读数在 \(\mathcal X\) 上绝对误差小。固定出生 \(v,r'\)。若 \(t\in\mathcal X\) 有相关读取，由 (1) 和 \(V\le H\le4V/3\)，
\[
 \log(V(v)/V(a))-\epsilon_TL
 \le m(t)\le \log(V(v)/V(a))+\epsilon_TL+\log(4/3).
\]
所以只涉及至多 \(C(1+\epsilon_T L)\) 个未保留组。每组的时间原像在一个分段里。若该段有该档 \(R\) 的留下细格，则时长至多 \(\xi R^2\)。否则该档没有可读项。端点集合测度为零。因此在该固定出生上，把所有候选 \(R\) 相加，相关涡量端半径 \(R_i(t)\in(R/2,3R)\) 上的前向时钟长度至多
\[
 \sum_R\int_{\text{相关删时刻}}\frac{dt}{R_i(t)^2}
               \le C\mathcal L(1+\epsilon_T L)\xi .               \tag{8}
\]
这用到了同一出生的四次量比和确定半径档。删集本身不依赖出生或噪声。

按[原双向估计 (R4)–(R6)](../signed-reuse-20261225/reuse.md) 及[前向缩短的用法 (J1)](../receiver-turnover-20261226/returns.md)，前向时钟因子至多是 (8) 乘 \(Ce^\Lambda\)，逆向保留上界 \(Ce^\Lambda\)。原核平方输入总量至多 \(C\delta^2\kappa B\)。故
\[
 |P_{\mathcal X}|\le C\delta e^\Lambda
            \sqrt{\mathcal L(1+\epsilon_T L)\xi}\ B=o(B).         \tag{9}
\]
因 \(\xi=e^{-L+64H_0}\) 且 \(H_0=o(L)\)，该收益覆盖 \(e^\Lambda\) 及多项式因子。这里的 \(P_{\mathcal X}\) 限于先前留下的细格，稀疏格误差已在 §1 单计。

(7) 与 (9) 的用途不同。(7) 比较真实接收区域的物理量，(9) 针对限定的有符号核读数。未证明 \(\int_{\mathcal X}A=o(B)\)。把 (7) 擅自扩大为全时间的 \(A\) 界会失去这一区别。[预算稿](budget.md) 只在原有符号功里合并这两步。
