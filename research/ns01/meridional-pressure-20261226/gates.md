# 什么来源能够反复支撑子午净功

2026-12-26 · NS-01 · [摘要](README.md) · [原等式](pressure.md) · [输运](transport.md) · [读取估计](sources.md)

## 1. 首先固定需要解释的增长

下文考虑同一条解、同一固定起点 \(a\)、一列 \(T\uparrow T_*\) 且 \(I\to\infty\) 的前缀。若有有限首次奇异，上次的非零旋流分支在[原来的必要报告](../swirl-pressure-20261226/storage.md) 上满足
\[
 I\ge (1/(8C_*)-o(1))S,\qquad S=\log((T_*-a)/(T_*-T)).
\]
所以本次条件可在同一列检验。没有假定 \(I=O(S)\)。用[式 (1)、(3)](pressure.md) 中的 \(L=2I+2\mathcal B+Y_T/2+A(T)\)、\(H=I+2\mathcal B\)。按[源的读取 (13)–(14)](sources.md)，
\[
 \begin{split}
  \mathsf B_T(1)+\mathsf D_T(1)&=L-A(a)-\mathsf B_T^{\rm old}
                                           \ge L-O_a(1+\sqrt{Y_T}),\\
  \mathsf W_T(1)&=H-\mathsf W_T^{\rm old}\ge H-O_a(\sqrt{\mathcal B_z}) .
 \end{split}                                                       \tag{16}
\]
两项误差分别为 \(o(L)\)、\(o(H)\)，因为 \(Y_T\le2L,\ 2\mathcal B_z\le H\)。

**子午分支。** 固定 \(R_0>0\)，\(G_0=\sup_{a\le t<T_*,r\le2R_0,z}|\Gamma|<\infty\)。由[上次 (27)](../swirl-pressure-20261226/share.md)，
\[
 M_d=\int_a^T\int F^2d\xi dt\le C_a+64G_0^4 I .
\]
用[上次 (5)](../swirl-pressure-20261226/projection.md)，
\(\int_a^T P_\theta dt\le \sqrt{Y_T M_d}/2\le Y_T/4+M_d/4\)。这是对原分账的估计，没有再支付一次 \(Y_T/2\)。由 (1) 有
\[
     Y_T\le4Q_b-8I+M_d .
\]
故当 \(Q_b\ge I/2\)，取 \(K_b=6+64G_0^4\)，得
\[
 \begin{split}
 L&\le K_b Q_b+2\mathcal B+A(T)+C_a ,\\
 \mathsf B_T(1)&=Q_b+2\mathcal B+A(T)-A(a)-\mathsf B_T^{\rm old}
                         \ge L/K_b-o(L).                         \tag{17}
 \end{split}
\]
第二行适用于满足条件的子序列。若 \(Q_b<I/2\)，仍然适用[上次的恢复与接收检验 (43)–(44)](../swirl-pressure-20261226/transfer.md)。两类前缀可以交替，(16) 同时覆盖两类。

## 2. 只保留强源后仍必须有相应的有符号贡献

统一写成下表。读取 \(\mathsf P\) 与余下各列逐行使用，不同各行的收入不能相加。

| 适用前缀 | \(\mathsf P\) | 所需量 \(X\) | 系数 \(c_0\) | 接收范数平方 \(N\) | 常数 \(C_0\) | 源权 \(W\) |
|---|---|---|---|---|---|---|
| 全部 | \(\mathsf B_T+\mathsf D_T\) | \(L\) | \(1\) | \(Y_T\) | \(\sqrt{53/3}\) | \(r^3+\Lambda_T m_T\) |
| \(Q_b\ge I/2\) | \(\mathsf B_T\) | \(L\) | \(1/K_b\) | \(Y_T\) | \(5\sqrt6/3\) | \(\Lambda_T m_T\) |
| 全部 | \(\mathsf W_T\) | \(H\) | \(1\) | \(\mathcal B_z\) | \(2\sqrt2\) | \(l m_T\) |

