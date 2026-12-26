# 旧反差的两道必要门槛和净增长

2026-12-26 · NS-01 · [摘要](README.md) · [原接收](history.md) · [轴向抵消](affine.md) · [真实误差](defect.md)

## 1. 一个出生段的两项费用

固定 \(T>t_{j+2}\)，简写 \(h=h_j,\ell=\ell_j\)，沿用[式 (1)–(3)](history.md)。对任意出生点权 \(0\le\alpha\le\mathbf1_U\)，其中 \(U\) 在 \(I_j,\rho<\ell\) 内，定义
\[
 Z_{\rm in}(U)=\int_{U\cap\{\rho\le\sqrt h\}} F^2d\mu ds,\quad
 Z_{\rm out}(U)=\int_{U\cap\{\rho>\sqrt h\}} J^2d\mu ds,\quad
 Z_*(U)=\int_{U\cap\{\rho\le\sqrt h\}} F^2/\rho^2d\mu ds.
\]
\(d_j\) 为[实际速度梯度预算](defect.md)。则
\[
 \boxed{\quad |P_j(\alpha;T)|
   \le C\{h^{-1/4}\sqrt{Z_{\rm in}(U)}
          +h^{3/4}\sqrt{Z_{\rm out}(U)}
          +\sqrt{d_j Z_*(U)}\} .\quad}                            \tag{19}
\]
上界也适用于每时刻配对后先取绝对值再积分。常数独立于出生段、终点和掩码。

**外部。** 对 \(\rho>\sqrt h\) 直接在 (1) 的零入口方程上用 \(d\mu\) 测试。真实输运无散，轴端有利，轴向导数分部积分，原函数及其卷积的平方范数都由 \(J\mathbf1_U\) 的平方范数控制。故 \(\|G_{j,\alpha_{\rm out}}(c_j)\|_2\le2\sqrt{Z_{\rm out}(U)}\)。用 (3) 第二式。

**内部。** 按[误差稿 (17)–(18)](defect.md)，真实解与仅保留弱变形点的参考解之差至多花最后一项。对弱变形点 \((c_j-s)K_j\le1\)，有 \(A\asymp1,\ P,Q\asymp h,\ R\le C\sqrt h\)。由[参考核 (4)](affine.md) 和[误差稿 §2](defect.md) 的高斯界，
\[
 |K(c_j;r,z)|\le C\rho^2 h^{-3/2}
  \sum_{l=\sqrt h,\,\sqrt h+\ell}
  \frac{e^{-c r^2/h}}{h}\frac{e^{-c(z-Z)^2/l^2}}{l} .
\]
这是四维径向密度 \(O(h^{-2})\) 乘轴向导数。平均核宽于 \(\sqrt h\) 时，在轴向导数中只用 \(1/l\le1/\sqrt h\)。乘 \(\alpha J\) 后 \(\rho^2 J=F\)。对固定 \(s\)，从归一化的两个指数因子组成的正核看，积分接收点 \(r,z\) 后一致有界。积分出生点时先用保持 \(d\mu\) 的真实流换到 \(R,Z\)，在 \(R\le C\sqrt h\) 上横向测度至多 \(C h\)，沿 \(Z\) 积分也一致有界。故由两向 Schur 估计，核作用于 \(F\mathbf1_U\) 的 \(L^2\) 到 \(L^2\) 范数至多 \(C h^{-3/2}\)。在 \(s\) 上积分再用 Cauchy–Schwarz，交接值的二范数至多 \(C h^{-1}\sqrt{Z_{\rm in}}\)，最后用 (3)。证毕。

(19) 对真实输运成立。若要利用低阶矩消失带来的额外小量，内区首项还可以改用[式 (11)](affine.md) 的参考上界加同一笔误差，按出生集合取更小的界。对外区也可在弱变形点用 (11)，按[误差稿末段](defect.md) 处理其余部分。不能将两个上界的好处分开相加。

## 2. 用同一份耗散和两个实际读数筛选

定义长度
\[
       b_j=\sqrt{h_j}+d_j,\qquad
       \sum_j b_j\le C(\sqrt{T_*-a}+E_a).
\]
其中 \(b_j\) 与轴向速度 \(b\) 不同。固定无量纲常数 \(\lambda>0\)，令
\[
 \mathcal H_j(\lambda)=\left\{(s,\rho,\zeta):s\in I_j,\ 0<\rho<\ell_j,\
       b_j V(s)>\lambda,\quad b_j e_j F(s,\rho,\zeta)>\lambda
                        \right\}.                                \tag{20}
\]
两道门槛在同一出生点及其出生时刻检验。对任意不通过者的子集 \(U\) 有
\[
 |P_j(\mathbf1_U;T)|\le
        C\sqrt\lambda\left(1+\sqrt{\int_{I_j}\mathcal A(s)ds}\right).
                                                                    \tag{21}
\]
按先后次序使两个失败集合不交，即可分别检验。

