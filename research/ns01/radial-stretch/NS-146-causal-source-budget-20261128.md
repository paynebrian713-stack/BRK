# NS-146：近轴外源的因果预算、轴端存留与真实浓度代理障碍

日期：沿用径向 2026-11-28 序列。数学基准 main f4109bbd3c27ad4a0004aa01dfc655bd0fc1b434；写入基准 5f2ef0958ea234aff448e80b690dc771a38029c9（期间 PR #43 已合入 Ξ v0.9，NS-145 blob 未变）。直接源：[NS-145](NS-145-exterior-arrival-energy-20261128.md) blob ddc3f932f6f8b64876828ad4e60379c14a131bac，[NS-144](NS-144-conservative-vorticity-hardy-20261128.md) blob c65f4fb7e24aad85498216f8c8fa56ab6265b188。单一目标：查 145.10 的近轴邻接生成与远源实际到达的联合支付。结果为手工解析：正的真实同漂移传播、物理加权源预算、共同终端联合上界、径向轴端存留公式与一族真实短时间正规 NS 的浓度代理 no-go。未 Lean、未独立同行复核、未认证首创性；不更换原 q=2 接收者。

## 1. 对象、精确源分配与传播子

沿用145的真实光滑轴对称无外力全空间 NS 正规区间 [a,T]、nu>0、轴正则、衰减、高阶 Sobolev 及 Hodge/积分合法性。物理归一化测度 dbar x=dx/(2pi)=r dr dz（轴对称积分）。H={(r,z):r>0,z∈R} 的截面测度 dA=dr dz；f=u^theta，b 子午速度，eta=omega^theta，Omega=eta/r，U=b^r/r。E_a=||u(a)||_2²/2，Dphys(t)=nu∫_a^t||grad u||_2²（归一化物理范数），Dphys<=E_a。固定轴心球 B_R、chi=1 于 B_(R/2)、0 于 B_R^c，sigma²+chi²=1；beta=1 于 B_2R、0 于 B_3R^c，0<=beta<=1。近轴柱截断 p_c²+q_c²=1，q_c=0 于 r<=R/8、=1 于 r>=R/4；psi²+xi²=1 为145的轴心球分解。所有截断沿145选取光滑平方分割。

源权 w_n=sigma² p_c²=w_adj+w_rem，w_perp=sigma² q_c²。eta_n=eta_adj+eta_rem，eta_out=eta_perp+eta_n，eta=eta_old+eta_chi+eta_out。各生成标签零初始且同一真实 b；旧标签为截点真实初值的齐次演化。合并邻接/远源是对同一真实线性响应的加法，取消中间 psi²/xi² 切分导数，不表示所有记录都可去重。S_n=partial_z(w_n f²/r)。原局部 N_chi,D_chi,P_chi=nu∫D_chi、signed cutoff B_chi、145.8 的 A_R,K_R,p_*=nu²/(12sqrt3),ell_*=nu/72 全部保留。

令 T_b(t,s) 为半平面保守方程的实际齐次传播：
eta_t+div_2(b eta)=nu[partial_r(eta_r+eta/r)+eta_zz].
可对 C_c^∞(H) 数据以 Omega=eta/r 的五维抛物方程构造轴正则传播，正性由最大值原理；144A Kato 的轴端损失及大尺度截断给 L¹(dA) 收缩。按稠密性扩张至 L¹，正数据的局部收敛和质量收缩给初时强连续性；signed 数据分解。传播子组成律由唯一性给出；源分量 Duhamel 在该空间合法（144A的 source L¹，正规区间）。对 0<=beta<=1，
p_(beta,t)(s)=T_b(t,s)^* beta ∈L∞(H), 0<=p<=1. (146.1)
其内部反向方程 partial_s p+b·grad p+nu(Delta_2 p-r^-1 p_r)=0，终端 beta，轴端采用上述损失对应的吸收解释（终端 beta 可非零于轴，终端角不要求经典兼容）。以下证明以 L¹-L∞ 对偶为定义，不依赖在终端角的正则性或假设守恒质量=1。

文献定向核查 Gallay–Šverák, Remarks on the Cauchy problem for the axisymmetric Navier-Stokes equations, Confluentes Mathematici 7 (2015), DOI 10.5802/cml.25, https://cml.centre-mersenne.org/articles/10.5802/cml.25/，检索直接返回 §5 的(5.1)—(5.2)同漂移正负分量收缩；Nobili–Seis, Renormalization and energy conservation for axisymmetric fluid flows, https://doi.org/10.1007/s00208-020-02050-0 ，§4 保守方程及轴边界。均为经典机制，本文不主张传播子/对偶/Kato 本身新颖。

## 2. 定理146A：真实物理源测度及到达权重