源的测度为 \(dM_W=W J^2d\mu ds\)。定义
\[
        K=\frac{X^2}{1+N},\qquad d\nu=J\,d\mu ds,\qquad
        J=(u^\theta/r)^2,\qquad E_a=\int |u(a)|^2d\mu .
\]
\(N\le2X\)，故 \(K\to\infty\)。由真实动能耗散 \(\nu([a,T_*)\times\{r>0\}\times\mathbb R)\le E_a/2\)，非零解 \(E_a>0\)。三行均有
\[
 \mathsf P(1)\ge(c_0-o(1))X,\qquad
 |\mathsf P(\alpha)|\le C_0\sqrt{N\int\alpha^2dM_W}.               \tag{18}
\]

对任何固定 \(k>0\)，定义出生时空集合
\[
          \mathcal E_k=\{(s,r,z): E_a W(s,r)J(s,r,z)>kK\} .
\]
则
\[
 \boxed{\quad
 M_W(\mathcal E_k^c)=o(K),\quad
 \mathsf P(\mathbf1_{\mathcal E_k})\ge(c_0-o(1))X,\qquad
 M_W(\mathcal E_k)\ge (c_0^2/C_0^2-o(1))K .
 \quad}                                                         \tag{19}
\]
证明把 \(M_W(\mathcal E_k^c)/K\) 写为对 \(\nu\) 的积分，被积式为 \(WJ\mathbf1_{\mathcal E_k^c}/K\)，在 \(s>T\) 补零。它有上界 \(k/E_a\)。固定 \(s<T_*,r>0,z\) 时 \(W\) 由上端换为 \(T_*\) 的有限权控制，\(J\) 固定，故逐点趋零。由支配收敛得到第一式。用 (18) 删去该部分，再用一次 (18) 得到余下两式。此处在 (7) 中对选中输入整体取轴向导数，重算这部分的线性作用，未对每个源先取正部。若 \(N=0\)，(18) 直接排除充分晚的大 \(X\) 前缀。

**量词。** 每一个固定门槛倍数都可以删除到只剩很小的相对误差。没有给定一个随 \(T\) 任意增长的倍数。集合 \(\mathcal E_k\) 依赖前缀终值和余下历史，属于事后检验。固定早段或固定离轴区的 \(M_W\) 一致有限，可以同时删去。前者由正规切片的加权平方可积性，后者由 \(r\ge r_0>0\) 时 \(W/r^3\) 有界及[上次 (12)](../inward-pressure-20261226/renewal.md) 的 \(\int_a^{T_*}\int F^2d\mu dt<\infty\) 得到。这里对固定离轴区用 \(F^2d\xi\le r_0^{-1} F^2d\mu\)。

还有一个更直接的超线性必要条件。第二、三行的 \(W\) 都是 \(d(s)m_T\)，其中 \(d=\Lambda_T\) 或 \(l\)，其上端取 \(T_*\) 后在晚尾趋零。由 (19) 先删固定早段，再任意压低晚尾上的 \(d\)，可得在各自适用的前缀上
\[
       \frac{\displaystyle\int_a^T\int (r+R_T)^2 J^2d\mu ds}{K}
                            \longrightarrow\infty .              \tag{20}
\]
这是一项加权**平方**要求。真实能量只保证 \(\int Jd\mu ds<\infty\)，两者之间尚无矛盾。

## 3. 间接路径上，出生半径也要足够小

第二、三行采用各自的 \(d\)，定义随出生时刻变化的长度
\[
       \rho_d(s)=d(s)+[d(s)R_T(s)^2]^{1/3}.
\]
在 \(r\ge P\rho_d(s)\)、\(P\ge1\) 上，
\[
 \frac{d(s)(r+R_T(s))^2}{r^3}
       \le \frac{2}{P}+\frac{2}{P^3}\le\frac4P.
\]
这里 \(d=0\) 时左侧为零。用原 \(M_d=\int F^2d\xi ds\le C_a+64G_0^4 I\) 得
\[
 M_W\{r\ge P\rho_d\}\le\tfrac4P(C_a+64G_0^4 I).
\]
所以对任意 \(\varepsilon>0\)，先取充分大的固定 \(P\)，再取充分晚的前缀，(18) 允许将该部分的任意子集删去，损失至多 \(\varepsilon X\)，因为 \(I\le X,\ N\le2X\)。特别地在
\[
 \mathcal F=\mathcal E_k\cap\{r<P\rho_d(s)\}
\]
仍有
\[
   \boxed{\qquad \mathsf P(\mathbf1_{\mathcal F})
                    \ge (c_0-\varepsilon-o(1))X .\qquad}          \tag{21}
\]
可把 \(r<r_0\) 和 \(s>a_1\) 同时加在 \(\mathcal F\) 内，\(r_0>0,\ a_1<T_*\) 任意固定。对第一行只有间接部分能如此删去，不能把 \(r^3\) 也当作小量。若选 \(T_*\) 作两个长度的上端，保留区只会扩大，删去区仍满足同样绝对误差估计。

