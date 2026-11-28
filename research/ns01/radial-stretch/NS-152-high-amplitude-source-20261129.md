# NS-152：真实高振幅旋流源的必要到达与无变形时间过滤

研究日期 2026-11-29。基准 main 082d4a229aa063cd1c8fca4562f42ef79ce74f4a；直接源 [NS-151](NS-151-radial-dissipation-potential-20261129.md) blob 6ecccec88d8bd8919819f2e2c90f83793e556a28、[NS-150](NS-150-stage-audit-fresh-birth-20261129.md) blob 01752c6bada1b53af1ab3a82e4eec0e660f18b56、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md)、[NS-146](NS-146-causal-source-budget-20261128.md)、[NS-147](NS-147-signed-adjoint-axis-conjugation-20261129.md)。本轮单一目标：对150的新生到达消费者，独立支付一部分实际源，避免再控制151的绝对径向输运代理。结果为物理L²能量低振幅支付、真实同漂移物理Nash时间过滤、实际高振幅源必要到达与同父不交抽取；不声称独立支付了|U eta|本身。手工解析候选，未Lean、未独立同行复核、未确认新颖性。

## 1. 对象与原余额

同一三维全空间真实无外力光滑轴对称NS正规紧区间[a,t]，固定nu>0，足够高阶Sobolev/轴正则和衰减，合法性同144/146/150。物理归一化 dbar x=dx/(2pi)，轴对称积分r dr dz；截面 dA=dr dz；f=u^theta，F=f/r，Gamma=rf=r²F，b真实子午漂移，U=b^r/r，eta=omega^theta，Omega=eta/r。L5=partial_rr+3/r partial_r+partial_zz，L_-1=partial_rr-1/r partial_r+partial_zz。Dphys(a,t)=nu∫_a^t||grad u||²_2，E0为初始归一化物理能量。M=||Gamma(0)||∞<∞，最大值原理给||Gamma(s)||∞<=M。S=partial_z(f²/r)=r partial_z(F²)。真实全新生Omega_new^(a)零初值、在同一b下由partial_z(F²)强迫，实际总Omega=Omega_old^(a)+Omega_new^(a)，旧流仍保留于原动力学。原150消费者 A(a,t,R,z0)=∫_{B_R(z0)}|Omega_new^(a)(t)| dbar x；B_R(z0)为轴心球，不是整柱。假设T_*<∞首次不能续解时，使用150.2的每个正规a、每个固定R>0的limsup_{t↑T_*}sup_z0 A>=nu/9。没有假设真实奇异解存在。

## 2. 定理152A：低振幅实际生成分量由物理耗散支付

对同一b的轴正则生成分量G，(partial_s+b·grad-nu L5)G=partial_z H，G(a)=0。在物理测度下 div3 b=0，L5=Delta_3+2/r partial_r，故
(1/2)(||G||²_2)' +nu||grad G||²_2+nu∫|G(0,z)|²dz = -∫H G_z dbar x.
轴端额外项源于2∫G G_r drdz=-∫G(0,z)²dz；不是五维测度上的散度。Young给
||G(t)||²_2+nu∫||grad G||²_2 <= nu^-1∫||H||²_2. (152.1)
可对光滑数据空间截断积分，再用能量近似给H∈L²_tL²_3的弱强迫解。对于本轮截断，H和轴向弱导数来自实际正规F；用光滑截断逼近min/positive part、固定正规系数下能量稳定性、146的L¹传播收缩传递。不得把低振幅标签当独立非线性解。

任意固定振幅L>0（单位时间^-1），H_low=min(F²,L²)，H_high=(F²-L²)_+。实际平方源精确分配，Omega_new=Omega_low+Omega_high，均在a零初值并使用同一b。H_low²<=L² F²，而nu∫||F||²_2<=Dphys（物理旋流向量梯度的角向项），故
||Omega_low(t)||₂ <= L sqrt(Dphys(a,t))/nu. (152.2)
对任意轴心球B_R(z0)，其dbar x体积=2R³/3，c_B=sqrt(2/3)，
∫_B |Omega_low(t)| dbar x <= c_B L R^(3/2) sqrt(Dphys(a,t))/nu. (152.3)
常数不依赖b的全局速度/应变、真实生成涡量的浓度或指数占据代理。若乘径向出生权w(r)∈[0,1]，H_low=w min(F²,L²)，同样成立；但本轮优先全平方源分配。截断链式法则 r∂z H_high=1_{|F|>L} S a.e.（等值集上弱导数为零a.e.）。故高标签的真实生成源确切位于高振幅区，而非仅按最终涡量大小分类。

