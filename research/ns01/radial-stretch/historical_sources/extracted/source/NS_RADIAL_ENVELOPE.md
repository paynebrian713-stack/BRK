# 原 NS 径向预解算子估计：解析证明与形式核验边界

日期：2026-11-28。承接历史恢复 #13 和独立预算审计 #14。

## 本轮数学结果

令 A_r=partial_r^2+3/r partial_r，kappa=|k|>0。对轴上正则、无穷远衰减的 Green 逆算子，有一致估计

\[
\boxed{\left|\kappa^2(\kappa^2-A_r)^{-1}h(r)\right|^2
\le24\kappa^2\min\{1,(\kappa r)^{-1}\}
\|h\|_{L^2(s\,ds)}^2.}
\tag{1}
\]

先对 h 属于 C_c^infinity((0,infinity)) 证明，再按 L2(s ds) 稠密性扩张每个固定 r>0 的连续点值映射；对一般 L2 源，逆算子由这一 Green 核的连续延拓定义，不额外声称轴上点值的经典光滑性。常数 24 不是最优常数，且不依赖 r、kappa 或径向截断 R。

这是新写出的解析证明，不是假称恢复了原第109步全文。Lean 只检查明确列出的条件性标量子引理；Bessel 核、其积分界和具体 PDE 实例化尚未形式化，也没有独立专家复核。

## 1. Green 核与正确的源测度

