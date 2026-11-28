# NS-151：近轴新生到达的物理耗散势、径向时间过滤及同父末端浓集

研究日期 2026-11-29。基准 main 393543f1198acbf671fbed411f91335a5b9a4dd7；直接源：[NS-150](NS-150-stage-audit-fresh-birth-20261129.md) blob 01752c6bada1b53af1ab3a82e4eec0e660f18b56、[NS-146](NS-146-causal-source-budget-20261128.md) blob 4249db842ce4678e81da5d7077048626ca789945、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md)、[NS-149](NS-149-source-path-occupation-20261129.md)。目标：不再提高指数占据代理，尝试把150B的实际新生到达接到物理耗散。结果：对真实全新生分量的近轴柱L¹给出无漂移指数的径向/时间核界；固定截点旧流误差随接收半径消失；在假设同一父解首次奇异下，提取严格时间不交的临界到达与对应物理耗散势下界，并定位到更窄的末端抛物楔。手工解析候选，未 Lean、未独立同行审查、未确认原创性。未证明任意单一出生标签的同样独立上界，未恢复 signed radial work，未构造奇异NS解。

## 1. 对象与实际预算

沿150同一真实三维全空间光滑轴对称无外力NS正规区间 [a,T]，nu>0。若使用首次奇异假设，则 T<T_*，所有证明先在固定正规紧区间成立，再取 T↑T_*；T_*<∞ 是假设首次不能续解的时间。轴正则、足够高阶物理Sobolev与衰减使144、146、150的Hodge/实际传播/Kato合法；Gamma=rf初始有界以使用150的续解出口。固定a正规，Omega(a)∈L²∩L∞（充分高阶物理轴对称数据，eta/r 的L²可由物理向量涡量角向梯度控制）。dbar x=dx/(2pi)，轴对称积分r dr dz；dA=dr dz，f=u^theta，b真实子午速度，U=b^r/r，eta=omega^theta=partial_z b^r-partial_r b^z，Omega=eta/r。E_0=||u(0)||²_(L²(dbar x))/2，Dphys(a,t)=nu∫_a^t||grad u||²_2<=E_0。所有旧/新分量使用同一实际b。

全新生标签 e=eta_new^(a)=eta-eta_old^(a)，零初值，源 S=partial_z(f²/r)，满足
e_t+div_2(b e)=nu[partial_r(e_r+e/r)+e_zz]+S.
旧 Omega_old 以 Omega(a) 为初值齐次输运L5扩散。物理L²收缩由 div3 b=0 与 L5=Delta_3+2/r partial_r 给出，轴端额外项 -nu∫Omega_old(0,z)²dz；L∞最大值原理亦成立。固定正规区间 e∈C_tL¹(dA) 由144/146的实际源L¹、Duhamel收缩；不预设整个父历史上的统一临界L¹预算。

定义实际物理主导测度
dmu_sharp=nu (|S|+|U eta|) dbar x ds. (151.4)
它不是完整物理耗散的等量定义，也不是149的带势占据密度。逐点
|S|=2|f f_z|/r <= f_z²+(f/r)²,
|U eta|<= U²/2 + (partial_z b^r)²+(partial_r b^z)².
这两组项由物理向量梯度 |grad u|² 的不同组成控制（含 b^r/r 与 f/r 的角向项），故 mu_sharp<=nu|grad u|²dbar x ds，特别 mu_sharp([a,T_* )×R³)<=E_0。 (151.5)
保留真实S的轴向导数，不把它替换为任意指定源。分为 mu_source=nu|S|dbar x ds 与 mu_transport=nu|U eta|dbar x ds，二者总和已逐点由同一个物理耗散预算控制；不是增加两份独立能量。

## 2. 定理151A：四维径向热测试与双过滤核

