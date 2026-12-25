# 高四次量的连续区间与进入内圈所需的向内运动

沿用[主稿](proof.md) 的 \(v_0,t,R,h,\Lambda,\sigma,\eta,\tau\)。以下每次固定接收时刻与半径档。所有路径都使用原解的速度场。把反向路径活到 \(v_0\) 时读到的真实环量按不交事件拆开，再除以接收半径 \(r\) 得到各份有符号旋流。到轴杀死的路径在输入处按零计。

## 1. 向访问时刻以前再查一段

以 \(P_s\) 为反向时间 \(s=t-w\) 的半径，位置记为 \(Y_s\)。由[上稿连续表示](../critical-swirl-transport-20261225/visits.md)
\[
 dY_s=(-b(t-s,Y_s)-2e_r/P_s)ds+\sqrt2\,dB_s,\quad
 dP_s=(-u^r(t-s,Y_s)-1/P_s)ds+\sqrt2\,d\beta_s .
\]
取确定的时钟及集合
\[
 C(w)=\int_{v_0}^w(a_h^{-2}+M(y)/a_h)dy,\qquad
 K=\{y\in[v_0,t]:V(y)\le\Lambda V(t)\},\qquad
 K^+=\{w:\exists y\in K,\ 0\le C(w)-C(y)\le1\}.
 \tag{4}
\]
集合限于 \([v_0,t]\)，均为闭集，且充分晚时 \(v_0\in K\)。令 \(F_G\) 为至少一次在 \(w\in K^+\) 满足 \(P_{t-w}\le a_h\) 的全部贡献。

**访问估计。** 有
\[
   |F_G|\le C_0/R,\qquad
   \frac1{V(t)}\int_{\rm ring}|F_G|^4d\mu
     \le C_\rho\Lambda D(h^2+h^3/\kappa)\le\kappa^{\eta-o(1)} .
 \tag{5}
\]
这里 \(C_0\) 为常数。点态界来自[上稿 §1](../critical-swirl-transport-20261225/visits.md) 的 \(\mathcal C(t,v_0)|\Gamma(v_0)|\le C_0(1+r)\)，接收半径有固定上界。

证明积分界。按时钟的整数分格，共至多 \(1+C_\rho D(h^{-2}+1/(\kappa h))\) 格。反向首次在 \(K^+\) 命中内侧时，若处于时钟格 \([i,i+1]\)，取 \(y_i\) 为时钟在 \([i-1,i+1]\) 内的最早 \(K\) 时刻，截在原时段内。若共用端点按固定次序指派。只要有命中该 \(y_i\) 就存在，且不晚于命中的物理时刻。继续反向走至 \(y_i\)，最多再走 \(2a_h^2\) 的时间，累计速度上界至多 \(2a_h\)。

记 \(T_i\) 为在该互斥事件上走至 \(y_i\) 读取输入的次概率算子。事件在读数前已判定。由 Markov 性，\(r F_G=\sum_i T_i\Gamma(y_i)\)，且正数据上 \(T_i\le\mathcal C(t,y_i)\)。命中后径向漂移的 \(-1/P_s\) 对向外运动不利，由一维布朗最大值估计，对 \(D_n=\{na_h\le r_0<(n+1)a_h\}\) 有
\[
       \sum_i T_i\mathbf1_{D_n}\le C_1e^{-c n^2}.
\]
确实 \(n>3\) 时布朗增量上确界至少需 \((n-3)a_h/\sqrt2\)。先对命中条件化，再按不交事件合计。用带质量的 Jensen 不等式和 \(\mathcal C\) 的物理一范数收缩，
\[
 \int\left|\sum_i T_i(\mathbf1_{D_n}\Gamma(y_i))\right|^4d\mu
    \le C_1e^{-3c n^2}(n+1)^4a_h^4\sum_i V(y_i).
\]
取四次根，按 \(n\) 求和，再在环上除以 \(r\ge R\)。代入格数和 \(V(y_i)\le\Lambda V(t)\)，得 (5)。所有停止、穷竭及有符号输入按上稿 §2–3 处理。这里无需把随机时刻的 \(V\) 当成确定输入。

结合[主稿 (3)](proof.md)，仅去掉 \(F_G\) 的四次配对误差至多 \(\kappa^{\eta/4-o(1)}B\)。例如取 \(\eta=1/2\)，在上稿相同的 \(1/8\) 误差幂次下，四次量倍数从 \(\kappa^{-1/2}\) 提高到 \(\kappa^{-3/2}\)，且包含访问前的检查。极限幂次二没有取到。