* 若 \(b_j V\le\lambda\)，则 \(Z_{\rm in}\le h\lambda/b_j\)，\(Z_{\rm out}\le h^{-1}\lambda/b_j\)，又
\(Z_*\le(\lambda/b_j)\int_{I_j}\mathcal A\)，因为 \(F^2/\rho^2=V\Pi/\rho^2\)。
* 若 \(b_j e_j F\le\lambda\) 且 \(e_j>0\)，由 \(\int_{I_j}\int J\le e_j\)，以及内部 \(F=\rho^2 J\le hJ\)、外部 \(J=F/\rho^2\le F/h\)，得到同样两个 \(Z_{\rm in}, Z_{\rm out}\) 的界。另有 \(Z_*\le(\lambda/(b_j e_j))\int_{I_j}\int J\le\lambda/b_j\)。

代入 (19) 用 \(\sqrt h,d_j\le b_j\) 即得 (21)。这里没有用 \(V=O(h^{-1/2})\) 或 \(\ell_j\ll\sqrt h\)。若 \(d_j\) 远大于 \(\sqrt h\)，不能把 \(b_j\) 擅自换成 \(\sqrt h\)。

## 3. 全前缀的带符号下界

令
\[
 P_{\rm old}^{\rm hi}(T)=
   \sum_{j:t_{j+2}<T} P_j(\mathbf1_{\mathcal H_j(\lambda)};T).
\]
其余旧输入各自的接收总功按绝对值求和，至多为
\[
 C\sqrt\lambda\left[S(T)+
          \sqrt{S(T)\int_a^T\mathcal A(s)ds}\right] .              \tag{22}
\]
确实每个计入的 \(I_j\) 已完整结束，段数不超过 \(S(T)/\log2\)，\(\mathcal A\) 的出生段互不重叠。重复接收的时间积分已由 (3) 处理。\(d_j\) 最多两重覆盖，进入各自的筛选尺度，没有再从原接收中扣除它。

故给定 \(0<\eta<3/32\)，可先取充分小的**固定** \(\lambda=\lambda(\eta)>0\) 使 (22) 至多为 \(\eta(S+\int_a^T\mathcal A)\)。放回[原增长 (2)](history.md)，在原必要报告上
\[
 \boxed{\quad \mathcal R_T+P_{\rm old}^{\rm hi}(T)
   -\int_a^T\{(1-\eta)\mathcal A+9\mathcal D/16\}dt
           \ge(3/32-\eta-o(1))S(T).\quad}                        \tag{23}
\]
例如取 \(\eta=1/64\)，保留 \(63/64\) 的轴商费用、\(9/16\) 的梯度系数，所需斜率至少为 \(5/64\)。没有将原来的 \(3/32\) 下界直接套给筛选后的积分，也没有把 (22) 当作无条件 \(o(S)\)。\(\lambda\) 的存在由估计给出，未标定数值。

**何时可以要求旧源自身承担增长。** (23) 无条件约束两部分之和。若在某列必要报告上
\[
 \mathcal R_T-\int_a^T\{(1-\eta)\mathcal A+9\mathcal D/16\}dt
                   \le (3/32-\eta-c)S(T),\qquad c>0,
\]
则同一列上 \(P_{\rm old}^{\rm hi}\ge(c-o(1))S(T)\)。若未取得这一近期上界，不能径直断言旧反差一定贡献正比例。即使所有旧输入都已压低，当段及上一段也可能独自供给。

## 4. 尚待检验

这里确实从全段旧输入中删除了两类任意分组的低读数来源。还未证明通过 (20) 的来源稀少，或其真实带符号贡献小于所需斜率。尺度 \(b_j,e_j\) 可和与 \(F,V\) 越过门槛可以同时成立。下一项优先检查通过门槛的旧源中，(18) 所估计的形变余项能否在同一批位置长期同号。应使用 (5) 的真实符号与 (8) 的实际后段接收差，比较两部分相加后的结果。只改变 \(\lambda\) 或把梯度极大函数再取一次上界，不算压低了 (23) 的净功。