定义 dmu_n(s,y)=r|S_n(s,y)| ds dA_y。因 0<=w_n<=1 且 r|partial_z w_n|<=C（partial_z sigma 支撑于 B_R，p_c 仅 r，径向尺度同 R），
r|S_n|<=2w_n|f f_z|+|partial_z w_n| f²
<=C r[(f_z)²+(f/r)²].
这两个平方都是物理梯度的一部分，故
mu_n([a,t]×H)<=C Dphys(t)/nu. (146.3)
设 m_n(t)=∫_a^t T_b(t,s)|S_n(s)| ds 非负，|eta_n|<=m_n；该包络使用原实际源的绝对值，不等于真实 signed 生成涡量。由对偶
∫ beta |eta_n(t)| dA <=∫_[a,t]×H (p_(beta,t)(s,y)/r) dmu_n. (146.4)
并可对 signed eta_n 保留无绝对值的精确配对 ∫beta eta_n=∫p S_n。145的浓度 L_R(t)=∫beta|eta_out| 满足
L_R(t)<=C Dphys(t)/(nu R)+∫(p/r)dmu_n.
近轴邻接和远源到达由同一生成权重估计，不再需要先分别控制 gross J_rem 或 P_adj；没有证明二者各自有界。物理 mu_n 已支付，关键损失是 p/r，而不是 p<=1。

## 3. 定理146B：有限共同终端的联合支付与历史限制

固定同一实际 b、源标签 eta_n，有限非负 beta_j，sum_j beta_j<=M（a.e.）。共同终端 t 的 p_j=T_b(t,s)^* beta_j 满足 sum p_j<=M。故
sum_j ∫beta_j|eta_n(t)| dA <= ∫ (sum_j p_j/r) dmu_n. (146.5)
如果接收者各自采用不同源权 w_j（同一实际 f、b、截点），只要 0<=w_j<=1、sup_j r|partial_z w_j|<=C，令共同物理测度 dmu_* = C r[(f_z)²+(f/r)²] ds dA，则 r|S_j| ds dA<=dmu_*，仍有 sum_j∫beta_j|eta_j(t)|<=∫(sum p_j/r)dmu_*。这不是把不同源标签认成同一物理 occurrence，也不证明对每个 j 的 actual payment sets；只是同一上界密度与共同终端的有界重叠。

不同终端 t_j 时只得到 sum_j∫ beta_j |eta_j(t_j)| <=∫ [sum_{j:s<t_j}p_(beta_j,t_j)(s,y)/r]dmu_*；不能由同一时刻空间重叠界控制该跨时刻 causal load。即使同一固定光滑漂移、beta 在某内部点为1，多个不同但任意接近的 t_j 的传播权重也可同时接近1（内部强连续性），故仅对每一终端独立的重叠上界不提供与观察次数无关的 load；这不是 actual first-singular occurrence 反例。共同终端结论不移作 Hall margin、无限历史非重复支付或同一源的多次 work 下界。

## 4. 定理146C：轴端存留的真实径向修正

对于无径向漂移的轴端质量存留测试，q_tau(r)=1-exp(-r²/(4nu tau))，tau>0。q_0(r)=1 对 r>0，q_tau(0)=0。直接导数：
partial_tau q=-(r²/(4nu tau²))exp(-r²/(4nu tau)),
q_r=(r/(2nu tau))exp(-r²/(4nu tau)),
nu(q_rr-r^-1 q_r)=partial_tau q.
q_tau/r<=1/(2sqrt(nu tau))，由 1-e^-x<=min(1,x)<=sqrt(x)；q_r>=0 且 ||q_r||∞<=C/sqrt(nu tau)。这是经典径向热算子的显式测试，不把 q 当实际 b 下的存留概率。

对 m_n 的实际保守方程，以 q_(t-s) 反向测试，终端质量为 M_n(t)=∫m_n(t)dA。由于 q=0 于轴且 q_r 有界（固定 tau>0），轴端通量项消失；先截于 s<=t-epsilon，以大尺度空间截断测试，最后令 epsilon→0。m_n 的 L¹ 连续性与 q_epsilon→1 支撑终端极限；正规区间 b 有界、sup M_n 有限、q_r 的 tau^-1/2 界可积，支配收敛合法。源 |S_n|可先光滑近似再用收缩传递。初值零。得到精确包络余额
M_n(t)=∫_a^t∫ q_(t-s)|S_n| dA ds +∫_a^t∫ b^r q'_(t-s) m_n dA ds. (146.6)
因 q_r>=0，
M_n(t)<=1/(2sqrt(nu))∫_a^t (t-s)^-1/2 dmu_n(s,H)+∫_a^t∫(b^r)_+ q'_(t-s)m_n. (146.7)
可用于∫beta|eta_n|，但没有控制其 sup。另将其对 t∈[a,T] 积分，Tonelli 给
∫_a^T M_n(t) dt <= sqrt((T-a)/nu) mu_n([a,T]×H)+∫_a^T∫(b^r)_+ partial_r Q_(T-s)(r) m_n dA ds,
Q_H(r)=∫_0^H q_tau(r)d tau。
第一项已由物理耗散支付，第二项是实际向外径向输运的包络占据修正，未支付；非负条件不声称在一般真实 b 下成立。即使无径向漂移，时间 L¹ 源预算不足以控制半阶卷积的 sup（可在长度epsilon的紧邻终端区间内把同一单位时间质量集中为epsilon^-1，卷积∼epsilon^-1/2）；时间平均也不能替代与 D_chi 同时配对的 work。此为核/输入模型障碍，不以指定源模型冒充真实 NS。下一节另给真实 NS 的浓度代理障碍。