**若要求精确地只检查每次出生后的区间。** 对任意允许出生 \(v\)，从 \(v\) 开始检查同一条件得到的 \(K^+\) 恰为原集合与 \([v,t]\) 的交。因为 \(v\in K\)，若合格见证 \(y<v\)，用 \(v\) 替换即可。反向第一次合格命中的物理时刻记为 \(w_G\)。从 \(v\) 到 \(t\) 检查时，只需在命中事件上再加 \(w_G\ge v\)。这个判定在命中时已经完成，所以各次剔除的振幅 \(F_G(v;t)\) 共用点态包络
\[
  |F_G(v;t)|\le F^+(t,R)=r^{-1}\sum_i T_i|\Gamma(y_i)|,\qquad
  r F^+\le \mathcal C(t,v_0)|\Gamma(v_0)| .
\]
即使 \(y_i<v\)，也可在命中后继续读取到 \(y_i\)，因为 \(\Gamma(v)=\mathcal C(v,y_i)\Gamma(y_i)\)。第二个不等式用 \(|\Gamma(y_i)|\le\mathcal C(y_i,v_0)|\Gamma(v_0)|\) 及事件互斥。上述环带分解和 Jensen 估计对 \(F^+\) 原封适用。故逐出生区间的四次差也可由 \(\sum_{i=1}^4\binom4i |f|^{4-i}(F^+)^i/V(t)\) 统一控制，得到相同误差幂次。

[主稿 §3](proof.md) 的有符号配对采用整个 \([v_0,t]\) 的共同分类。若某路径在某次 \(v\) 以前进入过内侧，此后再无访问，它对这次 \(v\) 属于全程外侧，对共同分类仍可能归入 \(f_H\)。此时相应的高峰在这次出生前已经回落。两种分类的振幅不逐项等同。

## 2. 逆向读取一条从外侧进入过内圈的路径

余下未进入过的振幅记为 \(f_O\)。对仍有内侧访问者，先去掉在 \(v_0\) 的半径小于 \(\kappa^\sigma R\) 的部分 \(F_S\)。由正性和[环量四范数收缩 (A3)](../critical-swirl-transport-20261225/amplitude.md)，
\[
 r|F_S|\le\mathcal C(t,v_0)(\mathbf1_{r_0<\kappa^\sigma R}|\Gamma(v_0)|),\qquad
 \int_{\rm ring}|F_S|^4d\mu/V(t)
       \le\kappa^{4\sigma}V(v_0)/V(t)\le\kappa^{4\sigma-o(1)} .
 \tag{6}
\]
从 \(t\) 向前史第一次碰到内侧的物理时刻记为 \(w_*\)，半径恰为 \(a_h\)。在从这次命中继续回到 \(v_0\) 的反向路径上，设
\[
  I_f=\int_{v_0}^{w_*}\frac{u^r(w,Y_{t-w})}{P_{t-w}}dw,\quad
  Q_f=\int_{v_0}^{w_*}\frac{dw}{P_{t-w}^2},\quad
  E_-=\int_{v_0}^{w_*}(u^r(w,Y_{t-w}))_-^2dw .
\]
由 Itô 公式
\[
 \log(P_{t-v_0}/a_h)=-I_f-2Q_f+\mathfrak M,\qquad
 \langle\mathfrak M\rangle=2Q_f ,
\]
\(\mathfrak M\) 是从命中以后开始的局部鞅增量。舍去 \(\mathfrak M>\sigma(L+Q_f)\) 的部分 \(F_N\)。条件于首次命中，取 \(\exp(\sigma\mathfrak M-\sigma^2Q_f)\)，先在离轴有界域停止，再对存活者穷竭，超出此限的概率至多 \(\exp(-\sigma^2 L)\)。此处不条件于以后才知道的路径筛选，直接用事件包含。

