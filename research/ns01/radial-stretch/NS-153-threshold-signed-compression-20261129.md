# NS-153：高振幅阈值余额、真实高源带符号压缩与同父新阈值事件

日期 2026-11-29；基准 main 3580194ed0430604253a97c1fbae38b5bd566303。直接依赖 [NS-152](NS-152-high-amplitude-source-20261129.md) blob 8e5d9b7a838e7fd6bbfc58b9b859fd835320550b、[NS-150](NS-150-stage-audit-fresh-birth-20261129.md) blob 01752c6bada1b53af1ab3a82e4eec0e660f18b56、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md) blob c65f4fb7e24aad85498216f8c8fa56ab6265b188。单一目标：从152实际高振幅出生到达，回到高旋流自身的真实动力学，区分旧场、低源和高源的 signed work。手工解析候选；未Lean、未独立同行复核、未确认首创性。没有证明无条件正则性或存在奇异解。本稿新增 thresholded q=2 接收者，不宣称它等于原无截断q=2 work、150到达或AH/Ξ消费者。

## 1. 对象与固定阈值

沿用150/152：真实三维全空间光滑有限能量轴对称无外力NS，nu>0，正规紧区间[a,t]，足够高阶Sobolev/轴正则与衰减保证前序Hodge及积分合法；若T_*首次不能续解，所有推导先于t<T_*。物理归一化dbar x=dx/(2pi)，轴对称积分r drdz；截面dA=drdz。f=u^theta，F=f/r，Gamma=rf=r²F，U=b^r/r，Omega=omega^theta/r，b为实际无散度子午漂移。M=||Gamma(0)||∞有限；最大值原理||Gamma(s)||∞<=M。M=0对应无旋流，无法出现152的正到达事件，以下讨论M>0。E0=||u(0)||²_2/2，Dphys(a,t)=nu∫_a^t||grad u||²_2<=E0；实际F角向梯度给nu∫||F||²_2<=Dphys。固定正规a有F(a)∈L∞、Omega(a)∈L²∩L∞。F方程
(partial_t+b·grad-nu L5)F=-2UF, L5=partial_rr+3/r partial_r+partial_zz.
原 source S=partial_z(f²/r)=r partial_z(F²)。保留152的原高源到达定理及150的续解出口。在任意固定阈值L>0，若∫_a^T*∫_{|F|>L}|S|dA有限，则续解（152§5）；若假设首次奇异，则对任意正规a、每个固定R>0、任意晚终端可找到真实全新生Omega_new^(a)在某轴心球B_R内L¹>nu/12（150.2）。所有“同父无限事件”均条件于该首次奇异假设。

## 2. 定理153A：超阈值的精确带符号能量余额

固定k>0，w_k=(|F|-k)_+，beta_k(F)=w_k²。定义
E_k(t)=∫r²w_k²dA,
D_k(t)=∫[r²|grad w_k|²+w_k²/2]dA,
P_k(a,t)=nu∫_a^t D_k.
注意E_k是临界截断质量，不是物理动能；P_k是临界耗散，不是新增物理耗散。beta_k为C^1凸函数、弱二阶导数2 1_{|F|>k}，无delta质量（不同于直接用(F²-k²)_+作能量）。在正规区间可用光滑凸逼近、链式法则传递。轴正则及足够衰减使积分合法；例如高阶物理光滑数据使F在固定正规区间连续、有界并于空间无穷远趋零，正阈值支撑截断可先行。使用div_2 b=-U及∂r(r²)=2r，得 div_2(r² b)=r²U。对任意上述beta，
∫r² L5 beta(F)dA=-∫beta(F)dA
（径向积分分部，r² beta_r 与 r beta 的轴项均零）。故
E_k'+2nu D_k=-∫ U r²(3w_k²+4kw_k)dA. (153.1)
其中3w²+4kw=2F beta_k'-beta_k，不能删除线性超阈值项4kw。积分定义真实signed work
W_k(a,t)=-∫_a^t∫ U r²(3w_k²+4kw_k)dA ds，
E_k(t)+2P_k(a,t)=E_k(a)+W_k(a,t). (153.2)
若k>||F(a)||∞，则E_k(a)=0，超阈值能量必须在a后实际产生。未宣称所有粒子均经历同一路径、最大值只能在一个空间点越阈。

对g_k=sqrt(r)w_k，用dbar x物理测度：
||g_k||²_2=E_k,
||grad g_k||²_2=∫r²|grad w_k|²dA-(1/4)∫w_k²dA,
D_k=||grad g_k||²_2+(3/4)||g_k/r||²_2.
轴端r w_k²→0；弱链式规则和逼近给同式。亦有D_k<=D_c（150的D_c=∫r²|grad F|²+F²/2）。

## 3. 定理153B：从实际高源到达恢复高阈值耗散