两个齐次解为 a(r)=I1(kappa r)/r、b(r)=K1(kappa r)/r。由标准 Bessel Wronskian，有 a b'-a' b=-r^-3。所用恒等式见 [NIST DLMF 10.28.2](https://dlmf.nist.gov/10.28#E2)。这里的自然 Sturm–Liouville 测度是 s^3 ds，但它不能替换目标源范数的 s ds。

变参数公式给出

\[
v(r)=\kappa^2\int_0^\infty
\frac{I_1(\kappa\min\{r,s\})}{\min\{r,s\}}
\frac{K_1(\kappa\max\{r,s\})}{\max\{r,s\}}
h(s)s^3\,ds.
\]

导数跳跃为 -1/s^3，正好对应算子 kappa^2-A_r 的正 Green 函数。对紧支撑源，原点邻域只留下正则 I1/r 分支，远处只留下衰减 K1/r 分支；这也排除了额外齐次解。

重写成目标源测度为

\[
v(r)=\int_0^\infty L_\kappa(r,s)h(s)s\,ds,
\quad L_\kappa(r,s)=\kappa^2\frac{s}{r}
I_1(\kappa\min\{r,s\})K_1(\kappa\max\{r,s\}).
\tag{2}
\]

因此 Cauchy–Schwarz 使用的是 integral |L_kappa|^2 s ds。若在 (2) 中又添一个 s^2，便重复计算自然径向权重，得到错误算子；本轮构造的显式解检查能检出这个错误。

## 2. 缩放后的核平方范数

取 x=kappa r、y=kappa s，直接计算

\[
\int_0^\infty |L_\kappa(r,s)|^2s\,ds=\kappa^2F(x),
\]

\[
F(x)=\underbrace{\frac{K_1(x)^2}{x^2}\int_0^x y^3I_1(y)^2\,dy}_{F_-(x)}
+\underbrace{\frac{I_1(x)^2}{x^2}\int_x^\infty y^3K_1(y)^2\,dy}_{F_+(x)}.
\tag{3}
\]

故只须证明 F(x)<=24 min(1,1/x)。这个缩放保留了 kappa^2，而不是无频率因子或 kappa^4。

## 3. 所需 Bessel 上界及来源

对所有 t>0，使用下列较松的界：

\[
I_1(t)\le2t\quad(0<t\le1),\qquad
I_1(t)\le e^t/\sqrt t\quad(t\ge1),
\]
\[
K_1(t)\le1/t\quad(t>0),\qquad
K_1(t)\le3e^{-t}/\sqrt t\quad(t\ge1).
\tag{4}
\]

这些不是数值拟合。由 [DLMF 10.32.2](https://dlmf.nist.gov/10.32#E2)，
I1(t)=(t/pi) integral_{-1}^1 exp(t q) sqrt(1-q^2) dq。
直接去掉指数中的 q 得 I1(t)<=t exp(t)/2，在 t<=1 时小于 2t。另取 v=1-q，使用 sqrt(1-q^2)<=sqrt(2v)，将积分区间扩大到正半轴，得到更强的 I1(t)<=exp(t)/sqrt(2 pi t)，故第二条成立。

由 [DLMF 10.32.9](https://dlmf.nist.gov/10.32#E9)，
K1(t)=integral_0^infinity exp(-t cosh a) cosh a da。置 q=sinh a，得到 integral exp(-t sqrt(1+q^2)) dq <=1/t。

最后由 [DLMF 10.32.8](https://dlmf.nist.gov/10.32#E8)，
K1(t)=t integral_1^infinity exp(-t q) sqrt(q^2-1) dq。置 v=q-1，用 sqrt(v^2+2v)<=v+sqrt(2v)，得

\[
K_1(t)\le e^{-t}\left(t^{-1}+\sqrt{\pi/2}\,t^{-1/2}\right)
\le3e^{-t}/\sqrt t\quad(t\ge1).
\]

其余只需非负函数比较与初等指数积分。

## 4. 近轴区 0<x<=1

将 (4) 代入 (3)：

\[
F_-(x)\le x^{-4}\int_0^x4y^5\,dy=\tfrac23x^2.
\]

另一方面，I1(x)^2/x^2<=4，故

\[
F_+(x)\le4\left(\int_x^1y\,dy+9\int_1^\infty y^2e^{-2y}\,dy\right)
\le4(\tfrac12+\tfrac94)=11.
\]

这里使用 integral_0^infinity y^2 exp(-2y) dy=1/4。因此 F(x)<=35/3<24，近轴没有额外对数损失。

## 5. 远轴区 x>=1

分割第一个积分于 y=1，得到

\[
F_-(x)\le\frac{9e^{-2x}}{x^3}
\left(\tfrac23+\int_1^x y^2e^{2y}\,dy\right)
\le\frac{6e^{-2x}}{x^3}+\frac{9}{2x}
\le\frac{21}{2x}.
\]

其中将积分中的 y^2 用 x^2 控制即可。第二项利用精确尾积分：

\[
F_+(x)\le\frac{e^{2x}}{x^3}9\int_x^\infty y^2e^{-2y}\,dy
=9\left(\frac1{2x}+\frac1{2x^2}+\frac1{4x^3}\right)
\le\frac{45}{4x}.
\]

从而 F(x)<=87/(4x)<24/x。两区合并，再对 (2) 作 L2(s ds) Cauchy–Schwarz，即证 (1)。这些界覆盖所有 x>0，不依赖有限采样。

## 6. 返回实际乘积消费者

固定一个允许作以下运算的时间：轴向 Fourier 变换为单位化变换，Omega 的相关切片平方可积，U 的逆算子确为上述正则衰减分支；各函数可测，非负积分可用 Tonelli。对光滑衰减场可直接使用；延拓到更弱解类仍需相应函数空间论证。

椭圆关系给出 U_z 的 Fourier 变换为 k^2(k^2-A_r)^(-1) Omega_hat。由 |u_theta|<=W(r)/r、Plancherel、(1) 及 Tonelli，

\[
\begin{aligned}
Q_R
&\le\int_0^R\frac{W(r)^2}{r}\int_{\mathbb R}|\widehat{U_z}(r,k)|^2\,dk\,dr\\
&\le24\int_{\mathbb R} k^2
\left[\int_0^R W(r)^2\min\{1,(|k|r)^{-1}\}\frac{dr}{r}\right]
\|\widehat\Omega(\cdot,k)\|_{L^2(s\,ds)}^2\,dk
=24M_R.
\end{aligned}
\tag{5}
\]

零频为实轴积分的零测集；非零频率的一致估计涵盖任意趋零的频率。不能用这一事实授权离散零模或别的空间边界条件。若 M_R 无穷，(5) 只是一条扩展非负积分意义下的界，不给出有限支付。

最后仅有单向充分路线 |T_R_z|<=||J_r||_2 sqrt(Q_R)<=sqrt(24)||J_r||_2 sqrt(M_R)。反向控制、带符号抵消的恢复、SCC 等价或原冻结消费者已完成均不由此推出。

## 7. 实际运行、测试与剩余债务

固定脚本 examples/ns_radial_audit.py 执行真实 Lean，并保存冻结源和公理输出。四个 Lean 子引理分别检查近区常数组合、远区常数组合、min 包络拼接、标量 Cauchy–Schwarz 组合；它们把 Bessel 积分上界作为已披露前提，**不等于形式化证明整个径向算子估计**。

数值诊断使用 mpmath，在 x=0.0001、0.01、0.1、1、3、10、100 检查 (3)，并在 x=1 用更高求积阶数复查。积分尾部截断在 x+40，另保存由 (4) 导出的尾部上界。这个上界只约束遗漏尾部；求积本身没有严格区间误差证书。

另外检查 Wronskian，并制造精确解 v=exp(-r^2)、h=(9-4r^2)exp(-r^2)、kappa=1，分别在 r=0.1、1、3 用 (2) 恢复 v。故意多加径向权重的版本必须被该检查检出。这是逆算子测试，不是假造 NS 时间演化或从数值采样证明普适结论。

结果保存于 artifacts/ns-radial-audit-v01，登记为未绑定候选；冻结核心、全部非候选表、当前消费者和研究分支历史均须保持不变。本轮是本地显式 AUDIT，没有声称执行了自动路由授权。实际验收编号及通过情况以该目录 report.json 为准。复现：在项目根目录用具备现有依赖的 Python 执行 `python -m examples.ns_radial_audit --out artifacts/ns-radial-audit-new-run`，输出目录须不存在。

剩余核心困难是对 M_R 对应的移动频带给出可吸收的联合耗散或独立时间预算；(5) 只是控制链中的一环。原消费者唯一精确绑定、逐时与累计验收、旋流衰减参数及各非线性项共享支付仍未解决。本轮不修改人选择的消费者，不按包络取代带符号交互，也不根据此路线剪枝历史。