取固定光滑径向 cutoff zeta_R(r)=zeta(r/R)，0<=zeta<=1，=1 于r<=R、=0 于r>=2R。定义
Phi_(R,tau)(r)=r² exp(nu tau Delta_4)(zeta_R(|y|)/|y|²)(r), tau>0, (151.1)
Delta_4是R4热算子作用于径向函数。由于 (partial_rr-r^-1 partial_r)(r²v)=r² Delta_4 v，Phi_tau=nu L_-1^r Phi（L_-1^r=partial_rr-r^-1 partial_r）。对每个tau>0，Phi轴上O(r²)，Phi/r和Phi_r轴上O(r)。终端tau↓0对r>0回到zeta_R；不要求终端角r=0经典兼容。由正热核与4D Newton势的热积分（直接积分高斯核），
exp(nu tau Delta_4)(|y|^-2)=(1-exp(-r²/(4nu tau)))/r²，
故 0<=Phi<=1。此为146的无径向漂移存留测试的有限终端柱变体，不能称实际b的传播子。

令 ell=sqrt(nu tau)，K_R(tau,r)=min(1,R²/ell²) r/(r+ell)²。 (151.3)
证明统一常数C（仅依赖固定zeta）
|Phi|/r+|partial_r Phi|<=C K_R(tau,r). (151.2)

(a) R>=ell：F_R(y)=zeta_R(|y|)/|y|²<=|y|^-2，weak grad F_R<=C|y|^-3（截断导数仅在R<=|y|<=2R；轴局部可积，无Dirac一阶导数）。4D Gaussian convolution 对k=2,3有 H_ell |y|^-k <= C(r+ell)^-k。证明按ell归一化，若r<=ell，核与局部可积奇性统一控制；若r>ell，分|y|>=r/2与|y|<r/2，后一项有Gaussian尾且局部积分O(r^(4-k))，给一致常数。将导数移到F_R（W^{1,1}局部且紧支撑），
|Phi|/r<=r H_ell |F_R| <=C r/(r+ell)²，
|Phi_r|<=2r H_ell |F_R|+r² H_ell |grad F_R| <=C r/(r+ell)²。
(b) R<ell：||F_R||_(L¹(R4))<=C R²，且其支撑B_(2R)⊂B_(2ell)。直接对Gaussian及一阶导数估计
|H_ell F_R|<=C R² ell^-4 exp(-c r²/ell²)，
|grad H_ell F_R|<=C R² ell^-5 exp(-c r²/ell²)
（r<=4ell时可增大C；r>4ell用|x-y|>=r/2）。乘2r、r²等并吸收有界多项式Gaussian得C(R²/ell²)r/(r+ell)²。以上覆盖所有正tau,R,r。

特别 K_R(tau,r)<=min(1,R²/ell²)/(4ell)，因为最大值在r=ell；且K_R<=1/(r+ell)，更强在r<<ell时有r/ell²。对时间积分精确
∫_0^∞ sup_r K_R(tau,r)d tau=R/nu
（分界tau=R²/nu，两个积分各R/(2nu)）。对于tau>=delta>0，有sup_r K_R<=R²/[4(nu delta)^(3/2)]，无论R与sqrt(nu delta)相对大小。终端Phi的径向导数可能变号，不能把所有修正称为向外输运。经典4D heat/轴端共轭均直接推导，不声明其本身原创。

## 3. 定理151B：真实全新生近轴到达的独立物理势

定义
V_(a,R)(t)=∫_[a,t)×R³ K_R(t-s,r) dmu_sharp(s,x).
M_a^cyl(R,t)=∫_{0<r<=R,z∈R}|e(t)|dA。
则
M_a^cyl(R,t) <= (C/nu)V_(a,R)(t)+(CR/nu) sqrt(2E_0)||Omega(a)||₂. (151.6)

证明：对真实e应用Kato，测试Phi_(R,t-s)(r)，其反向时间导数恰好与无漂移扩散adjoint抵消。初值e(a)=0。保留实际径向输运而非冻结b：
∫ zeta_R |e(t)|dA <= ∫_a^t∫ Phi_(R,t-s)|S|dA ds
                       +∫_a^t∫ [b^r partial_r Phi_(R,t-s)]_+ |e| dA ds.
可先截于s<=t-epsilon，测试光滑紧截断；在r=0，Phi=O(r²)、e=O(r)令轴边界项消失（或用Kato的非正轴通量），空间无穷远利用e L¹、b有界及源L¹和统一测试界去除截断。再由e的L¹连续性及Phi_(R,epsilon)→zeta_R，终端极限成立；真实正规区间b有界，|Phi_r|≤C/sqrt(nu(t-s))可积，合法。e与旧流相减只在上界中使用，不能把|e|换成|eta|作为等式。