令A_{2k}(a,t)=∫_a^t∫_{|F|>2k}|S|dA ds，正是152高标签H_{2k}=(F²-4k²)_+的截面实际轴向source variation。该区域 |F|<=2 w_k，|F_z|=|(w_k)_z|，故
A_{2k}<=4∫ r w_k |(w_k)_z| dA ds<=2sqrt(2)∫ D_k.
因此 P_k>=nu A_{2k}/(2sqrt(2)). (153.3)
如果152.7的实际同终端符号配对 <phi,Omega_{>2k}(t)>_3>5nu/72，则实际传播L¹收缩给 A_{2k}>5nu/72，从而
P_k>p0=5nu²/(144sqrt(2)). (153.4)
如果E_k(a)=0，153.2给W_k=E_k(t)+2P_k>2p0。这个W是实际signed累计输入，不是逐时取负部的gross功。上述常数有效但未声称最优。到达R选择与实际H_{2k}绑定，不能把H_{2k}的source variation直接认作阈值k的耗散等式。

## 4. 定理153C：旧与低振幅源对更高阈值的绝对功支付

固定源阈值ell>0，按152精确分解Omega=Omega_old^(a)+Omega_{<=ell}^(a)+Omega_{>ell}^(a)，两个新标签零初值、同一真实b，由partial_z(min(F²,ell²))与partial_z((F²-ell²)_+)生成。径向Hodge U=U_old+U_{<=ell}+U_{>ell}。所有标签是实际线性响应，不能单独求解非线性流或将标签自身当成实际物理能量。令D=Dphys(a,t)。旧Omega物理L²收缩与152.2给
||Omega_old(s)||₂+||Omega_{<=ell}(s)||₂ <= ||Omega(a)||₂+ell sqrt(D)/nu.
由144.4的实际Hodge核和3D Hardy-Littlewood-Sobolev (I_1:L²→L⁶)，
||U_old(s)||₆+||U_{<=ell}(s)||₆ <= C(||Omega(a)||₂+ell sqrt(D)/nu).
说明：144.4先对紧支撑涡量证明；对Omega∈L²、eta=rOmega的物理L²，截断及∇Hodge L²收敛同144.4，右侧用HLS I_1 L²→L⁶及Fatou，未要求Omega全空间L¹。上述正规区间的实际标签具物理eta L²：自然五维能量（dmu5=r³drdz）在固定光滑有界系数下对其Omega的z导数源作能量估计，H=F²或其振幅分割∈L²_t L²_5，因H<=F²且∫F⁴ r³<=||F||∞²||f||²_2；旧分量初值在自然五维L²；有界的lift div5 b=2U仅用于正规标签存在/积分合法，不进入最终估计。可先平滑振幅截断再传递。Hodge线性精确恢复实际总径向场。

记h_k=sqrt(M/k)。w_k>0仅在|F|>k，故r<h_k。记g_hi=sqrt(r)|F| 1_{|F|>k}；||g_hi||₂<=sqrt(h_k)||F||₂。由§2、
||g_k||₂<=sqrt(2)h_k sqrt(D_k)，||g_k||₆<=C sqrt(D_k)，
||g_k||₃<=C sqrt(h_k) sqrt(D_k)（L²/L⁶插值）。
将signed work密度换到物理测度：
Q_k=r(3w_k²+4kw_k)=r(4|F|w_k-w_k²)<=4 g_hi g_k。
由Holder ||Q_k||_(6/5)<=4||g_hi||₂||g_k||₃<=C h_k ||F||₂ sqrt(D_k)。
记W_old,k及W_{<=ell,k}为对应U标签对该同一Q_k的实际signed累计功。时间CS与原物理耗散给
∫_a^t∫ (|U_old|+|U_{<=ell}|)Q_k dbar x ds
<= (C h_k/nu)(||Omega(a)||₂+ell sqrt(D)/nu) sqrt(D P_k). (153.5)
所有常数不依赖ell,k,a或漂移的全局sup/应变，只有式中实际旧数据与物理预算。特别对固定a、ell，系数随k→∞消失；不对随a移动的旧数据作统一假设。不能免费选ell=k并仍断言系数趋零，因为ell项随k增加。双阈值是真正使用的结构。

## 5. 定理153D：固定双阈值的高源signed续解判据及首次奇异必要性

