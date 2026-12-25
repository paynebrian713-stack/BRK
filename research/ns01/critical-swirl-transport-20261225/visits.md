# 反复切换与连续时间的内侧访问

接[主稿](proof.md)。同一个实际出生 \(v\)、接收 \(t\) 和半径档 \(R\) 内，把旋流从 \(v\) 一直演化到 \(t\)。此处研究**提供接收振幅的旋流传播**，不向涡量外送路径强加内侧禁入。所有截断仍沿真实父解的 \(b\)。

## 1. 先检查多次切片的共同传播

令 \(\Gamma=rf\)，\(\mathcal C\) 为[振幅稿](amplitude.md) 的零轴迹环量传播。它正，\(\mathcal C1\le1\)，对非负可积 \(p\)
\[
               \int \mathcal C(t,w)p\,d\mu\le\int p\,d\mu .
\]
最后一点可先在离轴圆筒中取零边界，漂移 \(b+2e_r/r\) 三维无散，扩散通量向外，非负解质量不增，然后单调穷竭。对有至多线性增长的输入另有
\(\mathcal C(t,v)|\Gamma(v)|\le C(1+r)\) 于实际前缀。由上游 \(|\Gamma(v)|\le C(1+r)\)，比较上解 \(C(1+r+\int_v^t M)\) 即得，常数用[上游速度的一次可积性](../ns01-maintenance-review-20261225/proof.md)。

给定 \(v\le w_1<\cdots<w_N\le t\)，在每次演化到 \(w_i\) 后乘 \(\mathbf1_{r>h_i R}\) 再继续，用所得环量除以接收半径得 \(f_{\rm keep}\)。记
\(F=f(t)-f_{\rm keep}\)。按最后一次落入内侧分解，有正算子 \(T_i\) 使
\[
      rF=\sum_i T_i\Gamma(w_i),\quad
      0\le T_i\le \mathcal C(t,w_i),\qquad \sum_i T_i1\le1 .
\]
具体 \(T_i\) 在 \(w_i\) 乘内侧指标，之后所有切片乘外侧指标，中间用 \(\mathcal C\)。先前的切片完全不限制，故输入为同一真实 \(\Gamma(w_i)\)。这也可按反向路径第一次命中理解。由正性和 Jensen，
\[
 \int_{R\le r<2R}|F|^4d\mu\le\sum_i h_i^4 V(w_i).
                                                               \tag{C1}
\]
没有对各切片的四次根直接求和。下一步用同一原则处理连续访问。

## 2. 连续标记

取 \(0<h\le1,\ a_h=hR,\ \Lambda\ge1\)，令
\[
              K=\{w\in[v,t]: V(w)\le\Lambda V(t)\}.
\]
取闭集包括等号。只保留在**所有** \(w\in K\) 都具有半径大于 \(a_h\) 的环量传播路径。记该部分终端旋流为 \(f_{\rm keep}\)，其余为 \(F=f(t)-f_{\rm keep}\)。两者均在原归一化下使用。若改以 \(K=[v,t]\) 作无条件全时段剔除，可在下面取 \(\Lambda=\sup_{[v,t]}V(w)/V(t)\)。

为说明路径含义，在接收点从 \(t\) 向前史运行，反向时间 \(\tau=t-w\)，在三维走
\[
 dY_\tau=(-b(t-\tau,Y_\tau)-2e_r/r(Y_\tau))d\tau+\sqrt2\,dB_\tau
\]
到轴即杀死，记径向坐标为 \(P_\tau\)。这是 \(\mathcal C\) 的反向随机表示，来自
\((-\partial_w+\Delta_3-b\cdot\nabla-2r^{-1}\partial_r)\Gamma=0\)。
可先在离轴有界圆筒停止，直接用 Itô 公式，按[振幅稿 §2](amplitude.md) 穷竭取极限。由圆筒内光滑系数的强 Markov 性，可在第一次命中后继续运行。杀死者按零计。对非负输入和事件用穷竭域内存活至输入时刻的路径取单调极限，实际有符号场用正包络。下文的命中时间是连续适应过程对确定闭时空集的首次进入。时间方向与[合计稿](aggregate.md) 中从出生出发计算涡量的扩散不同。

对满足[合计稿 (B2)](aggregate.md) 的 \(v,t,R\)，有
\[
 \boxed{\quad
   |F|\le C/R\quad(R\le r<2R),\qquad
   \frac1{V(t)}\int_{R\le r<2R}|F|^4d\mu
       \le C_\rho \Lambda D\left(h^2+\frac{h^3}{\kappa}\right).
       \quad}                                                     \tag{C2}
\]
这里 \(D=\mathcal L^3\)。上式是对同一 \(v,t,R\) 的整段共同禁入，允许同一路径在内侧重复出现任意多次。