## 3. 定理152B：真实物理传播的无变形Nash时间过滤

记 S_b(t,s) 为实际齐次Omega方程传播子。在物理轴对称标量空间L^p(dbar x)上为正；p=1的收缩即146的eta截面收缩，p=∞的收缩来自最大值原理，p=2由上节无源能量。符号初值利用正性及 |S_b h|<=S_b|h|。对正平滑初值h，三维Nash
||G||₂^(10/3)<=C||G||₁^(4/3)||grad G||₂²
（归一化测度只改变C），令m=||h||₁，y=||G||₂²，y'<=-c nu m^(-4/3)y^(5/3)，积分得到
||S_b(t,s)||_(1→2)<=C[nu(t-s)]^-3/4.
零m情形平凡。先在光滑紧支撑离轴数据中求解，再按密度及收缩扩张。

实际物理伴随P(s)=S_b(t,s)^* phi满足
-P_s-b·grad P-nu L_-1 P=0, P(t)=phi.
此与146截面eta传播的伴随是同一个测试，因为<Omega,P>_3=<eta,P>_dA。对phi∈C_c^∞离轴，P=r²Z由自然五维齐次伴随给出（-Z_s-b·grad Z-nu L5 Z-2UZ=0），轴上P=O(r²)。合法性同147的有界正规系数与带权能量：Z初值为phi/r²光滑紧支撑；权1+r²的五维L²估计给P的物理L²/H¹；可先空间截断再去除。故在反向时间变量，
(1/2)d||P||²_2/dtau +nu||grad P||²_2=0,
因为∫P L_-1 P dbar x=-||grad P||²_2+∫|P(0,z)|² dz且轴迹0。正性与L¹收缩来自原传播L∞收缩的对偶；L∞收缩来自原传播L¹收缩的对偶。因而对伴随也适用相同Nash L¹→L²估计，无b相关常数。由密度/正收缩及对偶延拓到一般L¹和L∞，不假设任意不兼容轴端终端测试在tau=0已满足零轴值。对原传播取中间时刻，前段L¹→L²、后段由伴随对偶L²→L∞，得
||S_b(t,s)||_(L¹→L∞)<=C[nu(t-s)]^-3/2. (152.4)
全部实际时间依赖b保留；不是指定漂移热核的Gaussian off-diagonal估计，不保证轴向空间传播距离。

令 h_R(tau)=min(1,C R³/[nu tau]^(3/2))，C含球体积因子。对于由partial_z H强迫的零初值G（源物理L¹时空可积，在每个正规区间成立），Duhamel、L¹收缩和152.4给
∫_{B_R(z0)}|G(t)| dbar x <=∫_a^t h_R(t-s)||partial_z H(s)||_(L¹_3)ds. (152.5)
对原实际接收测试phi=1_B sgn(Omega_new(t))，|P(s)|<=h_R(t-s) a.e.，亦可由传播对偶直接得到。结合152.3与高源链式法则：
A(a,t,R,z0) <= c_B L R^(3/2) sqrt(Dphys(a,t))/nu
 +∫_a^t h_R(t-s) ∫_{|F|>L}|S|dA ds. (152.6)
这是真实全新生球质量的上界，无151的|U eta|项。漂移作用通过真实传播的能量收缩/时间平滑保留，并非证明|U eta|势小，也不声称它已作为独立PDE渠道结算。高源仍需临界截面总变差，不由物理未加权耗散直接支付。时间过滤较早源的影响，但若早期源量巨大，不能据此断言所有源出生在末端一个抛物窗。

## 4. 定理152C：自适应高振幅阈值与真实同父不交到达

