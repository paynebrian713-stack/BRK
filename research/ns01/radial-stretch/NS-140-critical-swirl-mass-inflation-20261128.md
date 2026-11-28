# NS-140：真实净临界质量膨胀及其局部集中分离

研究日期 2026-11-28。数学来源 main 2c4c1d77c5739bc1b60b91b2ef5c28f9e73d9862，归档基准 20f1a93be1d78426172c53c6fc370a77390484c3。接续 [NS-139](NS-139-strong-compression-complete-event-20261128.md)（blob 036604730dcba8a52cef46709471ca5079cb86a5）、[NS-137](NS-137-receiver-succession-net-compression-20261128.md)、[NS-135](NS-135-heat-memory-dissipation-budget-20261128.md)。本轮只检查真正质量增量，不再调整部分补偿系数。证据：解析证明，依赖前序解析 Hill 逼近、标准光滑 Euler/NS 有限时稳定性和相对小旋流整体适定性；未新增 Lean/数值运行、独立同行核验或穷尽新颖性检索。 

## 1. 对象与结论

真实三维全空间无外力轴对称 NS，固定 nu>0，f=u^theta，F=f/r，U=u^r/r，Gamma=rf。N=∫f²drdz（完整物理加权范数平方除以2π），D_c=∫(|grad f|²+f²/(2r²))drdz=∫(r²|grad F|²+F²/2)drdz，P=-∫Uf²drdz。N'+2nu D_c=3P，S=∫P/N，D_log=nu∫D_c/N；真实全部扣除后的净量 log(N(t)/N(0))=3S-2D_log。物理 E=||u||²_L²(R³)/2。轴正则、足够空间衰减、积分合法。

**定理140（待独立审查的解析证明）**：给定任意 E,nu,T,N0,K,eta,ell>0，存在光滑紧支撑散度零轴对称初值及真实光滑解于[0,T]，存在 t*∈(0,T)，满足 E(0)=E、N(0)=N0、N(t*)>K，sup_[0,t*]||Gamma||∞<eta，sup_[0,t*]||f||_L³(R³)<eta，nu∫_0^t* D_c<eta，且
sup_(0≤t≤t*,z0∈R) ∫_(|z-z0|≤ell)∫_0^∞f² drdz < eta。
物理基本能量等式成立。实际上 Gamma 小性由最大值原理保持在整个正规区间。t* 可要求任意小。其余小性仅陈述到 t*，不声称临界耗散在全部[0,T]都小。可取非负非零旋流。不同目标 K 的见证初值不同，不是同一解无限增长或 first-singular 反例。ell 为预指定物理尺度；窗口界同样涵盖更小宽度，未证明所有空间尺度的源绑定。未统一限制初始子午流临界范数、支撑直径、涡量及高阶范数。

## 2. 单事件的实际质量放大

NS-139 §3 的指定局部应变 B=(-y,2z)、扩散1、Gaussian 解 n/n0=(R0/R)^(5/2)(Q0/Q)^(1/2)。任意有限 tau≥1，R0=e^(2tau)/2、Q0=1/4，R(t)=1/2+(R0-1/2)e^-2t，Q(t)=(Q0+1/4)e^4t-1/4。R(tau)≤1、Q(tau)≤e^(4tau)/2，因此 n(tau)/n0≥e^(3tau)/8。该式不是同一固定初值任意时间的增长；每次先选 tau。由 NS-139 的光滑 Euler、正黏性与移动扩散坐标恢复，在终端时刻先取 away-axis 紧集使其质量有严格余量，再用自然五维 C_tL² 收敛（r²与r³在该紧集可比），恢复真实被动旋流的终端质量放大。无须恢复全空间奇异加权范数的一致收敛。

### 更强的低耗散事件（本轮主要使用）

任意 A>1、delta>0，存在固定 nu 的实际全局无旋流背景及实际被动旋流，某个有限终端 sigma 使
n(sigma)>A n(0)，nu∫_0^sigma d<delta n(0)，
其中 n,d 对应 N,D_c 的被动版本。

证明：先取有限 tau 使 e^(3tau/2)>2A。调用 NS-139 §4.1—4.2：Hill 显式流函数、光滑相对涡量逼近、L²相对能量与统一速度模量、流映射/内部无旋无散调和梯度恢复、流函数大半径截断。该链得到真正 C_c^∞ 物理速度初值的光滑无旋流 Euler v^E，及一条轴线轨道沿[0,tau]有 |U_E+1|<1/4。注意不使用涡量间断界面上的梯度。固定 v^E 后，U_E 光滑轴正则延拓；由紧时间物质流映射连续性，存在轨道起点的一个小轴对称开邻域，使其所有物质轨道在[0,tau]都满足 U_E≤-1/2。取非负非零轴正则 F_p(0)∈C_c^∞ 支撑在此邻域，w_0=rF_p(0)e_theta 光滑紧支撑。实际被动 Euler 方程 F_t+b_E·grad F=-2U_E F，支撑沿物质映射，临界 n_E'=-3∫U_E F²r²≥3n_E/2，因此 n_E(tau)≥e^(3tau/2)n0。此处无黏性方程是真实背景上线性化旋流，不是把指定漂移冒充 NS。