## 5. 定理146D：真实 NS 的近场浓度代理 no-go（并非实际 work 反例）

固定 nu,R>0、任意 L_*>0、epsilon>0。存在光滑紧支撑纯旋流初值及其实际光滑轴对称无外力 NS 解于[0,t_*]，t_*>0 可任意小（本结论不要求固定统一全局存在区间），采用145的固定 chi,beta 及同一个截点0，使
E_0/R<epsilon, Dphys(t_*)/R<epsilon, N_chi(0)=0,
A_R(t_*) exp(K_R(t_*))<epsilon, P_chi(t_*)<epsilon,
但 ∫beta|eta_n(t_*)|dA>L_*，从而可使∫beta|eta_out(t_*)|dA>ell_*（事实上也可>任意预设阈值，经选更大 L_*）。epsilon 比较为固定 nu,R 下的数值小性；可分别给任意各量正容差。mu_n→0。所构造族的近场外源绝对径向功却趋0。否定的是由这些小的物理输入推出近场总变差小的普适结论，不是对局部真实再生、145.8 的条件定理或 NS 正则性的反例。

证明分两层缩放，严格固定顺序。
(1) 取非零 f_0=r phi(r²,z) 光滑紧支撑轴正则纯旋流初值，使 partial_z(f_0²/r) 非零（可选支撑于 away-axis 紧集，phi为光滑函数）。子午初值0，eta(0)=0。真实光滑 Euler 局部解由标准 Sobolev 适定性与旋转对称保持；在 t=0，partial_t eta=partial_z(f_0²/r) 非零，故存在固定小 tau>0 和紧集 K⊂H、离轴正距离，使∫_K |eta^E(tau)|dA≥2m_0>0。取同初值的真实粘性 mu NS，标准无边界光滑 Euler 正规区间的小粘性稳定性给 C([0,tau];H^k) 收敛（k 可取≥4，固定足够高阶初值；差分方程中 mu Delta u^E 是小强迫，黏性非正，使用高阶能量/Gronwall，不用 1/mu 吸收）。所以在 K 上涡量 L¹(dA) 收敛，∫_K|eta^mu(tau)|≥m_0。此调用已有光滑 Euler-NS 无黏极限，定向检索可参见 Kato/Swann 等经典 H^s 收敛；不以轴边界层结论替代全空间。
令 c=nu/mu，u^c(s,x)=c u^mu(cs,x)，压力 c² p^mu(cs,x)，是给定黏性 nu 的真实 NS 解，终端 sigma=tau/c，eta^c(sigma)=c eta^mu(tau)。先选足够小有限 mu 使 c m_0>2L_*+2ell_*，并固定 u^c、sigma,K。无需对高阶数据统一控制。
(2) 取轴上 x_0=(0,0,3R/2)，其离 B_R 正距离 R/2 且位于 beta=1 的 B_2R。对 lambda→∞，令
u_lambda(t,x)=lambda u^c(lambda²t,lambda(x-x_0)), t_lambda=sigma/lambda².
轴向平移及标准 NS 缩放合法。所有初始支撑对大 lambda 位于 B_R^c∩B_2R，故 N_chi(0)=0；纯旋流给旧 Omega=0。E_lambda=E_c/lambda，Dphys_lambda=Dphys_c/lambda，t_lambda→0；145 的 A_R exp(K_R)→0。
重标度 chi_lambda(y)=chi(x_0+y/lambda)，对每个固定 y 其值→0，导数O((lambda R)^-1)。由基准正规区间的全局 D_c 与 N 可积（不是统一 a priori 假设，只是固定光滑基准），平方展开、支配收敛给 P_chi^lambda(t_lambda)=nu∫_0^sigma D_(chi_lambda f_c)→0。144A 给 sup_t||eta_chi^lambda||_L¹(dA)≤2P_chi^lambda(t_lambda)/(sqrt3 nu)→0；145.9 给 sup_t||eta_perp^lambda||_L¹(dA)≤C Dphys_lambda/(nu R)→0。因为 eta_old=0，eta_n=eta-eta_chi-eta_perp。对大 lambda，K 的缩放平移 K_lambda⊂B_2R，eta 的截面 L¹ 在 NS 自然缩放下不变。因此
∫beta|eta_n^lambda(t_lambda)|dA≥∫_(K_lambda)|eta^lambda(t_lambda)|dA-||eta_chi^lambda||_1-||eta_perp^lambda||_1
≥c m_0-o(1)>L_*+ell_*。
同理 eta_out=eta-eta_chi，其 beta 浓度>任意预设阈值。选 lambda 大满足所有严格小性。146.3 同时给 mu_n→0。