定义
W_{ell→k}(a,t)=-∫_a^t∫ U_{>ell} Q_k dbar x ds.
精确W_k=W_old,k+W_{<=ell,k}+W_{ell→k}。由153.2/5，
W_{ell→k} >= E_k(t)-E_k(a)+2P_k-C_{a,ell,k} sqrt(P_k), (153.6)
其中 C_{a,ell,k}=(C h_k sqrt(E0)/nu)(||Omega(a)||₂+ell sqrt(E0)/nu) 对固定a,ell,k有限。
若某组固定ell,k>0的sup_{a<=t<T_*} W_{ell→k}(a,t)<∞，由二次不等式、E_k>=0得sup P_k<∞。153.3给A_{2k}(a,T_*)<∞，152§5接150续解，矛盾。因此假设首次奇异，对每个固定ell,k>0，152§5的逆否给A_{2k}(a,t)→∞，153.3给P_k→∞，再由153.6得
lim_{t↑T_*} W_{ell→k}(a,t)=+∞,
liminf_{t↑T_*} W_{ell→k}(a,t)/P_k(a,t)>=2. (153.7)
不是只证明存在正功时刻或正部发散；是指定actual高源响应、同一阈值接收者的signed累计work趋+∞。对k>||F(a)||∞同时初始超阈值质量为零；对ell>||F(a)||∞高源密度在a为零。未宣称一般弱解满足该判据，也不把它转移给原无截断work或压力消费者。

## 6. 定理153E：条件首次奇异，同父时间不交的真实新阈值反馈事件

假设同一真实父解T_*首次奇异。给定epsilon_j∈(0,1]趋0、任意正的径向上限h_j^max趋0，以及任意增长的阈值比目标m_j>=2趋∞。可以抽取严格时间不交I_j=[a_j,t_j]、a_j↑T_*，每个窗口内固定ell_j,k_j与接收球半径R_j，满足：
- ell_j>||F(a_j)||∞，k_j>=m_j ell_j，h_(k_j)<=h_j^max。即实际高源密度和高阈值接收者均在a_j不存在。
- 同一实际终端t_j的全新生球L¹>nu/12，且以原全新生符号测试phi_j，实际H_{2k_j}生成标签的signed到达>5nu/72。
- P_(k_j)(a_j,t_j)>p0，旧与低源在同一Q_k接收者上的累计绝对功总和<=epsilon_j P_(k_j)。
- W_(ell_j→k_j)(a_j,t_j)>=E_(k_j)(t_j)+(2-epsilon_j)P_(k_j) >=(2-epsilon_j)p0. (153.8)

构造顺序必须保留：
1. 归纳选择a_j>t_(j-1)、a_j>T_*-1/j；可同时使Dphys(a_j,T_*)小于任意预设正数（父物理耗散尾有限）。
2. 读实际旧数据，选ell_j>||F(a_j)||∞（也可令ell_j↑∞，或令sqrt(M/ell_j)小于任意预设出生径向上限）。然后选k_j>=m_j ell_j足够大，使h_k<=h_j^max且用E0的153.5系数C_{a_j,ell_j,k_j}<=epsilon_j sqrt(p0)。这是h_k→0在固定a_j,ell_j的结果，不需任何移动截点的统一旧范数。
3. 再选R_j>0足够小（并<=R_(j-1)/2），使 sqrt(2/3)(2k_j) R_j^(3/2) sqrt(E0)/nu <=nu/72。150.2对每个固定正规a_j与每个选定R_j保证可选t_j∈(a_j,T_*)与z_j，使全新生Omega^(a_j)在B_Rj(z_j)质量>nu/12。
4. 152.3、152.7（阈值2k_j）给实际同终端高源贡献>5nu/72；153.4给P_k>p0，153.5系数条件给旧/低的绝对功<=epsilon_j sqrt(p0 P_k)<=epsilon_j P_k。因E_k(a_j)=0，代入153.2得153.8。

于是sum_j W_(ell_j→k_j)=∞，sum_j W_(k_j)=∞；每次是同一真实假设奇异父解上新高源的实际带符号正反馈，非不同初值的有限见证，未免费清除旧历史。两类阈值标签不能把低源工作和H_{2k_j}的到达当独立物理支付；后者只是保证P_k下界，正work标签为H_{ell_j}，可能含ell_j<|F|<=2k_j的中间源。本稿未证明仅由H_{2k_j}产生正功，也未证明空间分离/同一z中心，未恢复每次实际压缩的点值符号。不同于152的先预设R_j,L_j再选a_j，本稿为真正新阈值与旧/低绝对功小性，必须先选a_j再ell_j,k_j最后R_j；不保证k_j R_j²/nu→∞、Dphys/(nu² R_j)→0、Dphys/h_k→0，或151D的末端楔在同一抽取中成立。

## 7. 有限的真实带符号物理压缩测度与仍未付的尺度权重