固定该光滑 Euler 与 w_0 后取 mu>0→0，同初值 v^mu 为全局无旋流 NS，标准高阶差分能量给 v^mu→v^E 于固定区间 C_t H^(k+1)。实际被动旋流 w^mu=f_p^mu e_theta 满足
w_t-mu Delta w+P_Leray[(v^mu·grad)w+(w·grad)v^mu]=0。
纯旋流线性子空间不变，等价 F 方程 F_t+b·grad F=mu L5 F-2UF。对 w^mu-w^E 的差分，强迫为 mu Delta w^E 减去两个背景差的线性交互；H^k 能量最高阶输运由 div v=0 消去，标准 Sobolev 交换子/乘积界依赖统一背景高阶界，黏性非正。不以 1/mu 吸收。故 C_t H^k 强收敛，可取 k≥4。w^E 在紧时间高阶光滑，初始支撑紧。临界 n 对物理 H¹ 连续；对轴对称向量旋流，
∫f²drdz ≤ (∫f² r drdz)^(1/2)(∫f²/r drdz)^(1/2)，后一因子由角向导数控制。
D_c 的平方根对物理 H³ 连续：r≥1 用物理 H¹；r<1 在固定角射线用 H²(R²_xy;L²_z)→L∞(R²_xy;L²_z) 控制 f_r,f_z 及 f/r=∫_0^1f_r(sr,z)ds。由此 n^mu(tau)→n_E(tau)，sup_[0,tau]d^mu 有限且 mu∫d^mu→0。选择足够小有限 mu 使两个严格目标成立。
恢复给定 nu：c=nu/mu，v^nu(t,x)=c v^mu(ct,x)，w_p^nu(t,x)=w_p^mu(ct,x)，sigma=tau/c；代入给真实无旋流 NS 与被动方程，n0 不变，nu∫_0^sigma d^nu=mu∫_0^tau d^mu。先固定全部 Euler 数据与有限 tau 后选 mu；未交换极限。结论是暂态实际质量放大与任意小相对于初始质量的绝对黏性积分可并存，不声称完整衰减后的总耗散也小。与 NS-139 完整强事件不矛盾。

## 3. 真实非线性单块及有限复制的绝对膨胀

固定第2节基础背景 v 与 w_p、sigma。选 A>max(1,2K/N0)，delta=eta/(4N0)。实际带旋流初值 u^eps(0)=v(0)+eps w_p(0)，有限时强解连续依赖/线性化给 u^eps=v+eps w_p+O(eps²) 于 C([0,sigma];H^k)，k≥4，常数仅依赖固定基础事件。线性化的二阶余项由扰动平方强迫和高阶差分能量控制。故 f^eps/eps→f_p 于临界加权 L²、D_c 的平方根范数及物理 L³，时间一致；N^eps/eps²→n，D_c^eps/eps²→d，sup ||f^eps||₃≤C eps，sup N^eps≤C eps²。固定基础无旋流光滑紧支撑初值的小旋流扰动可选为全局光滑，调用相对小旋流已有定理：JDE 314 (2022) 287–315，DOI 10.1016/j.jde.2022.01.011，Thm.1.1（omega^theta_0∈L^(3/2) 固定，r^-1/2 f_0 与 f_0 L³ 随 eps→0，固定背景常数允许很大；一般 nu 可作幅度/时间换算）。这只保证单块，不假设任意多块总初值满足同一小性。也可从固定无旋流背景大时间变成小数据并用有限时稳定性得到该单块全局性。

令 eps_m=sqrt(N0/(m n0))，复制同一个块 m 次。实际单块 N^eps(0)=eps² n0；mN^eps_m(sigma)→N0 n(sigma)/n0>2K，m nu∫_0^sigma D_c^eps_m→N0 nu∫d/n0<eta/4。m^(1/3) sup||f^eps_m||₃≤C sqrt(N0/n0)m^-1/6→0，单块临界质量 sup N^eps_m=O(1/m)，初始 ||Gamma||∞=eps_m||r f_p0||∞→0。所有严格余量先在有限 m 固定。每个初值可取非负旋流。 

共同 NS 缩放 λ：uλ(t,x)=λu(λ²t,λx)。N、L³、Gamma 不变（相应时间），D_cλ=λ²D_c(λ²t)，故 nu∫至 sigma/λ² 不变；物理初始能量按 λ^-1。固定有限 m 后选 λ 充分大使 mE(u^eps_m(0))/λ<E/2 且 t*=sigma/λ²∈(0,T)（可任意小）。固定 λ 后添加无旋流光滑紧支撑初值储备块，其能量精确为 E-mE_block。储备块为真实无旋流全局解。单块全局性仅用于使每个固定缩放块在整个[0,T]正规，所有稳定性常数可依赖固定 m、λ、T、各初值，不要求同时极限。