真实近场外源 work 没有随该代理发散：完整 eta^lambda 的截面 L¹ 在整个缩放窗口有统一上界，由全局源标签 chi=1 的144.3、基准固定正规 D_c 可积给出；eta_out^lambda=eta^lambda-eta_chi^lambda，亦有统一上界（常数依赖先固定的 c 数据）。用144.5 的 Hardy 形式于 beta eta_out，3∫|H(beta eta_out^lambda)| chi² f_lambda²<=18 sup||eta_out^lambda||_1 P_chi^lambda/nu→0。故此族暴露的是扩大球总变差代理的过度敏感性：强近轴生成可以位于与当前实际接收者分离的位置，无须造成当前局部净增长。不提供固定统一高阶范数、固定同父无限历史、初始接收窗口正质量下界或实际强返流。也不证明任意给定非零全局固定能量的版本（本稿使用 E→0，不需添加能量储备块）。

## 6. 裁定、证据、下一项

146A/B/C 以实际同漂移给出共同物理源测度、联合终端到达及轴端存留显式修正；146D 说明不能仅追求 145.7 的扩大球近场 L¹ 小性由物理能量小性自动推出。这不是反驳144的完整同源预算、145A/B的远尾及边界控制或145C的条件定理。对于特定二次消费者，继续强行控制与接收者无关的扩大球绝对浓度会重复早先的过强估计。保留空间/时间分辨及实际 signed 工作。

NS-147 候选：回到真实接收者的带符号近场径向功，而非扩大球浓度；令 K_H(x;y) 为145A未远场截断的轴对称 Hodge 核（相对 dA_y），定义实际接收查询 Q_chi(t,y)=-3 beta(y)∫_H K_H(x;y) chi²(t,x) f²(t,x) dA_x。对同一外源权 w、eta_w(t)=∫T_b(t,s)partial_z(w f²/r) ds，有
W_w=∫_a^T∫ Q_chi(t,y) eta_w(t,y) dA_y dt
=∫_a^T∫ A_chi(s,y) partial_z(w f²/r) dA_y ds
=-∫_a^T∫ (w f²/r) partial_z A_chi dA_y ds,
其中 A_chi(s)=∫_s^T T_b(t,s)^*Q_chi(t) dt。
最后一式的导数与积分合法性、signed kernel/压力实际绑定须在147证明，不把这个候选形式当已验收。优先检查能否控制实际 derivative query 的近轴放大、通过可用独立物理源测度与接收者耗散吸收，或构造满足同一接收条件的真实 work 障碍。区分真实 signed work 与绝对源包络，不能以受限浓度代理反例宣布整条路线无效；不回到全局变形 sup、不免费重切历史。

NS 缩放：mu_n scale lambda^-1，p 为无量纲同漂移反向测试，p/r scale lambda，∫(p/r)dmu_n 尺度不变；q 的 r²/(nu tau) 不变，M_n 与 L_R 临界不变，时间平均 M 的量纲 lambda^-2。145 的物理数据不是临界统一先验。本轮只有有限正规区间与固定窗口，不是首次奇异无限父历史。

实际 BRK state/contract/frontier 同一 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根开放、consumers/payments/verified_results 空。related-debt 文本无匹配、joint-budget unknown 无证书边、history real dynamics/infinite scale 未建立、budget mapping not-established。旧周期分支 delta/stagnation 仅软信号，非本轨裁定。未提交 Lean 或生产账本，成本未知。并发 Ξ v0.9 保留主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、父前置 XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01、当前子目标 XI-REPLAY-ANCHOR-DESCENT-01；本稿共同终端上界不支付其 actual occurrence/replay anchor 或 Hall。128/129 静态验收仍开放。

五维：Object同一真实平方密度源、正包络和原局部二次接收者；Recovery仅到达上界与共同终端、未恢复 signed work 或 AH identity；Budget物理 mu 与 p/r 的放大明确分离，原P与cutoff预算不增加重复支付，跨时刻 load 未控；History真实短时间 no-go 各族不同初值，非无限同父/首次奇异；Uniformity量纲一致而物理总量小不能保证扩大球浓度小。此轮有明确作用域的真实反例及条件估计，未结清 NS/BRK/Xi/Gate P。