源项 = ∫(Phi/r)|S| dbar x ds，受mu_source核支付。实际新生输运项用 |e|<=|eta|+r|Omega_old|：
∫ |Phi_r| |b^r||eta|dA = ∫|Phi_r||U eta|dbar x，
∫ |Phi_r| |b^r| r|Omega_old|dA <= sup_r |Phi_r| sqrt(2E_0)||Omega(a)||₂。
前一项受mu_transport核支付，后一项积分利用§2的R/nu，给(151.6)。固定a时旧数据不需要在first-singular cut序列上统一有界；误差O(R)且对t一致。真实漂移的全部影响以实际总涡量和固定截点旧分量的修正出现，无K_b、Girsanov指数、Kato辅助正包络的全局质量或生成标签各自的物理L²假设。只得到实际全新生L¹的上界，不是对任意w标签独立套用：eta_w不等于总eta减一个已知齐次旧分量。

同时Tonelli和§2给
∫_a^T V_(a,R)(t) dt <= (R/nu)Dphys(a,T)；
∫_a^T M_a^cyl(R,t)dt <= C R E_0/nu² + C R(T-a)sqrt(2E_0)||Omega(a)||₂/nu.
固定a,T_*有限，时间平均近轴新生质量O(R)，高于任何固定临界阈值的时间集合测度O(R)，不控制瞬时峰值。可以令T↑T_*（非负积分），该估计不假设续解。

## 4. 定理151C：首次奇异的物理耗散势必要条件与Dini形式

条件采用150A：若T_*首次不能续解，则任意固定正规a及每个R>0，
limsup_(t↑T_*) m_a(R,t)>=nu/9，
其中m_a为对所有轴上中心的B_R内新生Omega的物理L¹上确界。由于m_a<=M_a^cyl(R,t)，151.6给
lim_(R↓0) limsup_(t↑T_*) V_(a,R)(t) >= c0 nu², c0=1/(9C)>0. (151.7)
右侧C取151.6统一常数；R单调性保证极限存在（可∞）。固定截点旧数据的O(R)项消失，不需要把a移向T_*。这是新生临界浓度的充分控制/首次奇异必要条件，不是对既有所有局部正则性判据的严格改进或首创认证。

令 d_t(s,r)=r+sqrt(nu(t-s))，P_rho(t)={(s,x):a<=s<t, t-rho²/nu<s, r<rho}，柱沿全轴（无z限制）。因K_R<=1/d_t，且对滞后>=delta的核sup<=R²/[4(nu delta)^(3/2)]，可证明对每个固定rho>0，d_t>=rho的贡献在R↓0、t↑T_*的顺序极限中消失：取任意a1∈(a,T_*)，s<=a1处于固定正滞后，积分趋0；s>a1部分<=mu_sharp((a1,T_*)×R³)/rho，可令a1↑T_*使其任意小。于是必要的集中只能由d_t<rho的区域支付。层积分（非负Tonelli）给
∫_{d_t<rho} (1/d_t)dmu_sharp
= mu_sharp(d_t<rho)/rho + ∫_0^rho mu_sharp(d_t<ell)/ell² d ell
<= mu_sharp(P_rho(t))/rho + ∫_0^rho mu_sharp(P_ell(t))/ell² d ell.
严格边界差对绝对连续物理时空测度无影响。故
lim_(rho↓0) limsup_(t↑T_*) [mu_sharp(P_rho(t))/rho+∫_0^rho mu_sharp(P_ell(t))/ell² d ell] >=c0 nu². (151.8)
若最后括号具有严格低于阈值的该顺序极限上界，则按150A/150.1可续解；特别若相应Dini尾一致趋零足够。这里将kernel弱化为1/d_t是充分上界；真实K_R还含r<<ell的压低和旧历史衰减，下一步不应无故丢弃。基本能量不提供Dini尾统一小性。不能由整体下界推出任意一个dyadic尺度必有统一正的归一化物理能量；累积很多尺度的小成本也可能支付下界。没有证明一个指定空间点的局部物理集中。

## 5. 定理151D：同父严格时间不交的真实到达与末端物理势

