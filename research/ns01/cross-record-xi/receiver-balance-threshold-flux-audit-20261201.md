# 实际接收者的阈值耗散、压缩余额与掩码通量审查

2026-12-01（Asia/Shanghai），NS-01。解析起点 main：758356fa3e8437c44b91118894f00a3926ff2ecf；整合基准：7d0171438ced0d250098f2e9bd95d68e210ea005。接续 [v0.53 §6](xi-v053-source-sum-and-receiver-tail-budget-20261201.md)，已读取并保留并发合入的 [v0.54](xi-v054-long-lag-signed-endpoints-transport-20261201.md)。本稿是接收者审查补充，不另占 Ξ 主轨版本。

整合时另核对 PR #149–151，保留界限论复盘、工作区恢复冻结和[稳定能力建设的两个定量检验](../../stability-capacity-construction-20261201.md)。后者的同父时间窗抽取不被本稿改成接收量被动衰减或因果交接结论；其指向 v0.54 有符号输运的下一项与本稿一致。

本轮从同一实际 NS 接收者方程证明一个加权余额，独立支付其中的固定阈值余项，并给出真实光滑有限能量 NS 局部解上接收量严格增长的见证。审查还指出：原可测补集掩码不能直接当作无通量的光滑测试函数；逐个归一化测试的物理支付不能在源档求和后无条件复用。原 \(C_{\rm pair}\mathcal B_J[c_{\rm rem}]\le P_c/48+C_J\) 仍未证明。

证据为本轮手工解析、另写的精确符号核算及来源对照，不是数值 NS 实验、独立同行评审、原创性确认或完整 Lean 认证。[核算源码](receiver-balance-audit-20261201/exact-receiver-checks.py)、[结果](receiver-balance-audit-20261201/exact-receiver-checks.json)、[来源绑定](receiver-balance-audit-20261201/evidence-binding.json)及[复核范围](receiver-balance-audit-20261201/review-verification.json)分别保存；符号检查不替代下列一般解析证明。

## 1. 同父对象、测度与仍开放的原目标

沿用 v0.49–54 与 [NS-154 §1](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)：黏性一、三维全空间、无外力、有限能量、严格轴对称强解。先在正规紧前缀 \([a,T]\subset[0,T_*)\) 推导；具有原轴正则、高阶 Sobolev 及合法积分衰减。令
\[
 f=u^\theta,quad F=f/r,quad U=b^r/r,quad
 H=H_k=(F^2-k^2)_+,\quad I=\mathbf1_{\{|F|>k\}},\quad k>0.
\]
阈值 \(0<k\le\ell\)、整数 \(J\)、已有各裁剪参数先固定，再取正规终点极限。\(dA=dr\,dz\)、\(d\bar x=dx/(2\pi)=r\,dA\)；以下物理范数均用 \(d\bar x\)。特别是
\[
 N_k(t)=\int rH\,d\bar x=\int r^2H\,dA,\quad
 D_c(t)=\int(r^2|\nabla F|^2+F^2/2)\,dA,\quad
 P_c(a,T)=\int_a^T D_c(t)\,dt.
\]
接收质量不是 \(\int H\,d\bar x\)。原物理预算是
\[
 E_0=\tfrac12\|u(0)\|_2^2,\quad
 D(a,T)=\int_a^T\|\nabla u\|_2^2\,dt\le E_0,\quad
 \|f(t)\|_2^2\le2E_0,\quad \int_a^T\|U\|_2^2\,dt\le D(a,T).
\tag{R.1}
\]
\(D\) 与 \(P_c\) 不互换。原 \(\mathcal B_J[c_{\rm rem}]\)、同父 \(G_\ell=\partial_zH_\ell\)、实际漂移及全空间接收者按 v0.53 原定义使用，不变成独立源—接收样本。v0.52 的短滞后功已付 \(P_c/48\)；本补充尚未支付其补集。

## 2. \(H_k\) 的二阶链式法则：必须保留正阈值测度