在接收环上 \(\mathbb E[\mathbf1_{\rm alive}|\Gamma(v_0,Y_{t-v_0})|^2]\le C_2\)。确实，由上游真实环量界 \(|\Gamma(v_0)|\le C(1+r_0)\)，存活时 \(P_{t-v_0}\le r+\int_{v_0}^t M+\sqrt2\sup_{s\le t-v_0}|\beta_s|\)。用[前稿的速度一次可积性](../ns01-maintenance-review-20261225/proof.md)及 \(T_*<\infty\) 即得。Cauchy–Schwarz 给
\[
                       |F_N|\le C_2\kappa^{\sigma^2/2}/R .        \tag{7}
\]
将其余进入内侧的贡献记为 \(f_H\)。对每条存活且保留的此类路径，
\[
 \begin{split}
  -I_f &\ge (1-2\sigma-o(1))L+(2-\sigma)Q_f,\\
  \boxed{\quad E_- &\ge4(1-2\sigma-o(1))(2-\sigma)L .\quad}
 \end{split}                                                       \tag{8}
\]
因为初末半径的对数差至少为 \((1-\sigma-o(1))L\)，而 \(-I_f\le\sqrt{Q_f E_-}\)。平方除以 \(Q_f>0\)，再用两项算术几何平均。对任一固定 \(c<8\)，可先固定充分小的 \(\sigma\)，在充分晚的报告上要求 \(E_-\ge cL\)。该运动发生在环量传播的物理前史上。临界外送的 \(E_+\) 来自另一种涡量传播，两条轨道可处在同一时段。两项不能作为两笔不可复用的耗散相加。

## 3. 回到同一真实振幅

以上拆分精确给 \(f=f_O+f_H+F_G+F_S+F_N\)。取
\[
 \mathcal E_{t,R}=\{|rf|>\kappa^\tau,\quad |F_G|,|F_S|\le\kappa^\tau |f|\},
 \qquad \tau=\min(\sigma^2,\eta)/8 .
\]
因 (7)，在该集上 \(|F_N|\le C\kappa^{\sigma^2/2-\tau}|f|\)，故 \(|f-f_O-f_H|\le C\kappa^\tau |f|\)。在其外，低环量部分由[主稿 (2)](proof.md) 下方的弱振幅估计，合计至多 \(\kappa^{2\tau-o(1)} B\)。另外两个例外集的原质量之和由 (5)–(6) 至多
\(\kappa^{-4\tau}(\kappa^{\eta-o(1)}+\kappa^{4\sigma-o(1)})\)，同样给 \(O(\kappa^{2\tau-o(1)}B)\) 的配对界。这就证明主稿使用的保留集断言。不能直接在无限长的轴向直线上把 (7) 的常数作四次积分。

## 4. 真实四次量的升降和重叠

每次 \(f_H\) 路径在 \(w\) 访问内侧，都有 \(C(w)>1\)，且时钟闭区间 \([C(w)-1,C(w)]\) 全落在 \(V>\Lambda V(t)\) 的同一连通分支中。否则访问将被第 1 节剔除。这蕴含
\[
 \log\frac{V(w)}{V(v_0)}\ge(2-\eta-\epsilon_T)L,\qquad
 \log\frac{V(w)}{V(t)}>(2-\eta)L .
\]
由[真实四次恒等式 (1)](../joint-quartic-reception-20261225/proof.md)，令 \(M_-(y)=\|(u^r(y))_-\|_\infty\)。对每一时刻用 \(4(M_-/r-1/r^2)\le M_-^2\) 得
\[
      (\log V)' +3\|\nabla W\|_2^2\le M_-^2 .
\]
在同一 \([v_0,w_*]\) 上同时有这个增长条件和 (8)，故
\[
 \int_{v_0}^{w_*}M_-^2
 \ge\max\!\left\{4(1-2\sigma-o(1))(2-\sigma)L,\
 (2-\eta-\epsilon_T)L+3\int_{v_0}^{w_*}\|\nabla W\|_2^2\right\}.
\]
此处用最大值。对一族这样的区间，以非负数加权，只要任一物理时刻覆盖总权不超过一，右端按相同权合计至多 \(Z-1\)。无权重地重复使用一次下降会高估所需代价。

还可对任意有限多个这样的升降取时段并集 \(J\) 和连通分支数 \(n\)，每支至少含一整段升降。由真实负变差
\[
 n(2-\eta)L\le\int_J (-(\log V)')_+\,dy
 \le \int_J\left(4\| (u^r)_+\|_\infty\sqrt{A}+4A+3\|\nabla W\|_2^2\right)dy,
 \qquad A(y)=\int\Pi_y/r^2\,d\mu .
\]
末步直接用同一恒等式及 Cauchy–Schwarz。这里的并集取 \([v_0,t]\) 的并，\(n\) 不计重叠段中的回访数。这些界允许同一高峰支撑多次接收，也未把 \(Z\) 或 \(A\) 换成新的可支付预算。