不把生成标签U_{>ell}自身视为有物理梯度预算。对实际总U，定义同一父解上的真实signed measure
dσ_comp=nu(-U) f² dbar x ds.
因f²=|Gamma||F|<=M|F|，
|σ_comp|([0,T_* )×R³)<= (M nu/2)∫(U²+F²)dbar x ds<=M E0/2.
这是有限物理梯度主导的真实总压缩测度，与151的nu(|S|+|U eta|)不同；不是任一生成标签的可独立支付测度。定义
c_k(F)=1_{|F|>k}(3-2k/|F|-k²/|F|²)∈[0,3].
由Q_k=(f²/r)c_k(F)，精确
W_k(a,t)=nu^-1∫_{[a,t]×{r<h_k}} (c_k(F)/r) dσ_comp. (153.9)
对§6的同父不交事件有sum_j |σ_comp|(I_j×{r<h_(k_j)})<=M E0/2，而sum W_k发散；每次W_{ell→k}与总W_k之间的绝对误差<=epsilon_j P_k，且W_k>=2P_k。这里新的信息是实际signed正反馈（不是151的绝对值物理势代理）；但是无界1/r仍阻止由有限物理测度直接排除它。不把原物理容量重新按每个事件半径除后仍称有限，也不从该发散直接推出AH/Ξ的demand或Hall。若能从同一实际高阈值区域证明c_k(F)对1/r的充分消除或由源自身非重复物理预算支付，才可能闭合。仅c_k<=3不提供这样的抵消。φ_j终端符号与W_k的空间时间符号是不同消费者；本稿通过实际P_k下界及精确能量余额建立单向桥，不声称两者等式。

## 8. 文献、证据与下一项

本轮实际web定向检索：
- Chen–Fang–Zhang, Regularity of 3D axisymmetric Navier-Stokes equations, DCDS 37 (2017), DOI10.3934/dcds.2017081，https://www.aimsciences.org/article/doi/10.3934/dcds.2017081 及 Palasek 2023 DOI10.1007/s40818-023-00156-7，已有J/Omega能量和旋流续解框架；沿用150/152的出口。
- Shahmurov, Critical Compression in Axisymmetric Swirl, arXiv:2604.21213v3，检索摘要明确已有一般加权旋流精确signed compression；Axisymmetric Navier–Stokes with Swirl: Regularity and Blow-Up Constraints, arXiv:2610.24142v1 https://arxiv.org/abs/2610.24142，检索摘要明确已有实际post-cut源生成场的quartic signed-work续解判据及因果source-receiver与first-singular必要条件。故不能把signed work、post-cut分解、一般凸截断/能量本身当原创。本轮仅候选新增组合为局部到达→高阈值耗散→不同振幅源/接收阈值的旧低源绝对功控制→真实同父新阈值净正功。未逐篇审阅完整证明或穷尽新颖性；未采用检索中未经独立复核的全局正则性预印本结论。
- NS自然缩放F,k,ell scale lambda²，U scale lambda²，E_k,P_k,W_k,p0临界不变，Dphys及h_k,R scale lambda^-1；153.5量纲一致。σ_comp质量scale lambda^-1（nu固定），1/r scale lambda；153.9临界不变。

实际BRK state/contract/frontier同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，五根未单独认证，consumers/payments/verified_results空；related-debt文本无匹配、joint-budget unknown无证书边，history real dynamics/infinite scale未建立，budget mapping未建立；旧周期分支delta/stagnation仅软信号，不裁定本全空间动力学。未提交Lean、未修改生产契约/消费者、未结清债务，完整成本未知。保留Ξ v0.12主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、当前 XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）及 XI-NS151-TO-AH-SCALE-RECORD-BRIDGE-01；NS-153的真实阈值signed work不是AH原记录消费者，未证明reciprocal-Ξ比较、尺度Hall裕量或同一AH family。128/129静态论文验收仍开放。

五维：Object同一实际父解、平方源振幅分配及新阈值q=2接收者；Recovery实际高源到达→阈值耗散→净signed work，并排除旧和低源主支付，不恢复完整空间/轨迹/原AH消费者；Budget物理角向梯度支付低源及旧/低作用，真实总signed压缩测度有限，但1/r未支付、高源工作发散；History条件首次奇异的同父不交新阈值事件，阈值初始空、非实际奇异解；Uniformity阈值/常数尺度一致，不能兼得152所有预设尺度自由度，未得独立临界物理上界。手工解析候选，不是BRK验收或NS解决。

NS-154候选：不要重新估计全空间传播或只提高范数；针对153.8同一高源→高接收阈值反馈，进一步区分中间振幅源ell<|F|<=2k与真正超接收阈值生成的压缩贡献，检查对高阈值beta_k能否保留NS-133的瞬时自源非正符号及其延迟修正，或用真实环量方程支付新阈值区域内153.9的1/r。必须同时保留初始阈值空、真实同漂移、源/接收阈值区别、实际signed work和前缀；若不能证明高阈值本身的独立支付，明确条件或给出真实有限NS反例。不得将不同阈值事件标签、物理载体归一化或条件首次奇异的事件直接升级为AH Hall。建议独立复核150/152/153的阈值、Hodge/低源L⁶与量词顺序。