实际方程为
\[
 (\partial_t+b\cdot\nabla-L_5)F=-2UF,
 \qquad L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\tag{R.2}
\]
\(q\mapsto(q^2-k^2)_+\) 在 \(q=\pm k\) 连续而非 \(C^1\)。在 \(r>0\) 的时空分布意义下，存在非负局部 Radon 测度 \(\mu_k\)，使
\[
 (\partial_t+b\cdot\nabla-L_5)H
 =-4UF^2 I-2I|\nabla F|^2-\mu_k.
\tag{R.3}
\]
这里 \(\mu_k\) 采用 \(dt\,dr\,dz\) 的分布约定。证明：对 \(\rho_\epsilon(F^2-k^2)\) 使用光滑凸正部近似，可取 \(\rho_\epsilon'=0\) 于非正半轴、\(\rho_\epsilon'=1\) 于 \([\epsilon,\infty)\)。除 \(2\rho_\epsilon'|\nabla F|^2\) 外，扩散还产生非负项 \(\rho_\epsilon''|\nabla(F^2-k^2)|^2\)。局部取极限给 (R.3)，其余项由光滑性和一阶 Sobolev 链式法则收敛。正分布即局部 Radon 测度；不预设每个固定阈值都是正则值。

仅当所讨论的空间阈值面正则时，可将该测度写成
\[
 d\mu_k=2k|\nabla F|^2[\delta(F-k)+\delta(F+k)]\,dt.
\tag{R.4}
\]
任意固定 \(k\) 使用 (R.3)，不把 (R.4) 的光滑面公式无条件套入。两个阈值上的一阶导数跳跃都为 \(2k\)，故符号为正耗散。

**审查更正的范围。** NS-154 对其凸 \(C^1\) 匹配熵 \(\beta_k\) 的“无阈值原子”说明，不能迁移成 \(H_k\) 的二阶法则无测度；本稿明确补入这一项。v0.53 的源变差只用 \(\partial_zH_\ell=2F\mathbf1_{|F|>\ell}F_z\) 的一阶法则，原处不需要 delta，未被本项推翻。该空间扩散测度也不是正的时间 first-crossing 收费，不改变 v0.18 对匹配熵越阈收费的边界。

## 3. 实际加权接收余额与一次阈值支付

对光滑非负测试 \(\psi(t,r,z)\)，先取紧支撑或足够衰减并轴正则的情形。由不可压缩性及两次径向分部积分，
\[
 \operatorname{div}_{r,z}(r^2b)=r^2U,\qquad
 L_5^\dagger\psi=\psi_{rr}+r^{-1}\psi_r+\psi_{zz}-\psi/r^2
 \quad\text{相对于 }r^2dA.
\]
记 \(M_\psi(t)=\int r^2H(t)\psi(t)\,dA\)。对 \(a\le t_1<t_2\le T\)，精确有
\[
\begin{split}
 M_\psi(t_2)-M_\psi(t_1)
 &+2\int_{t_1}^{t_2}\!\int r^2\psi I|\nabla F|^2\,dA\,dt
 +\langle\mu_k,r^2\psi\mathbf1_{(t_1,t_2)}\rangle\\
 &=\int_{t_1}^{t_2}\!\int r^2H
   [\psi_t+b\cdot\nabla\psi+\psi_{rr}+r^{-1}\psi_r+\psi_{zz}
       -\psi/r^2-3U\psi],dA\,dt\\
 &\quad-4k^2\int_{t_1}^{t_2}\!\int r^2U I\psi\,dA\,dt.
\end{split}
\tag{R.5}
\]
可先按分布时间测试写出，再用接收质量的连续时间迹得到端点式；阈值测度的时间截断按此迹约定，或先对几乎处处端点写式再取极限。没有假定 \(\mu_k\) 一定具有时间密度。

系数 \(-3U\) 来自接收体积输运的 \(+UH\) 与材料压缩的 \(-4UF^2I\)；不能漏掉前者。轴边界是 \(r^2\psi H_r\)、\(r\psi H\)、\(r^2\psi_rH\) 的组合，在原轴正则下趋零。扩散的 \(-\psi/r^2\) 则留下真实正质量耗散。取轴及远场截断再传极限，\(\psi=1\) 给
\[
\begin{split}
 N_k(t_2)-N_k(t_1)+\int_{t_1}^{t_2}\!\int H\,dA\,dt
 +2\int_{t_1}^{t_2}\!\int r^2 I|\nabla F|^2\,dA\,dt
 +\mu_k[r^2\mathbf1_{(t_1,t_2)}]\\
 =-\int_{t_1}^{t_2}\!\int r^2U(3H+4k^2I)\,dA\,dt.
\end{split}
\tag{R.6}
\]
正规前缀的原衰减保证各项可传递；一般情形先保留截断通量，不把仅“光滑有限能量”当成所有加权积分自动合法。

对任意一个 \(0\le\psi\le1\)，利用高区 \(k\le|F|\) 及 (R.1)，
\[
\begin{split}
 4k^2\int_a^T\!\int r^2|U|I\psi\,dA\,dt
 &\le4k\int_a^T\!\int |U||f|\,d\bar x\,dt\\
 &\le4k\sqrt{2E_0(T-a)D(a,T)}.
\end{split}
\tag{R.7}
\]
固定 \(k,a,T_*<\infty\) 时该费用对正规终点一致有限。这里支付的只是 \(4k^2UI\psi\)，不是 \(-3UH\psi\)；也不是任意多个源档测试各付一遍后仍算“一份”预算。

## 4. 与原轴向配对核可比的光滑剖面

v0.53 用 \(K_L(z)=(1+|z|/L)^{-2}\)。它在零点有尖角，分布二阶导数为
\[
 K_L''=6L^{-2}(1+|z|/L)^{-4}-4L^{-1}\delta_0.
\]
若使用它做 PDE 测试，应保留该负测度或通过近似严谨取上界，不能只取经典部分。本稿改用固定 \(L>0,z_0\) 的光滑大剖面
\[
 \Phi(z)=\frac1{1+((z-z_0)/L)^2},\qquad
 K_L(z-z_0)\le\Phi(z)\le2K_L(z-z_0),\quad
 |\Phi_z|\le\Phi/L,\quad |\Phi_{zz}|\le2\Phi/L^2.
\tag{R.8}
\]
常数来自直接求导和 \(2|q|\le1+q^2\)。用 (R.5)、(R.7)，令 \(M_\Phi=\int r^2H\Phi\,dA\)，有
\[
\begin{split}
 M_\Phi(t_2)+\mathcal D_\Phi(t_1,t_2)
 &\le M_\Phi(t_1)
 +\int_{t_1}^{t_2}
 \left[2/L^2+\|b^z\|_\infty/L+3\|U^-\|_\infty\right]M_\Phi\,dt\\
 &\quad+4k\sqrt{2E_0(t_2-t_1)D(t_1,t_2)},
\end{split}
\tag{R.9}
\]
其中 \(\mathcal D_\Phi\) 包含 (R.5) 的两个正扩散项及 \(\int\Phi H\,dA\,dt\)。Gronwall 在每个正规前缀有效，但上述速度和应变系数没有被证明在 \(T_*\) 前统一可积或足够小；(R.9) 不推出峰值单位接收尾有界。

若移动中心或宽度，另有
\( |\Phi_t|\le(|z_0'|/L+2|L'|/L)\Phi\)；可将轴向通量写成 \((b^z-z_0')\Phi_z\)，但参考速度的选择本身不支付相对输运。将 \(K\) 换成 \(\Phi\) 给正上界，至多损失因子二，不能同时放宽原 \(P_c/48\) 门槛。

## 5. 一个真实正规 NS 接收量增长见证

固定 \(k,L>0\)，取 \(z_0=0\)、\(R=L/4\)、\(r_0=2R\)，并令
\[
 s=((r-r_0)^2+z^2)/R^2,\qquad
 F_0(r,z)=2k\eta(s),\quad
 \eta(s)=\begin{cases}\exp[-s/(1-s)],&0\le s<1,\\0,&s\ge1.\end{cases}
\]
这是离轴紧支撑的光滑剖面，零延拓后轴正则；\(F_0=k\) 对应 \(s=\log2/(1+\log2)\)，为正则紧水平面，且接收区非空、\(|z|<L/2\)。取光滑径向球截断 \(\chi\)，在整个 \(F_0\) 支撑的邻域等于一、在更大球外为零。设
\[
 y_0=\lambda z\chi(r^2+z^2),\quad
 b_0^r=-r\partial_z y_0,\quad b_0^z=2y_0+r\partial_r y_0,
 \qquad u_0=b_0+rF_0e_\theta.
\tag{R.10}
\]
\(u_0\) 是光滑紧支撑、轴对称无散、有限能量初值，环量有界。在整个活动接收区，
\(b_0=\lambda(-x_1,-x_2,2x_3)\)、\(U_0=-\lambda\)。这是完整 NS 的合法初值；由局部强解存在唯一性得到一条无外力的实际 NS 历史，不指定自由演化的控制场，也不要求远场截断在有限应变时间保持 affine。

对固定 \(F_0,k,L\)，(R.5) 在初时刻给
\[
 M_\Phi'(0)
 =\int r^2H_0(2\lambda z\Phi_z+3\lambda\Phi)\,dA
 +4\lambda k^2\int r^2I_0\Phi\,dA-C_{\rm diff},
\]
\[
 C_{\rm diff}=\int\Phi H_0\,dA
 +2\int r^2\Phi I_0|\nabla F_0|^2\,dA
 +\mu_{k,0}[r^2\Phi]-\int r^2H_0\Phi_{zz}\,dA\ge0.
\]
空间正则阈值面使 \(\mu_{k,0}\) 有限；这些项均与 \(\lambda\) 无关，且 \(\Phi_{zz}<0\) 于活动接收区。对 \(|z|\le L/2\)，\(2\lambda z\Phi_z\ge-(4/5)\lambda\Phi\)，因此
\[
 \boxed{\quad M_\Phi'(0)\ge(11/5)\lambda M_\Phi(0)-C_{\rm diff}>0\quad}
\tag{R.11}
\]
只需选一个充分大的有限 \(\lambda\)。正则水平面及强解光滑性保证上述初时导数；严格增长也可在充分小的正时间正规窗口内取得。另取具有常值开核的剖面时，可用核内 \(\nabla F=0\)、\(L_5F=0\) 直接交叉核对 \(F_t=2\lambda F\)，从而材料接收增长项是 \(4\lambda F^2\)，符号与 (R.11) 一致。本稿显式 bump 的临界点不自动满足 \(L_5F=0\)，不能仅由梯度为零删去扩散；主证明保留完整 \(C_{\rm diff}\)，不依赖这个简化。

此见证排除一般被动扩散或接收剖面单调衰减的用法。各 \(\lambda\) 的能量未统一，正规寿命可缩短；它不是首次奇异轨道，不反驳 v0.53 的 \(P_c/48+C_J\) 目标，也不取消 Pc 所付压缩功。局部 affine 初值的技术与 [v0.49 §5](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md) 相容；这里检查的是正向接收质量，那里检查的是反向速度伴随能量，不将二者混称同一命题。

## 6. 回到原补集：两个不能省略的组合义务

**原掩码的界面。** 对固定出生参数，若尝试用 \(\psi=c_{\rm rem}\Phi\) 测试 (R.5)，即使先假定 \(c\) 光滑，也必须保留
\[
 \Phi(c_t+b\cdot\nabla c+c_{rr}+r^{-1}c_r+c_{zz})+2c_z\Phi_z
\tag{R.12}
\]
以及原来的 \(c\Phi\) 压缩与质量项。实际掩码含时间／档位及空间裁剪，原契约只要求可测，不具有这些导数；合法平滑或分段处理需要界面费用及极限控制。取较大的光滑剖面可以避免直接微分原掩码，但会放弃部分已付区域的排除，不能把有符号短滞后支付从一个正核上界中相减。

**原源求和的预算。** 将原配对核换成 \(\Phi_{L_{jn},z_x}\) 后，非负的放大量可精确写成
\[
 \mathcal B_J^\Phi[c](T)=\int_a^T\!\int r_y^2H(t,y)W_T(t,y)\,dA_y\,dt,
\]
\[
 W_T(t,y)=\sum_{n\ge J}\sum_{j\le n-J}\mathbf1_{\mathcal I_n(T)}(t)M_j^2
 \int_{\mathcal I_j(T)}\!\int
 \mathbf1_{\mathcal E_{\rm amp}^{(J)}}(s,t)
 |G_\ell(s,x)|c(s,t,x,y)\Phi_{L_{jn},z_x}(z_y)\,d\bar x\,ds.
\tag{R.13}
\]
\(\mathcal B_J[c]\le\mathcal B_J^\Phi[c]\le2\mathcal B_J[c]\)。每个单独剖面不超过一，却不意味着实际总权 \(W_T\le1\)。即使每个单测试都满足 (R.7)，按 \(M_j^2|G_\ell|\) 求和后仍需支付真实总权或重叠次数，不能不计代价复用该常数。\(W_T\) 还依赖终点和档切分；(R.13) 是 Tonelli 重排，不声称它满足自主方程或有已知通量界。

最后，(R.2)–(R.7) 中的 \(U\) 是实际完整子午速度。不能替成源标签 \(U_{\rm rem}\)，再把 (R.1) 的物理总梯度平方预算原样赋给标签。原有符号源功和接收者的总压缩余额是不同消费者，连接它们仍须真实源—接收配对证明。

## 7. 审查结论、定向文献与下一有限任务

本轮独立检查了压缩系数 \(3,4k^2\)、阈值导数跳跃 \(2k\)、\(r^2dA\) 的伴随与轴边界、轴向光滑剖面的常数、真实无散初值及增长符号、固定阈值物理支付、移动掩码乘积式及源求和的重复支付风险。NS 缩放 \(u_\sigma=\sigma u(\sigma x,\sigma^2t)\) 下 \(F,k,U\) 乘 \(\sigma^2\)、\(L\) 乘 \(\sigma^{-1}\)，\(M_\Phi\) 不变，(R.5) 各时间积分与 (R.7) 均不变；没有改用统一能量的缩放族。

定向外部对照只承担两项输入：[Rencławowicz–Zajączkowski (2019)，(1.3)、(1.6) 和 (2.4)、(2.6)–(2.7)](https://link.springer.com/article/10.1007/s00021-019-0447-0)核对实际 \(F\) 方程、流函数符号及物理几何梯度；[Koch–Nadirashvili–Seregin–Šverák，§4、命题4.1](https://arxiv.org/html/0709.3599v1)核对光滑紧支撑无散初值的局部 mild 解与平滑背景。本稿加权阈值余额、固定剖面增长见证及掩码组合审查均以上述完整推导为依据，不声称这些文献已经证明原累计目标；未作穷尽新颖性检索。

BRK 根 head、契约和公开范围见来源绑定：仍为规范化周期光滑瞬时场，未导入这里的全 NS 历史；五项根义务未单独认证，consumers/payments/verified_results 为空。本轮没有新 Lean 提交，不修改旧 NS-127 政策身份、Gaussian 失败及后续局部接受收据，不改静态论文的三类 minimax、量词或非统一能量边界。

下一有限项保留 v0.54 (54.4) 的一次真实当前涡量扣除，对其相对轴向输运余项做同父有符号估计；若使用本稿接收余额，则必须在 (R.12) 的实际界面与 (R.13) 的总权下控制局部 \(-3UH\) 及轴向输运，不能再添加“接收尾有界”作为已付前件。成功标准仍是原固定 \(J\)、原全空间接收者上的累计小份额加 \(C_J\)；未达此标准就交回具体未付项。首次不可续排除、共同载体及 Hall／Ξ 两个出口继续开放。