沿共同轴把各块和储备平移到中心 jL。初值紧支撑互不相交时，物理 E(0)=E、N(0)=m eps_m² n0=N0 精确。真实解与近似和的恢复：NS-136/137 的固定有限剖面论证，交叉非线性误差在 C_tH^k→0，由各固定剖面紧时间 H^(k+1) 像的有限紧支撑逼近、平移分离及 Leray 投影有界性得到。标准高阶差分能量连续性闭合给真实带旋流解在整个[0,T]存在，且 C_tH^k 差→0。此步不能直接把和称为 NS 解。N,D_c、L³ 的分离恢复：在固定有限剖面的相应加权 L²（含 D_c 的 f_r,f_z,f/r）及物理 L³ 中以紧时间像统一逼近紧支撑函数，远平移使加权平方内积趋零、L³ 三次方积分趋向单块和。真实解的差由§2 连续性控制，故 N(t*)>K、nu∫_0^t*D_c<eta、sup||f||₃<eta 严格恢复。初始 Gamma 最大值因支撑不交取单块最大值，正规 NS 的环量最大值原理保持小性。物理能量等式给总耗散≤E。

## 4. 局部质量加强及热反馈边界

固定任意 ell>0。预先选 m 足够大使单块 sup_[0,sigma] N^eps_m < eta/4。共同缩放保持这一界。固定 m,λ 后选 L>4ell；任意 slab |z-z0|≤ell 至多靠近一个中心（例如距离 slab <L/4）；其余块都在其各自 |z-z_j|≥L/4 的尾部。各固定块紧时间 L²(dr dz) 像有一致轴向尾部，有限尾部和及真实解差可任意小。用三角不等式于局部 L²，得 sup N_ell<eta。储备块无旋流。没有对整个空间支撑大小设上界，不声称任意多强结构能在同一个局部 parabolic carrier 中达到同样性质。NS-139 只排除完整衰减快块的终端净收益，本轮是同步暂态放大，不是该类接替。

由 NS-135B，实际热源响应满足 ∫_0^t*||U_H||∞≤C_H/nu ∫D_c<C_H eta/nu²。真实 log(N/N0)=L_R-2D_log-3∫∫U_H dmu_F，故 L_R(t*)>log(K/N0)-3C_H eta/nu²。此处原子午背景/输运提供暂态放大，并未证实际旋流自生成子午反馈可无限自我再生。局部质量小的结果说明全局 N 膨胀不能自动作为一个局部奇异 carrier 的证据；也不单独构成新的正则性判据。

## 5. 证据和文献

实际 BRK 回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 roots open、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add verified-lemma/current=true，fingerprint 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；仅五项实际径向 L² 预算，不认证本稿。已回读 delta、trajectory、stagnation（旧周期分支软 churn）；related-debt 首次长 query 返回 invalid query，缩短为 critical swirl mass inflation 后无匹配；relation unknown、real dynamics/budget mapping not-established。无生产账本写入、无新增 Lean，成本未知。

本轮实际外部检索：
- Choi, Stability of Hill's spherical vortex, https://arxiv.org/abs/2011.06808 ，DOI 10.1002/cpa.22134，经典 Hill 无旋流有限能量背景；本文的光滑轴线梯度恢复来自 NS-139 解析证明，不以稳定性摘要代替。
- Solving the axisymmetric Navier-Stokes equations in critical spaces (I): The case with small swirl component, JDE 314 (2022), 287–315, https://doi.org/10.1016/j.jde.2022.01.011 ，检索返回 Thm.1.1 与 Remark 1.1，提供固定背景相对小旋流整体适定性及更强的单分量范数膨胀问题（含子午临界范数归一化）；直接 DOI 页面打开失败，使用实际检索文本。本文不统一控制子午临界范数。
- Tobias Barker and Ruilin Hu, Swirl ill-posedness for incompressible fluids in (sub)critical spaces, arXiv:2610.33973v1, 2026-10-25, https://arxiv.org/html/2610.33973v1 ，实际读取 §1、Thm.1.1 与 Remark §1.2.1。其 NS 定理是 scalar swirl 的 dot H^(1/2+eta) (eta∈[0,1/2]) 范数膨胀，指出 Gamma 最大值不膨胀；不自动给本文加权 N、固定 E、小 L³、局部质量及短时耗散同时条件。两者皆不证明一般小旋流全局正则性失败。未作全文证明比较或原创性认证。勿根据 arXiv 旧版/新版本混合摘要宣称已有 NS 总问题解决。

## 6. 裁定与下一项

绝对加权临界质量的暂态膨胀亦不能由固定基本能量、N0、小环量、短时小绝对临界耗散直接排除；本轮更强地与小旋流 L³、局部质量小并存。不再把全局 N 或其对数增长本身当作首次奇异性再生的充分证据。NS-141 只研究在同一个局部物质/抛物 carrier 内的绝对质量再生及其源生成子午反馈；优先给出局部化 N 余额的精确输运、扩散边界与压缩项，区分外部已有子午强应变和自生成反馈，并检查能否取得非循环的局部支付或明确障碍。局部窗口条件在真实解的统一续解效果仍开放；AH 源身份/窗口 Hall joint payment 未绑定。不由本稿关闭任何全局 NS、Gate P、Xi、Hall 或 BRK 根债务；保持 AH 主目标。NS-128—129 静态论文验收仍开放。