以第二行为例，必须检查
\[
 r<P\{\Lambda_T+(\Lambda_T R_T^2)^{1/3}\},\qquad
 (f/r)^2>\frac{k L^2}{E_a(1+Y_T)\Lambda_T(r+R_T)^2}.
\]
零分母处不会提供满足该门槛的正输入。第三行替换为 \(l,H,\mathcal B_z\)。这里的半径是产生涡量的半径，之后涡量可以转移，实际的压力接收也可以发生在别处。

## 4. 任意分组后仍然要同组留下正功

对适用的一行，令 \(\mathcal F\) 为 (19) 或 (21) 的保留区，选定误差使
\(\mathsf P(\mathbf1_{\mathcal F})\ge 3c_0X/4\)。在保留区取任意非负有界可测的有限组权 \(\alpha_i\)，满足 \(\sum_i\alpha_i=\mathbf1_{\mathcal F}\)。令
\[
      P_i=\mathsf P(\alpha_i),\qquad
      M_i=\int\alpha_i\,dM_W,\qquad
      \gamma=\frac{C_0^2(1+N)}{c_0X}.
\]
则
\[
                 \sum_i\min(P_i,\gamma M_i)\ge c_0X/2 .           \tag{22}
\]
事实上只对 \(P_i>\gamma M_i\) 的组求和，设其权之和为 \(\alpha\)，有 \(0\le\alpha^2\le\alpha\)。被截掉的总和由 (18) 至多为
\[
 C_0\sqrt{N m}-\gamma m\le C_0^2 N/(4\gamma)\le c_0 X/4,\quad
 m=\int\alpha\,dM_W .
\]
这一步不引入组数因子。\(P_i\) 包含负功，\(\gamma M_i\) 是按压力或速度的估计给出的可用上界尺度，不能将 \(M_i\) 称为已实际消耗的能量。三行可以各按同样的分组检验，尚未证明不同读取的正功必须落在同一批组。

## 5. 对方向的判定

本次对 \(Q_b\ge I/2\) 的检验给出两个方向的边界。短时间可超过，不能从压力配方本身推出统一严格小于。若在 \(I\to\infty\) 的前缀上持续超过，(17)、(19)、(21) 要求极强且足够近轴的后生源实际为子午压力提供带符号功。固定早段、有限费用来源和余下时间内来不及起效的远区都无法单独做到。尚未由这些约束排除所有可行后生源。

**可以直接使这条分支终止的检验。** 在第二行若能证明
\[
 \limsup\frac{(1+Y_T)\int_a^T\int
             \Lambda_T(r+R_T)^2 (f/r)^4d\mu ds}{L^2}
      <\frac1{C_b^2 K_b^2}
\]
或证明保留区的实际 \(\mathsf B_T\) 小于 (21) 的要求，即可排除相应的持续超额。第一条只需上界，却可能因靠轴的平方权太大而失败。第三行用 \(H,\mathcal B_z,l\) 的相应比值，若全前缀上极限小于 \(1/8\)，则由 (19) 排除任何 \(I\to\infty\) 序列。这里的 \(1/8=1/(2\sqrt2)^2\) 来自 (14) 的估计，与原对数增长目标数值碰巧相同，含义不同。

下一步优先做第三行的带符号检验。在同一漂移下比较 (7) 的真实源和轴向几乎常量的源。弱式中的常量梯度不产生涡量，局部减均值则有边界费用。应在 (14) 的真实接收上保留该费用、负功和早段误差，检验剩余轴向反差能否反复维持 \(H\)。若仅得到原 \((f/r)^4\) 的另一个常数倍，视作没有缩小缺口。