假设同一个父解T_*首次奇异。固定早期正规a不移动，用151.6；给定h_j↓0、eps_j↓0任意正数。可以抽取a_j<t_j<a_(j+1)↑T_*、R_j↓0及轴向中心z_j，使150B的真实近轴出生标签（p_j²径向权=1于r<=h_j/2、=0于r>=h_j，源S_j=partial_z(p_j² f²/r)，在a_j零初生）在B_Rj(z_j)的实际到达>nu/18，同时
∫_{I_j×{r<h_j}} K_Rj(t_j-s,r) dmu_sharp >= c_* nu², c_*=1/(64C), (151.9)
m_j=mu_sharp(I_j×{r<h_j}) <=eps_j nu² h_j, sum_j m_j<=E_0.
I_j=[a_j,t_j]严格时间不交。此处R_j在选a_j之后选取，不保证150B允许的所有预设R_j/h_j关系或B_j/R_j任意小仍同时成立。

证明按次序：
1. 取正规a_j>t_(j-1)，a_j>a，a_j>T_*-1/j，并令
Dphys(a_j,T_*)<=nu² h_j min(1/72,1/(64C),eps_j).
有限父耗散的绝对连续性保证可选。令 delta_j=(T_*-a_j)/2。
2. 固定a_j，实际全新生^(a)在a_j之前出生的分量在后续按齐次Omega传播，其初值Omega_new^(a)(a_j)有限L∞。故可取R_j足够小（并<=R_(j-1)/2），使其在每个轴心B_Rj中的质量<=nu/48：
(2/3)R_j³||Omega_new^(a)(a_j)||∞<=nu/48。
同时选R_j使固定早切a的151.6旧项<=nu/64，以及
(C/nu) E_0 R_j²/[4(nu delta_j)^(3/2)]<=nu/64。
这些要求在固定a_j后均随R_j→0满足。
3. 由150A对切点a_j、半径R_j，选t_j∈(a_j+delta_j,T_*)和实际z_j，使B_Rj内全新生^(a_j)质量>nu/12。150B的离轴出生控制给补充q_j²源标签全截面质量<=2Dphys(a_j,T_*)/(nu h_j)<=nu/36，故p_j²近轴标签实际到达>nu/18（不改变真实同父漂移、历史）。
4. 同一B_Rj内全新生^(a)质量>nu/12-nu/48=nu/16；套151.6，扣掉固定旧项nu/64，得(C/nu)V_(a,R_j)(t_j)>3nu/64。s<=a_j的早历史由正滞后界至多nu/64；s∈I_j、r>=h_j部分利用K_R<=1/r和Dphys尾至多nu/64。余项得到(151.9)。这是用固定切点消去旧数据问题，再局部剔除早历史；没有把151B的全新生界错误地直接施加于p_j²标签。
5. m_j>0（由151.9），令 rho_j=2m_j/(c_*nu²)。在 I_j×{r<h_j,d_(t_j)(s,r)>=rho_j}，K_R<=1/rho_j，贡献<=c_*nu²/2，故
∫_{I_j×{r<h_j, r+sqrt(nu(t_j-s))<rho_j}} K_Rj(t_j-s,r) dmu_sharp >= (c_*/2)nu². (151.10)
rho_j/h_j<=2eps_j/c_*→0，rho_j→0。此楔位于t_j之前rho_j²/nu时间内且r<rho_j，沿整个轴，是真实物理耗散势必要的更细末端范围；不声称全部eta_j在该楔出生或到达前未迁移。mu_source与mu_transport中至少一项承担此楔势下界的一半；仍是绝对值必要成本，未恢复其signed正反馈。

因此相同真实假设奇异父解上，每次都有实际新生到达及对应的不交物理加权势，sum_j(151.9左侧)=∞，而sum_j m_j<=E_0。没有矛盾：每个事件的权重K_R可无界，rho_j是从实际物理质量派生的尺度，不是已证明存在的唯一动态核心半径。不同事件不重复物理时空点，仍不能把加权势视为新增有限可消费的物理容量。本结果不提供原AH95/96的source-owned reciprocal-Xi growth、实际窗口/selector绑定或Hall；也不意味着同一z点重复发生事件。作为150B增强，真正新的是物理密度和末端时空权重的显式恢复。

