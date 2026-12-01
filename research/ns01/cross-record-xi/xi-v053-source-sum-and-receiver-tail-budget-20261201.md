# Ξ v0.53：源档求和、接收尾预算与保留轴向配对的上界

2026-12-01（Asia/Shanghai），NS-01。解析基准 main：913d036f2d1895fe2c6f935ec4507aa7326eb0ce。接续 [v0.51](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 与 [PR #144 的交接依赖复盘](global-handoff-dependency-review-20261201.md)。

整合基准f98942d84285e6279f969a2ae311040c17e8be9b，已读取并保留并发 [v0.52 出生尺度短滞后支付](xi-v052-source-scale-lag-near-axis-budget-20261201.md)及[前缀能量半径补充](../../brk/xi-handoff-admission-20261201/prefix-energy-envelope-20261201.md)。本稿编号接为v0.53；§6末将新上界接到v0.52已付部分的原补集。粗前缀半径不等于峰值尺度精度，原信息时点边界继续保留。

本轮完成一个有限解析推进：把上轮待控的源—接收档双和，转成原源临界耗散对实际接收质量尾的加权积分；另从原核估计导出保留轴向配对位置的上界。原全空间接收量、固定阈值、真实漂移、有符号消费者及固定J均保留。现有标量预算不足以自动闭合该上界，下面给出精确的预算序列诊断及其适用边界。没有证明首次奇异排除、一般延拓或原AH共同载体。

证据为手工解析、既有解析输入的定向核对与另写的有理/符号诊断；没有独立同行评审、原创性确认、新Lean验收或BRK根债结算。来源身份与接口现态见[证据绑定](xi-v053-source-sum-20261201/evidence-binding.json)，诊断见[源码](xi-v053-source-sum-20261201/exact-source-sum-checks.py)及[结果](xi-v053-source-sum-20261201/exact-source-sum-checks.json)。

## 1. 同一父历史与精确待控量

沿用 v0.50–0.51：黏性一、三维全空间、无外力、有限能量、严格轴对称强解，在正规前缀 a≤T<T* 上推导。F=uθ/r，Hq=(F²−q²)+，原固定阈值ℓ≥k>0，源为Gℓ=∂zHℓ；传播仍由同一实际子午漂移产生。物理测度为 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)。

\[
 D_c(t)=\int\{r^2|\nabla F|^2+F^2/2\}\,dr\,dz,\qquad
 P_c(a,T)=\int_a^T D_c(t)\,dt.
\]
\(D_{k/2}\) 和 \(P_{k/2}\) 是 [NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 的原超阈值临界量，仍有 \(0\le D_{k/2}\le D_c\)。物理耗散另记 \(D(s,t)=\int_s^t\|\nabla u(v)\|_2^2\,dv\)，不能与Pc互换。

固定整数J≥1，满足原 \(c_0J>\theta\)。运行峰值 \(m(t)\)、\(M_n=2^nm(a)\)、真实首达 \(t_n\)、半开档 \(\mathcal I_n(T)\) 全部沿用 v0.50。未达到的档端为T*，空档的量取0。定义
\[
\begin{split}
 P_n(T)&=\int_{\mathcal I_n(T)}D_c(t)\,dt,\qquad
 Q_j(T)=\int_{\mathcal I_j(T)}D_{k/2}(s)\,ds,\\
 N_k(t)&=\int rH_k(t)\,d\bar x,\qquad
 B_n(T)=\int_{\mathcal I_n(T)}N_k(t)\,dt,\\
 \mathfrak R_n(T)&=M_n^2 B_n(T)/P_n(T).
\end{split}
\]
若Pn=0，原约定取 \(\mathfrak R_n=0\)。这不丢掉非零接收量：Pn=0使F²在该时空档内对dr dz dt几乎处处为0，而0≤Hk≤F²，故Bn=0。因此所有档上都精确有 \(P_n\mathfrak R_n=M_n^2B_n\)。

Lj n与Aj仍为原(51.11)定义：
\[
\begin{split}
 L_{jn}&=\sqrt{\Delta}+\Delta^{1/4}D(t_j,b_{n,T})^{1/2},\quad
 \Delta=b_{n,T}-t_j,\ b_{n,T}=\min(T,t_{n+1}),\\
 A_j(L;T)&=\sup_{z_0}\int_{\mathcal I_j(T)}
           \int_{|z-z_0|\le L}|G_\ell(s)|\,d\bar x\,ds .
\end{split}
\]
只对非空活跃档使用Ljn。PR #144的非负充分上界是
\[
 S_J(T)=\sum_{n\ge J}P_n(T)\mathfrak R_n(T)
       \sum_{0\le j\le n-J}4^{-(n-j)}A_j(L_{jn};T),
 \qquad |A_J[c](a,T)|\le C_{51}S_J(T).
 \tag{53.1}
\]
这里 \(A_J[c]\) 是原幅值时间查询的有符号功，不是局部源强Aj。权0≤c≤1可依赖实际出生和接收参数，对出生和接收两个空间变量分别轴对称且可测；不对c做动力学微分。C51保留原核常数。

## 2. 原源预算足以支付单个源档的总变差

令 \(w=(|F|-k/2)_+\)。实际弱链式法则及ℓ≥k给
\[
 \|G_\ell(s)\|_{L^1(d\bar x)}
 \le4\int r\,w|w_z|\,dr\,dz
 \le2\sqrt2\,D_{k/2}(s).
\]
后一步用 \(r^2|w_z|^2+w^2/2\ge\sqrt2\,r w|w_z|\)。这就是NS-154 §6的原源变化界，阈值面不产生额外delta项。因此对任意L>0，
\[
 A_j(L;T)\le K_0Q_j(T),\qquad K_0=2\sqrt2.
 \tag{53.2}
\]
该式没有要求轴向支撑、源正号或峰值单位L有界。

实际物理源支付还可读到一层。[v0.47 (1.2)](xi-v047-axial-exterior-physical-budget-and-separated-records-20261130.md)的全空间版本，在真实峰值档加上固定 \(\gamma/(4M_j^2)\) 的过去缓冲后给
\[
 P_j(T)\le C_\gamma M_j d_j(T),\qquad
 A_j(L;T)\le C_\gamma' M_jd_j(T),
 \tag{53.3}
\]
其中dj是同一物理耗散在该缓冲档上的质量。取0<γ≤1，缓冲在原历史内，速度不超过2Mj。由(50.1)的真实倍增时间下界，可取固定整数Lγ，使该缓冲档包含于 \([t_{j-L_\gamma},t_{j+1}]\)；最初有限档用原0时刻截断。故
\[
 \sum_j d_j(T)\le C_\gamma''D(0,T_*),\qquad
 \sum_j \frac{A_j(L_j;T)}{M_j}<\infty
 \tag{53.4}
\]
对各档任取Lj仍成立。这里支付了有限重叠次数，没有取消Mj权重。式(53.2)与(53.3)是两种可用上界，不是把同一物理预算当成两份容量。

## 3. 双和中的峰值因子精确抵消

定义截断接收尾
\[
 \mathcal N_T(s)=
 \begin{cases}\int_s^T N_k(t)\,dt,&s<T,\\0,&s\ge T,\end{cases}
 \qquad
 \mathcal N(s)=\int_s^{T_*}N_k(t)\,dt.
\]
由真实物理能量与角向梯度，
\[
 \mathcal N(s)\le
 \sqrt{\,2E_0(T_*-s)D(s,T_*)\,}<\infty,\qquad
 \mathcal N(s)\to0,
 \tag{53.5}
\]
其中E0为原初始物理能量。证明是
\(N_k(t)\le\|u^\theta(t)\|_2\|F(t)\|_2\)，
\(\|u^\theta\|_2^2\le2E_0\)，
\(\int\|F\|_2^2\le D\)，再作时间Cauchy–Schwarz。

利用 \(4^{-(n-j)}=(M_j/M_n)^2\)，(53.1)先精确改写为
\[
 S_J(T)=\sum_{j\ge0}M_j^2
       \sum_{n\ge j+J}B_n(T)A_j(L_{jn};T).
\]
对固定正规T，达到的峰值档有限；一般非负延拓也可用Tonelli。再由(53.2)及半开档的分割，
\[
 \boxed{\quad
 S_J(T)\le K_0\sum_{j\ge0}Q_j(T)M_j^2
                  \mathcal N_T(t_{j+J}).
 \quad}
 \tag{53.6}
\]
这是本轮实际证明的源档求和界。没有假设接收者支撑在 \(r\le R/M_n\)，也没有把全空间 \(\mathfrak R_n\) 擅自换成常数。式(53.3)还给替代上界
\(S_J\le C_\gamma'\sum_j M_j^3d_j\,\mathcal N_T(t_{j+J})\)，有限物理耗散本身并不取消该峰值系数。

## 4. 一个明确的充分接收尾条件

以下只在假设首次不可续、因而m(T)→∞且Pc(a,T)→∞时讨论极限。每个固定有限峰值档都结束于正规时刻，Qj有限。

令
\[
 Z_n=M_n^2\mathcal N(t_n),\qquad
 \Lambda=\limsup_{n\to\infty}Z_n,\qquad
 \kappa_J=\limsup_{j\to\infty}M_j^2\mathcal N(t_{j+J}).
\]
由同一真实峰值序列精确有
\[
 \kappa_J=4^{-J}\Lambda.
\]
若κJ有限，给定δ>0，足够晚的j满足
\(M_j^2\mathcal N(t_{j+J})\le\kappa_J+\delta\)。
前面有限个源档的贡献至多
\[
 C_{J,\delta}
 =K_0\sum_{j<j_0}Q_j(T_*)M_j^2\mathcal N(t_{j+J})<\infty.
\]
对晚档用 \(\sum Q_j(T)\le P_c(a,T)\)，得到
\[
 S_J(T)\le C_{J,\delta}
       +K_0(\kappa_J+\delta)P_c(a,T),\qquad
 \limsup_{T\uparrow T_*}\frac{S_J(T)}{P_c(a,T)}
 \le K_0\,4^{-J}\Lambda.
 \tag{53.7}
\]
所以对一个已固定J，只要
\(C_{51}K_0\kappa_J<1/24\)，即可选δ保留严格余量，得到原
\(C_{51}S_J(T)\le P_c(a,T)/24+C_J\)。
若另能证明Λ<∞，则可以在取T↑T*之前选择一次足够大的固定J，同时满足原 \(c_0J>\theta\) 和耗散龄裁剪系数条件。对已经固定的J，Λ有限本身不等于上述小系数已经成立；增大J要重新绑定对应的幅值查询与CJ。

Λ的有限性是一个新的充分前件，本轮没有从NS方程证明它。由(53.5)只能得到
\[
 Z_n\le M_n^2
       \sqrt{\,2E_0(T_*-t_n)D(t_n,T_*)\,},
\]
右侧不因物理尾趋零而自动有界。不能将(53.7)写成无条件闭合。

## 5. 现有标量预算的范围：一个可精确复算的诊断

本节是非负预算序列，不是速度场、NS解或NS反例。它只否定从以下列出的数值约束直接推出SJ小性的逻辑。

取
\[
 M_n=2^n,\quad \tau_n=4^{-n},\quad d_n=4\,2^{-n},
 \quad P_n=Q_n=1,\quad B_n=(n+1)4^{-n},
 \quad A_j(L_{jn})=1 .
 \tag{53.8}
\]
可令 \(t_n=a+\sum_{p<n}\tau_p\)，则有限终时为a+4/3。具有：
\[
 \sum d_n=8,\quad P_n\le M_nd_n=4,\quad
 \sum A_j/M_j=2,\quad B_n^2\le\tau_nd_n.
\]
最后一式甚至满足旋流物理L²上界取1时的接收质量Cauchy约束，因为 \((n+1)^2\le4\,2^n\)。真实能量预算的数值上界可取E0=16，足以容纳该耗散总量。阶段时长也满足倍增尺度下界；\(\log M_n=n\log2\le n=\sum_{p<n}P_p\)。阶段间可作连续峰值插值，但仍不声称实现了NS动力学。

即使按原长度公式取
\(\Delta_{jn}=\sum_{p=j}^n\tau_p\)、\(D_{jn}=\sum_{p=j}^nd_p\)，仍有
\[
 M_j^2\Delta_{jn}\le4/3,\qquad
 M_j^4\Delta_{jn}D_{jn}^2\le256/3.
\]
因此峰值单位的Ljn一致有界，局部源量也恒为1。然而
\[
 \mathfrak R_n=n+1,\qquad
 M_n^2\sum_{m\ge n}B_m=\frac43n+\frac{16}{9}\to\infty,
\]
且对每个固定J，
\[
 S_J^{(N)}
 =\sum_{n=J}^N(n+1)\sum_{q=J}^n4^{-q}
 \ge\frac{4^{-J}}2\{(N+1)(N+2)-J(J+1)\}.
 \tag{53.9}
\]
除以 \(\sum_{n=0}^NP_n=N+1\) 后趋无穷。任意固定的加性CJ不能改变这一点。

这说明有限物理总量、源档有限重叠、对数峰值控制、局部源量有界及峰值单位轴向宽度有界，作为这些单独标量信息，仍未支付全空间接收因子。它没有核对真实NS源与接收者之间的全部关系，不能据此宣布原SJ目标为假、实际首次奇异存在，或整个有符号路线不可能。

## 6. 保留源与接收者轴向对应的另一条上界

式(53.6)把局部源量放大到全源量，可能丢失有用的几何。为保留它，定义真实轴向正测度
\[
\begin{split}
 g_j^T(dz)&=\left[\int_{\mathcal I_j(T)}
                    \int_0^\infty |G_\ell(s,r,z)|r\,dr\,ds\right]dz,\\
 \nu_n^T(d\zeta)&=\left[\int_{\mathcal I_n(T)}
                    \int_0^\infty r^2H_k(t,r,\zeta)\,dr\,dt\right]d\zeta,\\
 K_L(x)&=(1+|x|/L)^{-2}.
\end{split}
\]
两者来自同一父历史，质量分别至多K0Qj和Bn；没有新接收支撑假设。令
\[
 \mathcal B_J(T)=\sum_{n\ge J}\sum_{0\le j\le n-J}
 M_j^2\iint K_{L_{jn}}(z-\zeta)\,g_j^T(dz)\nu_n^T(d\zeta).
 \tag{53.10}
\]

**从原核到轴向质量卷积。** 固定s<t及离轴出生点x，记d=t−s，
\(L=\sqrt d+d^{1/4}D(s,t)^{1/2}\)。将接收终端依
\(|z_y-z_x|\le L\) 与 \(2^{m-1}L<|z_y-z_x|\le2^mL\) 作不交分割。
令Cker同时控制原(51.8)的时间界和分离界。第m≥1片质量Nm给
\[
 |p_m(s,x)|\le\frac{C_{\rm ker}N_m}{d}
      \{2^{-2(m-1)}+2^{-4(m-1)}\}.
\]
此用L²≥d和L⁴≥dD²。该片上 \(K_L\ge(1+2^m)^{-2}\)；令 \(q=2^{-m}\le1/2\)，两系数的比值为 \((4+16q^2)(1+q)^2\le18\)。中间片的常数至多4。因此对原任意非负终端φ，
\[
 |p_{t,\varphi}(s,x)|\le
 \frac{20C_{\rm ker}}{t-s}
   \int K_L(z_x-z_y)\,r_y\varphi(y)\,d\bar y .
 \tag{53.11}
\]
先对有限片成立，再用原质量界使余片质量趋零；不需要热核的额外Gaussian空间估计。

为保留原查询的实际补集，另定义未折叠时间及权重的正量
\[
\begin{split}
 \mathcal B_J[c](T)=\sum_{n\ge J}\sum_{0\le j\le n-J}M_j^2
 \int_{\mathcal I_j(T)}\!\int_{\mathcal I_n(T)}
 \mathbf1_{\mathcal E_{\rm amp}^{(J)}}(s,t)
 \iint K_{L_{jn}}(z_x-z_y)c(s,t,x,y)
 |G_\ell(s,x)|\,r_yH_k(t,y)\,d\bar y\,d\bar x\,dt\,ds.
\end{split}
\]
它仍保留原固定滞后等时间条件，不是把每个档对全部判作活跃。对原权c，固定出生参数后终端为cHk；(53.11)的右侧也保留该c。在活跃幅值配对上，(50.1)给
\((t-s)^{-1}\le4M_j^2/c_0\)，且 \(L\le L_{jn}\)。
积分后得到
\[
 \boxed{\quad |A_J[c](a,T)|\le C_{\rm pair}\mathcal B_J[c](T)
       \le C_{\rm pair}\mathcal B_J(T),
 \qquad C_{\rm pair}=80C_{\rm ker}/c_0.\quad}
 \tag{53.12}
\]
这个常数仅按既有核和倍增时间常数声明，不取为1。权c只在查询中出现，没有导数或交换子被省略。

**与旧上界的关系。** 对固定接收位置ζ，将源轴按长度2L、中心ζ+2mL分割。每段的gj质量至多Aj(L;T)；m≠0时核至多 \((2|m|)^{-2}\)。由
\(1+2\sum_{m\ge1}(2m)^{-2}\le2\)，得
\[
 \mathcal B_J(T)\le2S_J(T),\qquad
 \mathcal B_J(T)\le K_0\sum_jQ_j(T)M_j^2\mathcal N_T(t_{j+J}).
 \tag{53.13}
\]
第一式表示旧局部上界仍能支付此新量；反向不成立。举两个单位点质量、间距D的纯测度例，旧局部源上确界乘接收总量为1，新卷积仅为 \((1+D/L)^{-2}\)。这也是测度诊断，不是新的NS轨道构造。

(53.12)保留了轴向相对位置、原时间子查询和全空间接收者，但仍取了源的绝对值，没有支付真正的有符号抵消。不能将SJ的预算序列诊断移作这个更精细上界失败的证明。

**与并发v0.52一次拼接。** 取其全空间(52.A)的短滞后掩码χ52；γ、K及J在取极限前固定，令该部分的绝对费用至多Pc/48。保留PR #144的轴向读取权 \(c_{\rm ax}\)，令
\[
 c_{\rm paid}=c_{\rm ax}\chi_{52},\qquad
 c_{\rm rem}=c_{\rm ax}(1-\chi_{52}).
\]
两权相加恰为原轴向读取，功按线性精确相加，不重复收费。v0.52支付第一项；只要下一步证明
\[
 C_{\rm pair}\mathcal B_J[c_{\rm rem}](T)
       \le P_c(a,T)/48+C_J,
 \tag{53.14}
\]
即得原(R4)的 \(A_J[c_{\rm ax}]\le P_c/24+C_J'\)。再用PR #144已列的耗散龄与轴向裁剪误差共Pc/24，才到原远出生查询的Pc/12目标。式(53.14)仍未证明；v0.52的已付估计不能直接从正量SJ中相减，因为那是有符号功的子查询支付。这里先对实际功作互补分割，再只用正核上界控制补集。

## 7. 符号、尺度、阈值及接口自审

- Gℓ仍为实际∂zHℓ，源变差界只在取绝对值后使用，不把源看作正功。接收密度rHk在dbar x下的轴向质量确为∫r²Hk dr；没有漏一个r。
- 原零Pn约定先证明Bn=0再作峰值抵消；有限正规前缀只有有限活跃档，求和交换没有未经支付的条件收敛。
- NS缩放下Gℓ乘λ⁵，时空源变差、Qj、Pn及SJ均不变；Nk瞬时不变，Bn和接收时间尾乘λ⁻²，Mj乘λ，因此Zn与(53.6)量纲一致。阈值k、ℓ按原λ²规则传递。
- J、k、ℓ、η、θ、τ0先固定，再取极限；没有引入无界移动阈值。接收尾可以用于离线解析，不声称出生时已知。
- (53.7)中的Λ有限及小系数为充分前件，本轮未付；预算序列只核所列数值约束，不具备速度场、方程、源—接收共同载体或原first-hit证书。
- (53.11)用原可测轴对称终端和固定出生参数；没有从有符号功的上界作空间单调推断，也没有对c做PDE微分。
- (53.2)丢弃轴向几何，(53.10)保留它；两者仍可能比真实有符号功大。现有失败信息不删除符号抵消路线。
- 本轮诊断的首次运行有两处用例总数写错，已按实际循环范围修正；求和恒等式和预算公式没有因此改动。18项精确检查及146/564/128组所列诊断全部通过，有限检查不代替上述一般证明。

## 8. 定向文献、现态及下一有限项

[KNSS §4、命题4.1](https://arxiv.org/html/0709.3599v1)提供有界mild解的局部构造与平滑背景；本轮仍沿用v0.50已经固定的倍增时间常数，没有重新认证其全部解析链。[Chen–Fang–Zhang，定理1.1及Remark1.3](https://arxiv.org/html/1505.00905v1)给带权旋流的Prodi–Serrin条件，其中相应指数范围和临界端点的小性不能删去。本文的固定阈值、未来时间质量尾及同父档求和，不因形式相近就等同于该定理的前件。没有确认原创性或做穷尽文献检索。

BRK当前根契约仍是规范化周期光滑瞬时场；完整原NS历史未导入，五项根义务未单独认证，consumers/payments/verified_results为空。其有限账本预算不代替这里的原Pc与物理测度。旧NS-127政策身份、Gaussian失败及后续局部接受保持；本轮未提交Lean，也未修改既有形式收据、静态论文三类minimax或其量词、非统一能量边界。

下一有限项以同一个实际接收者 \(H_k(t)\) 为入口，在v0.52已付部分的原补集上，优先检验(53.14)的Pc/48+CJ上界。可利用(53.6)的峰值单位接收尾作充分条件，但不能仅证明物理尾趋零后宣布Zn有界。优先保留原位置配对，追踪哪些源档和接收区域使乘积变大；若用接收者局部能量，必须保留真实漂移、阈值链式法则及新增通量。与v0.52的一次支付合起来才是原Pc/24+CJ累计目标；否则交回在同一实际合同内精确未付的项。

即使这个支路达到原门槛，仍须将幅值筛选之外的配对、原E*必要正份额及首达共同载体接回，才能讨论首次不可续排除。AH/Hall与直接延拓两个出口均保留。