设某正规事件A>nu/12，D=Dphys(a,t)>0（D=0则梯度零且有限能量给u=0，不能为该事件）。取
L_R = nu²/(72 c_B R^(3/2) sqrt(D)).
则低源球质量<=nu/72。取终端phi=1_B sgn(Omega_new(t))，得到真正与全新生符号一致的高源贡献
<phi,Omega_high(t)>_3 = ∫_a^t <P(s),partial_z H_high(s)>_3 ds >5nu/72. (152.7)
并非仅另外寻找一个高源浓度峰值；旧流未删除。定义 e=D/(nu² R)，则
L_R R²/nu = (72 c_B)^(-1)e^-1/2.
由于r²|F|=|Gamma|<=M，所有高源出生点满足
r/R < sqrt(72 c_B M/nu) e^(1/4). (152.8)
因此在同一事件D/R小而新生到达仍达阈值时，必须由接收尺度上极大的F以及更小径向出生范围实际生成。没有推出Gamma本身有正下界：F极大也可伴随很小Gamma。不能从该径向范围推出轴向位置。
由152.5/152.7，
∫_a^t h_R(t-s) ∫_{|F|>L_R}|S| dA ds >5nu/72. (152.9)
这是带原实际终端符号见证的必要高源加权variation下界，并非任意辅助占据的无界。

进一步采用150A的条件首次奇异假设：任意预先给定R_j↓0、h_j↓0、kappa_j↑∞及eps_j↓0。选阈值
L_j=max(kappa_j nu/R_j², 4M/h_j²)>0。
归纳取a_j>t_(j-1)、a_j>T_*-1/j且
Dphys(a_j,T_*) <= min{nu^4/(3456 L_j² R_j³), eps_j nu² R_j}.
其中3456=72² c_B²，确保152.3<=nu/72；有限父物理耗散尾允许此选择。再用150.2选择t_j∈(a_j,T_*)、z_j使A_j>nu/12。I_j=[a_j,t_j]严格时间不交，同一个真实假设奇异父解。高标签H_high,j=(F²-L_j²)_+的源出生于r<h_j/2（若M=0则不可能存在所设奇异事件），与150B的径向近轴出生权p_j²=1于r<=h_j/2精确一致于其高振幅部分。各标签均在各自a_j零初值，旧历史实际保留于父b。对每j，
<phi_j,Omega_high,j(t_j)>_3>5nu/72,
∫_{I_j} h_Rj(t_j-s)∫_{|F|>L_j}|S|dA ds >5nu/72. (152.10)
定义A_j^hi=∫_{I_j}∫_{|F|>L_j}|S|dA ds，B_j^hi=nu∫_{I_j}∫_{|F|>L_j}|S|dbar x ds。由于h<=1及 |S|<=f_z²+F²， 
sum_j A_j^hi=∞，sum_j B_j^hi<=Dphys(0,T_*)<=E0，B_j^hi/(nu²R_j)<=eps_j. (152.11)
实际出生事件保留任意预先R/h/振幅阈值自由度，较151D的先截点后R不同。但不是在151D同一已选事件序列上自动同时成立；没有证明151.10末端物理势是同一高源的物理势。150B的近轴径向权可进一步分配为本稿高源与其低截断源；不要将两份标签当独立容量。真实高源的终端符号为全新生Omega的符号查询，不是signed径向功，更非AH95/96的Xi需求。

## 5. 可直接接回续解的判据与范围检验

对某固定正规a和固定L>0，若
∫_a^T*∫_{|F|>L}|S| dA ds<∞,
则用152.6分割s<=b0<T_*与s>b0：前者在t↑T_*、R↓0时由h_R的正滞后上界趋零；后者由高源variation的时间尾任意小。低源项随R↓0趋零。故150.2被否定，按150.1/150A续解。更一般若152.6高源加权项的lim_{R↓0} limsup_{t↑T*}<nu/9，同理。此为实际高源判据，不要求低振幅源本身截面总变差可积；未确认文献新颖性，也没有证明实际高源满足此前件。

范围检查：固定一个真实纯旋流初值的短时正规基准，源partial_z(F0²)非零，终端t0的全新生截面L¹正（146D还可构造任意大正质量的基准）。标准NS自然缩放u_lambda=lambda u(lambda²t,lambda x)，固定接收R、终端t0/lambda²，则D_lambda=D_base/lambda，L_R(lambda)∝sqrt(lambda)，在基准坐标中的高源阈值 L_R(lambda)/lambda²→0。真实截面源S∈L¹_{t,dA}于基准正规区间；由链式法则及零F处S=0，1_{|F|>L_R(lambda)/lambda²} S→S in L¹。实际同漂移传播收缩给重标度高标签趋全新生标签于终端截面L¹；物理接收球在基准中扩为B_(lambda R)，故高源到达保留正量而D_lambda→0。旧涡量初始0，M随lambda不变，B_hi→0。此不是新奇异解反例，而是既有尺度族在本轮实际高源标签中的明确恢复；即使高源门槛随物理预算升高，也不能仅以未加权物理预算的小性推出高源到达消失。对真实高源总变差需进一步利用旋流自身动力学。