## 6. 缩放否证与范围

NS自然缩放u_lambda(t,x)=lambda u(lambda²t,lambda x)，源S和Ueta均scale lambda⁴；mu_sharp总量scale lambda^-1，K_R在R同步缩放时scale lambda，V不变；m_j和rho_j同scale lambda^-1，阈值nu²及(151.7—10)量纲一致。
即使R固定，不能仅由mu_sharp总量趋0推出V趋0。取一固定真实光滑纯旋流紧支撑初值，partial_z(f0²/r)非零，在固定小正规终端t0有非零新生eta（eta_t(0)=S(0)），且基准mu_sharp在t0之前非零。对其自然缩放lambda→∞，终端t0/lambda²，固定R下变回基准核相当于K_(lambda R)；min因子逐点趋1，由非负单调收敛
V^lambda_(0,R)(t0/lambda²)→∫_[0,t0) r/(r+sqrt(nu(t0-s)))² dmu_sharp^base>0。
固定基准正规区间该积分有限（sup_t||grad u||²有限，时间半阶核可积）。实际全新生柱质量也趋基准全截面正质量，物理能量/耗散均趋0。此为真实有限短时间缩放族，非同父无限史；既有146D还给任意大浓度的基准选择。本项仅说明总量小性不足以删除kernel，不能否定更细的actual source/transport相位或临界小性定理。没有声称固定E的更强新反例。

文献：本轮定向检索Gallay–Šverák, Remarks on the Cauchy problem for the axisymmetric Navier-Stokes equations, DOI 10.5802/cml.25, https://cml.centre-mersenne.org/articles/10.5802/cml.25/，其经典无旋流截面L¹框架为直接机制先例；Chen–Fang–Zhang 2017 DOI10.3934/dcds.2017081（150采用的旋流Serrin出口）；Zhang, On weighted regularity criteria for the axisymmetric Navier–Stokes equations, DOI10.1016/j.amc.2016.10.001；Shahmurov arXiv:2610.24142（摘要为真实post-cut signed work研究）。未逐篇复核完整证明，未穷尽径向-时间耗散势/Dini判据先例，不宣布本组合原创；未采用未经独立核验的全局正则性声称。151的轴端热测试、Kato及旧流消除计算在上文独立给出。

## 7. 当前证据与下一项

实际BRK state/contract/frontier同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates、5根开放、consumers/payments/verified_results空。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale 未建立、budget mapping not-established。delta/stagnation旧周期分支仅软信号。未提交Lean、未修改生产契约/消费者、未结清债务，成本未知。当前冻结域仍为规范化周期瞬时场，不覆盖真实全空间动力学。保留Ξ v0.11当前 XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）与主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01；未绑定本稿事件到AH实际记录或Hall。NS-128/129静态论文验收仍开放。

五维：Object同一实际全新生标签、固定截点与轴心接收，source/transport均来自真实场；Recovery实际L¹到达的单向物理势界，未恢复signed work或任意源标签；Budget同一物理耗散主导两个不重计梯度项、事件时窗不交，但尺度核无统一支付，不能把有限物理质量升级为有限加权势；History条件first-singular同父抽取，未证明实际奇异解、同空间点或AH selector；Uniformity常数及阈值尺度一致，固定旧流O(R)而非移动cut一致性；151D的R_j选择顺序明确，不能无条件叠加150B的所有自由度。

NS-152建议：只研究151.9—10真实末端势中的 source/transport 分离及其可吸收部分。优先恢复151B测试的实际signed radial flux与轴向源相位（保留[ b^r Phi_r ]_+及真实e，不能把|U eta|代理大值当正反馈），或证明由实际环量/轴兼容结构导出足够的近轴parabolic Dini尾控制。若能给出独立支付某一渠道，则将151D变为另一渠道的必要真实集中；若仅得到已有临界Serrin条件、抽象任意源模型、或更强辅助指数范数，明确范围并停止该子方向。比较实际AH95/96记录只在取得精确定义及同父绑定时进行，不能用本稿的sum weighted potential=∞替代reciprocal-Xi growth。建议先独立复核144/150/151主链，尤其150.1文献适用域和151.2的均匀核/终端极限。
