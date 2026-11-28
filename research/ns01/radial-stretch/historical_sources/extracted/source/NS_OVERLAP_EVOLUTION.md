# 实际重叠的演化：精确余额与黏性反查

日期：2026-11-28。承接同一速度场审计 #17；当前消费者保持不变。

## 本轮结论和范围

我们得到平滑无外力轴对称 NS 解所满足的条件性局部重叠恒等式。令 f=u_theta、U=u_r/r、V=partial_z U、h=fV，原乘积正是 Q_R=integral_(r<R) h^2 dmu。V 方程中若干显式自伸展项恰好消去，但 Q_R 的演化仍含压力、旋流源、交叉扩散、径向几何与有限半径通量。这是余额恒等式，不是已经闭合的时间估计。

进一步给出从上一轮同一初始速度场出发的**精确线性 Stokes 热演化**。在 L=4 时 Q_1 的初始黏性变化率严格为正，尽管初始重叠很小。该诊断也等于完整 NS 在这个瞬时数据上的黏性贡献；它不是完整 NS 变化率，后者仍含非线性与压力贡献。

因此不能假设“基本能量耗散，所以实际乘积重叠必然单调下降”。本轮没有证明一般重叠小性可以传播，也没有得到新的独立时间预算。

## 1. 基础方程与显式伸展消去

取 nu>0，设解足够光滑，以下式子在 r>0 使用。记

\[
\mathcal D=\partial_t+u^r\partial_r+u^z\partial_z,\quad
\Delta_a=\partial_r^2+r^{-1}\partial_r+\partial_z^2,\quad
L_5=\Delta_a+2r^{-1}\partial_r.
\]

标准柱坐标动量方程及无散度条件给出

\[
\mathcal Df=\nu(\Delta_a-r^{-2})f-Uf,
\]
\[
\mathcal DU=\nu L_5U-U^2+f^2/r^2-p_r/r,
\qquad \partial_z u^z=-2U-rU_r.
\tag{1}
\]