## 3. 证明 (C2)

按递增量 \((w-v)/a_h^2+\int_v^w M/a_h\) 每满一分格。每格时长至多 \(a_h^2\)，总漂移上界至多 \(a_h\)，格数由 (B2) 至多
\[
             1+3D/h^2+C_\rho D/(\kappa h).
\]
若闭格与 \(K\) 有交，取格内最早的合格时刻 \(w_i=\min(K\cap\text{闭格})\)。格端若共用，以确定次序把命中指派给其中一个格。

从 \(t\) 往回走，第一次在 \(K\) 中半径降到 \(a_h\) 或以下时停止检查。按这次命中所在的格分成互斥事件 \(E_i\)。定义 \(T_i p\) 为路径在 \(E_i\) 上继续回到 \(w_i\) 读取 \(p\) 的期望。判定事件到 \(w_i\) 已完成，且 \(w_i\) 不晚于命中的物理时刻。故
\[
     rF=\sum_i T_i\Gamma(w_i),\qquad
     T_i p\le\mathcal C(t,w_i)p\quad(p\ge0).
\]
此处没有把随机命中切片的四次量等同于确定切片的四次量。先回到确定的 \(w_i\)，再估计其输入。

令 \(D_m=\{m a_h\le r_0<(m+1)a_h\}\)，\(m=0,1,\ldots\)。有
\[
              \sum_i T_i\mathbf1_{D_m}\le C e^{-c m^2}.
\]
确实，命中时 \(P_\tau\le a_h\)。此后存活时由 Itô 公式
\[
      dP_\tau=(-u^r(t-\tau,Y_\tau)-1/P_\tau)d\tau+\sqrt2\,d\beta_\tau .
\]
其中 \(\beta\) 是一维布朗运动，停止后可延长。到 \(w_i\) 以前，向外的确定漂移累计至多 \(a_h\)。要达到 \(m a_h\)，\(m>2\) 时布朗增量的上确界至少需 \((m-2)a_h/\sqrt2\)，剩余时长至多 \(a_h^2\)。第一次命中后用布朗最大值尾界得所需条件概率，再用 \(E_i\) 互斥求和。小 \(m\) 用总质量一。此处轴端的 \(-1/P_\tau\) 有利，不能改成正号。

对各 \(m\) 作带质量的 Jensen 估计。令 \(H_m=\sum_i T_i(\mathbf1_{D_m}\Gamma(w_i))\)，则
\[
 \begin{split}
 |H_m|^4 &\le C e^{-3c m^2}
                  \sum_i T_i(\mathbf1_{D_m}|\Gamma(w_i)|^4),\\
 \int |H_m|^4d\mu &\le C e^{-3c m^2}(m+1)^4 a_h^4\sum_i V(w_i).
 \end{split}
\]
第二行用质量收缩。取四次根按 \(m\) 求和，在接收环除以 \(r\ge R\)，得
\(\int |F|^4d\mu\le C h^4\sum_i V(w_i)\)，左边积分只在接收环。由 \(w_i\in K\) 和格数界得到 (C2)。点态界直接用 \(r|F|\le\mathcal C(t,v)|\Gamma(v)|\)。该点态界不需要把各格的上界相加。

## 4. 对实际四次读数的影响

若[主稿 (1)](proof.md) 成立，取
\[
 h=\kappa^{\alpha+o(1)},\qquad \Lambda=\kappa^{-\gamma},
      \quad \gamma\ge0,\qquad p=\min(2\alpha,3\alpha-1)-\gamma>1 .
\]
(C2) 给 \(\int_{\rm ring}|F|^4/V(t)\le\kappa^{p-o(1)}\)。在[合计稿 §3–4](aggregate.md) 中，针对 \(F\) 只用到点态 \(C/R\) 和这个四次积分上界。于是将 (B7)–(B9) 中的 \(4\alpha\) 换为 \(p\)，得到
\[
 \boxed{\quad
    \mathcal B_{\mathcal F}\left(
      \frac{|f(t)^4-f_{\rm keep}^4|}{V(t)}\right)
             \le \kappa^{(p-1)/4-o(1)} B .
       \quad}                                                     \tag{C3}
\]
\(K\) 可随 \(v,t\) 变化，标记仍是同一接收旋流的一个传播子集。特别取 \(\alpha=1,\ \gamma=1/2\)，误差为 \(\kappa^{1/8-o(1)}B\)。若整个区间的最大四次量比为 \(\kappa^{-o(1)}\)，在同一半径下可剔除所有内侧访问，误差为 \(\kappa^{1/4-o(1)} B\)。

(C3) 对每一出生到接收的整段共同筛选，之后才对不同出生和接收求和。没有构造一条同时为全部回访服务的确定性质点轨迹，也没有将一次保留路径的概率当成多次独立概率的乘积。