缩放检查：F、L scale lambda²，Omega scale lambda³，S scale lambda⁴；D、R、B_hi scale lambda^-1，A_hi与到达不变；h_R由R/sqrt(nu tau)决定；152.6—11量纲一致。没有对全空间漂移或高阶解范数作一致小性假设。所有证据仅正规区间的解析组合及假设首次奇异的条件抽取。

本轮实际定向检索：Palasek, Quantitative Control of Solutions to the Axisymmetric Navier-Stokes Equations in Terms of the Weak L³ Norm, https://doi.org/10.1007/s40818-023-00156-7 ，介绍Chen–Fang–Zhang的J/Omega能量框架；Gallay–Šverák 2015 https://www.numdam.org/item/CML_2015__7_2_67_0/ 给无旋流截面L¹框架；Palasek 2026 arXiv:2610.29012 https://arxiv.org/abs/2610.29012 给环量临界性及对数判据背景。只核查检索文本的上述具体先例；Nash与截断能量是经典工具。本稿的高源同父抽取、精确标签及组合判据未穷尽新颖性。搜索亦出现尚未独立审查的全局正则性预印本主张，本稿不据此宣布NS已解决。

## 6. 证据边界与下一项

实际BRK state/contract/frontier同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根义务开放、consumers/payments/verified_results空。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale未建立、budget mapping未建立；旧周期分支delta/stagnation仅软信号。本轮未提交Lean或修改生产契约/消费者，完整成本未知，未结清任何根债务。冻结域仍规范化周期瞬时场；保留Ξ v0.11主桥XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01及当前XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）。本稿的time-disjoint high-source arrival不是AH95/96原记录、Xi或Hall的绑定；未证明reciprocal-Xi发散、selector或canonical recovery。128/129静态验收仍开放。

五维：Object同一真实父漂移、实际幅度截断的平方源与原150全新生球到达；Recovery低源的单向物理L²上界、高源实际终端符号贡献及真实时间过滤，不恢复signed径向功或任意代理浓度；Budget低源由物理角向梯度支付，源variation仍临界，时间不交保证高源物理测度不重复，未得独立尺度放大界；History假设首次奇异的真实同父抽取，未构造奇异解、固定z或无限实际已知轨迹；Uniformity估计/阈值尺度正确，未支付高振幅区域源variation。不得宣称已经控制151的|U eta|本身，或同一事件同时满足151D全部额外物理楔条件。

NS-153建议：直接研究高源 H_high=(F²-L²)_+ 的实际自身动力学，不再提高传播范数。优先利用 F_t+b·grad F-nu L5 F=-2UF 或 Gamma的最大值原理，推导对高振幅截断的精确能量/level-crossing余额，检验能否把高源轴向variation绑定到真正高振幅新生/维持成本，并保留[-U]_+与扩散/阈值通量的符号；不得将F大等同Gamma大或已证明净再生。若只得到已知条件、任意源模型或新增不可独立支付的范数，明确范围并停止该子方向。建议独立核验150—152的续解适用域、轴端伴随Nash和源截断极限；不冒称Clay闭合。


并发主轨交接补记：写入前 main 已由 PR #52 更新至 8922a85d8169597eb526c3bc3db40e9c8ad67194；NS-151 原 blob 未变。Ξ v0.12 的 [NS-151 Hall adapter](../cross-record-xi/ns151-physical-potential-hall-adapter-20261129.md) 已明确原物理载体的尺度化 Hall 裕量塌缩、事件尺度归一化后预算发散；本稿的高振幅源到达不提供该桥所缺的 AH 尺度记录、需求比较或统一 Hall。保留 XI-NS151-TO-AH-SCALE-RECORD-BRIDGE-01 与原主目标，不将本稿另行升级为 AH/Ξ 证据。上述数学起点仍为 082d4a2；本次仅在新 main 上保守合入。