方程约定参考 [MIT Sonin 讲义附录 A 的柱坐标 NS 方程](https://web.mit.edu/2.25/www/pdf/viscous_flow_eqn.pdf)，取常密度为 1、轴对称及零外力。下述 V 和乘积恒等式为本轮自行推导，并逐项作符号残差检查，不是把文献链接当作新估计的证书。

对 U 方程取 z 导数时必须保留输运交换项：

\[
\mathcal DV=\partial_z(\mathcal DU)
-(\partial_z u^r)U_r-(\partial_z u^z)V.
\]

由于 partial_z u^r=rV，非扩散自伸展项之和为
-2UV-rVU_r-(-2U-rU_r)V=0。因此

\[
\boxed{\mathcal DV=\nu L_5V+\partial_z(f^2/r^2)-p_{rz}/r.}
\tag{2}
\]

这不表示所有非线性消失：压力是整个速度场的非局部响应，旋流源项也仍然存在。不能按 (2) 的简洁外形删除它们。

## 2. 乘积余额及边界通量

用 (1)、(2) 及乘积求导，有

\[
\begin{aligned}
\mathcal D(h^2/2)={}&\nu\Delta_a(h^2/2)-\nu|\nabla h|^2
-2\nu h\nabla f\cdot\nabla V+\frac{2\nu}{r}hfV_r
-\frac{\nu}{r^2}h^2\\
&-Uh^2+hf\,\partial_z(f^2/r^2)-\frac{hf}{r}p_{rz}.
\end{aligned}
\tag{3}
\]

梯度仅指 r,z 方向。这条式子保留交叉项，不能只留下负的 grad h 平方便宣称黏性部分非正。脚本独立将两条原方程导出的物质导数与 (3) 相减，得到严格零残差。

若轴向有足够衰减，轴上正则性足以令内端通量为零，并可作积分求导，则固定 R 下

\[
\frac12Q_R'=\int_{\mathbb R}R\left[\nu hh_r-\frac12u^rh^2\right]_{r=R}dz
+\int_{r<R}\mathcal S\,d\mu,
\tag{4}
\]

其中 S 为 (3) 中除 nu Delta_a(h^2/2) 外的所有右端项。外边界项同时包含黏性与输运通量；本轮没有因为讨论近轴区域就将它们置零。对较弱解、非衰减轴向域或不同边界条件，仍需另外的合法性论证。

真正待支付的项包括 pressure work integral -(f^2 V/r)p_rz、旋流源以及交叉扩散。它们未被重新命名为已知系数，也未被自动分配新的耗散份额。

## 3. 从同一初值出发的精确黏性演化

沿用 #17 的参数 a,b>0、轴向位移 L。设 s=1+4nu t，令

\[
\phi_s=a s^{-5/2}e^{-(r^2+z^2)/s},\quad
u_s^r=-r\partial_z\phi_s,\quad u_s^z=2\phi_s+r\partial_r\phi_s,
\]
\[
f_s=b r s^{-5/2}e^{-[r^2+(z-L)^2]/s}.
\]

这给出无外力线性 Stokes 解（p=0），保持无散度，且 t=0 正是上一轮速度场。对应

\[
U_s=2azs^{-7/2}e^{-(r^2+z^2)/s},\quad
V_s=2as^{-7/2}(1-2z^2/s)e^{-(r^2+z^2)/s}.
\]

实际检查 f_t=nu(Delta_a-r^-2)f、U_t=nu L5 U、V_t=nu L5 V、u_z,t=nu Delta_a u_z 及无散度，残差均须为零。

**该族一般不满足非线性 NS。** 它的旋流方程中仍缺 u_r f_r+u_z f_z+Uf；在 a=b=1、L=4、r=1/2、z=0、s=1，这个残差精确为 6 exp(-33/2)，非零。轴对称压力无法替它支付 theta 方程残差。因此不能将下面的时间曲线冒充 NS 时间曲线。

## 4. 固定 R=1 的精确乘积与初始增长

令 C=a^2b^2 sqrt(pi)/256、P(x)=4x^2-4x+11，直接积分得

\[
\boxed{Q_1^{\rm Stokes}(t)=Cs^{-19/2}
\left[1-(1+4/s)e^{-4/s}\right]
P(L^2/s)e^{-L^2/s}.}
\tag{5}
\]

这里仍使用固定 R=1，保留真实径向截断；没有偷换成全空间积分来消掉边界。

令 Rpol(x)=8x^3-100x^2+106x-209，则

\[
(Q_1')_{\rm visc}(0)=2\nu Ce^{-L^2}
\left[(1-5e^{-4})Rpol(L^2)-32e^{-4}P(L^2)\right].
\tag{6}
\]

脚本同时直接积分

\[
2\nu\int_{r<1}\left[fV^2(\Delta_a-r^{-2})f
+f^2V L_5V\right]d\mu
\]

并与 (6) 对比，严格相等。故这是明确的瞬时黏性贡献，不只是由时间曲线外观猜测的符号。

在 L=4，P(16)=971、Rpol(16)=8655，括号等于

\[
8655-74347e^{-4}>0.
\]

从 exp(4)>1+4+4^2/2=13 以及 8655*13>74347 即可解析确认正性，不依赖浮点比较。于是黏性会在此时增加实际重叠，虽不增加速度的基本能量。

还有一个更精确的限制：由 (5)、(6)，

\[
\lim_{L\to\infty}\frac{(Q_1')_{\rm visc}(0)}{L^2Q_1(0)}=4\nu.
\]

而 #17 中的平移不变初始能量、各基本范数和包络都不随 L 改变。因此不能对该黏性诊断，仅用这些不变量给出统一有限的齐次系数 g，使 (Q_1')_visc<=g Q_1 对所有 L 成立。该判断不排除带独立加性源项的估计；事实上大位移时绝对增长率本身很小。也不排除完整 NS 中压力或其他项的抵消，完整 NS 的 Q_1' 符号本轮没有算出。

## 5. 实际证据与未完成部分

固定脚本 examples/ns_overlap_evolution_audit.py 检查原方程变换、V 的交换项消去、局部乘积余额、Stokes 热方程残差、非线性 NS 残差、两种黏性变化率计算以及相对增长率极限。最终具体表达式和通过结果保存在 artifacts/ns-overlap-evolution-audit-v02。较早 v01 因符号表达式尚未化简就作结构相等比较而中止，未登记候选；它不是本轮最终验收工件。

NSOverlapEvolution.lean 实际检查四个标量子引理：显式自伸展消去、梯度乘积恒等式、变化率多项式恒等式，以及在 E>=13 前提下的有限半径正性。**具体 PDE、Gaussian/Stokes 解、积分与 exp(4)>=13 的 Lean 实例仍未形式化。** 不以这四个引理声称已经形式化 (1)—(6)。

输出目录中保留冻结源码、实际 Lean 日志、解析文档副本、符号结果与前后状态。复现：项目根目录运行 `python -m examples.ns_overlap_evolution_audit --out artifacts/ns-overlap-evolution-new-run`，输出目录须不存在。

本轮为本地显式 AUDIT，结果只登记为未绑定候选；不修改当前消费者、冻结作用域、预算与历史，不签发传递证书或 SCC。独立时间支付、完整 NS 重叠演化的可控性、原消费者精确绑定与联合耗散分配仍开放。

下一步应估计 (3) 中的压力功、旋流源和交叉扩散的**联合贡献**，或直接返回原带符号交互。不能从显式自伸展消去推导自动闭合，也不能从初始位置分离推导沿时间永远分离。
