# NS-149：正外源事件的源相关路径矩、占据成本与有限同父联合预算

研究日期 2026-11-29。基准 main 5715e52161ffdbf2cc1df98fa8525dac0a17b84c；直接源 [NS-148](NS-148-separated-source-positive-work-20261129.md) blob 8d8b54b6c55e9427d0c7301d035fedf15ff46df6，[NS-147](NS-147-signed-adjoint-axis-conjugation-20261129.md) 与 [NS-144](NS-144-conservative-vorticity-hardy-20261128.md)。本轮单一目标：把148的全空间最大速度成本改为实际出生源相关的路径预算，检验能否成为可联合计费的独立物理成本。结果为手工解析候选（未 Lean、未独立同行复核、未认证原创性）：源平均的真实漂移指数矩，出生/加权占据的必要条件，有限同父联合估计，热占据小性充分条件，及真实短时NS对辅助指数占据独立支付的障碍。没有证明正则性、first-singular 同父历史或实际正功无界的新反例。

## 1. 对象与固定消费者

沿用148的同一真实三维全空间无外力光滑轴对称NS正规紧区间 [a,T]、nu>0、充分高阶光滑/衰减、轴正则及原Hodge/伴随合法性。物理归一化 dbar x=dx/(2pi)（轴对称积分 r dr dz）；截面 dA=dr dz。f=u^theta，b实际子午速度，U=b^r/r，eta=omega^theta，Hodge H(eta)=-partial_z(-L5)^-1(eta/r)。E_a=||u(a)||²/2，Dphys=nu∫||grad u||²<=E_a。固定轴心球B_R，chi支撑于B_R、=1于B_(R/2)，beta=1于B_2R、=0于B_3R^c，gamma=1于B_(R+d)、=0于B_(R+2d)^c，d/R∈(0,1] 固定。w_sep=1-gamma²= zeta²；同一实际漂移的生成标签源 S=partial_z(w_sep f²/r)，零生初值，接收者为 chi²f²；W_sep=-3∫_a^T∫H(beta eta_sep)chi²f²dA ds（signed）。N_chi=∫chi² f²dA，D_chi=∫(|grad(chi f)|²+chi² f²/(2r²))dA，P_chi=nu∫D_chi。保留原P_gamma、旧源、总远尾及cutoff，不能把扩大源的临界耗散认成原P_chi，不能以每次重新截点清除已有涡量。唯一所查事件 W_sep>=theta P_chi>0。所有常数C_d可依赖固定 d/R 和截断形状。

## 2. 定理149A：源相关真实路径矩

采用147—148的 Z、A=r²Z、J=r²Q_chi、Y=A/r=rZ。精确 W_sep=∫A S ds dA=∫Y S dbar x ds。真实反向方程
-Y_s-b·grad Y-nu Delta_3Y=(U-nu/r²)Y+J/r, Y(T)=0。
V=U-nu/r²<=|b^r|²/(4nu)<=|b|²/(4nu)。在148的正规适用域先于r>epsilon、|x|<L停止后取极限，得
|Y(s,y)|<=∫_s^T E^b_(s,y)[exp(H_(s,l)/4)|h(l,X_l)|]dl,
h=J/r，X为实际三维扩散 dX=b(l,X)dl+sqrt(2nu)dB_l，
H_(s,l)=nu^-1∫_s^l |b(t,X_t)|²dt。
轴端Y=rZ→0，远边界消失；固定正规区间b,Z有界等条件同148，不要求它们具有跨尺度一致上界。

令 alpha=13/2，m_b(s,y;T)=(E^b_(s,y) exp(alpha H_(s,T)))^(1/6)。证明对任意固定时刻测试 h:
E^b [exp(H/4)|h(X_l)|] <= m_b(s,y;T) (E^0 |h(X_l)|^(3/2))^(2/3). (149.3)
E^0为无漂移参考热扩散；L=dP^b/dP^0在[s,l]的路径密度。在实际漂移测度下 L=exp(M_b+H/4)，M_b=∫ b/sqrt(2nu) dB^b，<M_b>=H/2。使用Holder p=3/2,q=3，将测试拆为 (L^-1 |h|^(3/2))^(2/3) 与 L^(2/3)exp(H/4)，第二因子为 (E^b L² exp(3H/4))^(1/3)。其中 L² exp(3H/4)=exp(2M_b+5H/4)=(exp(4M_b-4H))^(1/2) exp(13H/4)。CS及正规区间的指数鞅期望1给第二因子 <=(E^b exp(13H/2))^(1/6)<=m_b(s,y;T)。正则有界系数保证Novikov，任意可积测试可先截断。若h仅支撑于A，可在第二因子保留1_{X_l∈A}，取得更弱的终点限制矩；本稿联合核算使用全终点矩，不误称只计算连接路径。指数13/2不是最优。

接收强迫仍用148的两个实际角向Hodge界：A_near=B_(R+d/2)，||1_Anear h(l)||_(3/2,3)<=CR D_chi(l)；||1_Anear^c h(l)||∞<=CR d^-4 N_chi(l)。对于出生点 |y|>=R+d，参考高斯密度对near给
(E^0 |1_Anear h(X_l)|^(3/2))^(2/3)<=C[nu(l-s)]^-1 exp(-c d²/[nu(l-s)])||1_Anear h(l)||_(3/2).
用 tau^-1 exp(-c d²/tau)<=C d^-2 exp(-c' d²/tau)，far用sup（或者直接实际E^b exp(H/4)<=m_b），得到
|Y(s,y)|<=C m_b(s,y;T)[(R/d^4)∫_a^T N_chi + (R/d²) exp(-c d²/[nu(T-a)]) P_chi/nu].
因为N_chi<=2R²D_chi，且d/R固定，
|Y(s,y)|<=C_d m_b(s,y;T) P_chi/(nu R).
设 dmu=r|S| ds dA=|S| ds dbar x，则
|W_sep|<= C_d P_chi/(nu R) ∫ m_b dmu. (149.4)
保留同一原消费者；仅使用必要充分上界而非signed work的精确正项。m_b<=exp((13/12)K_b)，因此相对于148可保留更小的实际出生平均；未证明它总是严格小。物理量C_d独立于尺度、源强及具体正规解。

## 3. 定理149B：出生与加权占据的必要代价

q=|S|，令非负辅助物理三维密度 n 满足
n_t+b·grad n-nu Delta_3n=(alpha/nu)|b|² n+q, n(a)=0. (149.5)
n非真实eta标签，也非真实耗散密度。定义
B_birth=nu∫ q ds dbar x=nu mu([a,T]×R³),
C_occ=alpha∫ |b|² n dt dbar x。
对固定正规区间，q∈L¹_{t,x}，b、势有界，正性线性抛物传播存在；可用平滑L¹逼近及Gronwall，轴上无额外边界（这里n为物理三维标量）。实际漂移无散度，Feynman-Kac正的forward density或对偶及质量积分给
∫ n(T) dbar x=∫ E^b exp(alpha H_(s,T)) dmu=∫ m_b^6 dmu,
nu∫ n(T)=B_birth+C_occ. (149.6)
此为精确辅助占据余额；C_occ相当于由源注入的指数倾斜路径的时空速度平方积分。不能把它当真实流体粒子质量或已付物理耗散。Holder 对mu给 ∫m_b dmu<=mu(total)^(5/6)(∫m_b^6 dmu)^(1/6)，代入149.4：
|W_sep| <= C_d P_chi/(nu²R) B_birth^(5/6)(B_birth+C_occ)^(1/6). (149.7)
因此 W_sep>=theta P_chi>0 必有B_birth>0且
B_birth^5(B_birth+C_occ)>=(theta nu² R/C_d)^6. (149.8)
若B_birth<L=theta nu²R/C_d，则 C_occ>=L^6/B_birth^5-B_birth>0。它是正事件对这个上界载体的必要条件；不能反过来从大C_occ推出正功或把必要诊断解释成已识别实际能量转移。B_birth=0则W_sep=0。
q<= w_sep[(f_z)²+(f/r)²]+r|partial_z w_sep|(f/r)²，w_sep∈[0,1]，r|w_z|<=C_d（导数只在固定比例过渡带）。令e_theta=(f_z)²+(f/r)²为真实物理梯度平方的一部分，S_birth为出生权及导数的时空支撑，则
B_birth<=C_d nu∫_{S_birth}e_theta dbar x dt. (149.9)
因此这是局部出生物理预算与路径占据增益的分离，尚未给出独立的局部物理 C_occ 上界。

## 4. 定理149C：有限同父、可不同终端的联合核算

固定一个真实父解于[a0,T0]。有限事件i具有自己的I_i=[a_i,t_i]、R_i、d_i/R_i统一正下界、原接收chi_i、实际出生权w_i、接收者D_i与P_i，以及由该出生权在I_i内零生生成的实际分量（必须单独保留未纳入的旧源及其他真实标签，不可假定重切后所有生成源已清零）。每个 w_i 支撑与接收球具有对应正gap，0<=w_i<=1，r|partial_z w_i|<=C；统一截断形状。q_i=1_{I_i}|partial_z(w_i f²/r)|。这些可以是实际分割的出生标签，也可以是同一源的重复查询；后者须实查下述overlap，不因接收窗口不交而自动支付。令各自 B_i=nu∫q_i，n_i从[a_i,t_i]的q_i生成，C_i=alpha∫_{I_i}|b|²n_i。为比较可将n_i零延拓至a_i之前，并在t_i后按同一齐次占据方程延续到T0；不引入新物理源。

若整个同一父时空的出生权满足
sum_i 1_{I_i}(w_i+r|partial_z w_i|)<=L
（或直接验证sum_i q_i<=L e_theta），则定义固定父辅助密度 n_*：
partial_t n_*+b·grad n_*-nu Delta_3 n_*=(alpha/nu)|b|² n_*+e_theta, n_*(a0)=0。
令 D_theta=nu∫_[a0,T0] e_theta<=Dphys，C_*=alpha∫_[a0,T0]|b|²n_*。
正线性传播给 sum n_i<=L n_*（含各终端的非负齐次尾），故 sum B_i<=L D_theta，sum C_i<=L C_*。对于各事件W_i>=theta_i P_i>0，149.7与离散Holder给
nu²/C_d sum_i theta_i R_i <= sum_i B_i^(5/6)(B_i+C_i)^(1/6)
<= (sum_i B_i)^(5/6)(sum_i (B_i+C_i))^(1/6)
<= L D_theta^(5/6)(D_theta+C_*)^(1/6). (149.10)
C_d统一取上界。该有限联合上界不要求共同终端，不按观察次数自动重复注入源；它要求同一父漂移与真正有界出生权重和导数负载。全外源w=1-gamma²在不同接收窗口可能高度重叠，不能默认L=1。相对于146B的共同终端浓度结果，这里通过实际出生/占据线性比较及原signed work的必要界处理不同终端，但只有带势辅助载体的上界。D_theta由真实能量支付；C_* 未支付，不等于AH/Xi父耗散测度。即使右侧统一有限，sum_i R_i 的有界性也不排除几何收缩无限事件，未得到reciprocal-Xi demand或统一Hall margin。

## 5. 条件性热占据预算及其局域范围

定义同一父区间的参考热占据
kappa_0= sup_{a0<=s<T0,y∈R³} (1/nu)∫_s^T0 (e^{nu(l-s)Delta_3}|b(l)|²)(y)dl。
采用标准时变Khasminskii论证（sup含全部起点时刻）：对非负势H的有序时间积分用Markov性质逐次上界，E^0 H^k/k!<=kappa_0^k。若 (27/2)kappa_0<1，则
sup E^0 exp((27/2)H)<= (1-(27/2)kappa_0)^-1。
由Girsanov在参考测度下L=exp(M_0-H/4)，<M_0>=H/2：
E^b e^{alpha H}=E^0 e^{M_0+(alpha-1/4)H}
<= (E^0 exp(2M_0-H))^(1/2) (E^0 exp((2alpha+1/2)H))^(1/2)
<= (1-(27/2)kappa_0)^-1/2.
故 D_theta+C_* =nu∫ n_*(T0)<=D_theta(1-(27/2)kappa_0)^-1/2，149.10得
sum_i theta_i R_i <= (C_d L/nu²) D_theta (1-(27/2)kappa_0)^-1/12. (149.11)
单事件同样可由B_birth乘此因子控制。该小性为额外临界前件而非基本能量蕴含；可对时间分段使用Markov乘积，但须支付分段数/累计因子。空间尾：对任意L0>0，sup_{\tau>0} heat kernel_{nu tau}(x-y)<=C|x-y|^-3，故kappa_0<=sup_{s,y}(1/nu)∫_s^T0∫_{|x-y|<L0} heat kernel_{nu(l-s)}(x-y)|b(l,x)|²dx dl+C E_a0(T0-a0)/(nu L0³)。常数含归一化角因子；热核用完整dx的概率密度。可用局部加权速度占据加明确能量尾检查，不等同任意空间点附近物理能量小，也没有从不相关的中心推出当前source-owned carrier。标准工具：本轮实际检索 Khasminskii lemma/指数鞅/Girsanov（Hoeksema thesis appendix D.3 https://pure.tue.nl/ws/portalfiles/portal/261388064/20230203_Hoeksema_hf.pdf 的检索文本；Girsanov 教学材料 https://mccorvie.org/files/diffusions_and_pdes.pdf）；以上所需有序积分和指数估计已直接给出，未声称经典工具原创。

## 6. 定理149D：真实短时NS否定辅助指数占据由物理能量独立统一支付

精确范围：固定nu,R,E_*>0，固定d=R/8和148的chi,gamma,beta。存在真实短时光滑轴对称无外力NS纯旋流初值族（均旧Omega(0)=0），初始全局物理能量精确E_*，Dphys(T_j)/R→0，T_j→0，P_chi,P_gamma→0，实际 |W_sep|→0；然而B_birth→0而 nu∫ m_b dmu→∞、C_occ→∞，因此C_*也无独立统一上界。反例否定加权路径代理的独立物理支付，不是实际正事件，更不能由大C_occ推断局部净增长。

证明固定非零光滑紧支撑纯旋流初值 F_0（可取离轴紧支撑），S_0=partial_z(f_0²/r) 在某开集O非零。源-only真实光滑Euler解 u^E 的b^E(0)=0，curl partial_t b^E(0)=S_0 e_theta；故partial_t b^E(0)不可能在O上恒零。取其中一点及离轴紧邻域，选充分小固定正时间，使 |b^E| 与 |S^E|=|partial_z((f^E)²/r)| 同时有严格正下界。由光滑性选一紧空间域 K、较小K0⊂int K、时间区间[s0,s0+tau]（tau>0，T0=s0+tau）；在此保持两项下界，且tau乘统一速度上界小于K0至K边界距离的一半。K可取轴对称torus，也可对单个方位角局部球取完整物理测度，轴对称给同样积分。以标准高阶无黏极限取黏性 mu→0 的同初值真实NS u^mu，在固定正规区间[0,T0]均有统一高阶界并趋u^E，故这些下界、漂移及其一阶导数的统一界保持。此处调用148已经给出前件的光滑无边界无黏极限，而非弱解无黏极限。令 c=nu/mu，u^c(t,x)=c u^mu(ct,x) 精确恢复指定nu。

再自然缩放及沿轴平移：lambda= c² E_base(0)/E_*，x0为轴上z=7R/4，u'_mu(t,x)=lambda c u^mu(c lambda²t,lambda(x-x0))，T'_mu=T0/(c lambda²)。E'=E_*，Dphys'=nu c/lambda∫_0^T0||grad u^mu||²=O(1/c)；lambda≈c²。所有固定基准紧域缩至x0附近（gamma=0、beta=1，出生权1、保持正gap）。对在s∈[s0,s0+tau/2]、y∈K0注入的源点，实际扩散重标度到基准坐标正是 dX=b^mu ds+sqrt(2mu)dB_s。因为tau短及Brownian sup小的概率趋1，路径至T0留在K的概率>=1/2。在这些路径上重标度的 H=mu^-1∫|b^mu|²ds>=c0/mu（c0固定正）。该出生区域S有固定严格下界，其在缩放后dmu的总质量>=c1 c/lambda（S尺度c²lambda⁴，dt dx尺度c^-1lambda^-5）。所以
∫m_b dmu >= c2(c/lambda) exp(alpha c0/(6mu))→∞；
nu∫ n(T'_mu)>=c3 nu(c/lambda)exp(alpha c0/mu)→∞。
B_birth<=C_d Dphys'→0，149.6得C_occ→∞；单事件q<=C_d e_theta故n<=C_d n_*，C_*亦发散。即使使用far终点限制矩，停留K的路径终点仍在beta=1的远区，指数成本可大，接收者查询本身的微小性仍需保留。

实际局部消费者不会由此增长：在重标度基准坐标中，supp gamma与固定初始纯旋流源支撑的距离>=c4 lambda。基准F^mu满足实际五维F方程，漂移/势及其一阶导数统一有界。按148.5同一反向扩散与导数流证明，F^mu及一阶导数在该远区全时<=C exp(-c5 lambda²/mu)（起点至支撑距离减去有界累计漂移；Brownian尾）。变回物理变量仅乘c及lambda的固定幂次，故在固定supp gamma上F'及其一阶导数指数趋零，P_chi,P_gamma趋零且快于任意c负幂，N_chi(0)=0。全局源累计P_zeta<=C c：基准正规解高阶物理范数统一，给N_all,D_c积分统一（如148用角向物理梯度及轴上Sobolev），拉回zeta的导数O(lambda^-1)，D_(zeta_hat f^mu)≤2D_c+C lambda^-2N；幅度时间换算乘c，自然NS缩放下临界P不变。144给实际eta_sep截面L¹<=2P_zeta/(sqrt3 nu)，145截断Hodge-Hardy给 |W_sep|<=12sqrt3 P_zeta P_chi/nu²→0。未控制W_sep/P_chi比值，也不声称反例初始Gamma统一小（全局Gamma通常增长）。该族真实纯旋流初值、固定E、固定R和低物理耗散，但辅助指数代理无界；不能据此否定正事件特定域上更精细的带符号成本界。各成员不同初值，不是同父无限历史。

## 7. 尺度、证据与接续

NS自然缩放下R→R/lambda、N,P,W不变、H,m,kappa_0不变、mu total与B_birth,C_occ,D_theta,C_*均scale lambda^-1；n的物理密度scale lambda²（q scale lambda⁴、方程一致），149.8—11量纲一致。不同时间/尺度的观察权不是同一source occurrence，不作跨记录免费去重。原148的正事件反例不否定149.7；本轮149D否定的是全局指数占据代理作为独立物理预算。没有取得真正未加权局部正事件成本或跨尺度uniform finiteness。不能由必要诊断大值推出正work。固定截点有限正规区间不包含first-singular极限。

实际BRK state/contract/frontier 同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根开放，consumers/payments/verified_results空。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale 未建立、budget mapping not-established；旧周期分支delta/stagnation仅启发，非本轨数学否定。未提交Lean或生产账本，成本未知。保留Xi v0.10主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01 与当前 XI-REDUCED-RECORD-OWNER-LIFT-01；149.10不是AH occurrence、Hall或实际物理父耗散绑定。128/129静态论文验收仍开放。

五维：Object同一真实平方源、原接收者、真实路径和辅助占据；Recovery实际signed work的单向界，保留出生gap，未恢复真实正功/全部非局部作用；Budget出生物理项+辅助占据项，有限有界overlap可联合，不等于物理耗散独立支付；History单父有限正规区间比较，未有first-singular cofinal；Uniformity尺度正确但占据代理不具基本能量一致性，149D给出真实反例。手工解析、未独立审查、未结清NS/Gate P/Xi/BRK。

NS-150建议：按此前阶段计划做144—149承重链独立式审计及下一方向裁定，冻结最小剩余问题：如何对真实正外源work而非任意source占据，保留signed Hodge核、接收者大小/位置和真实传播中的符号，建立尺度临界非重复物理代价；优先以148的真正正事件为压力测试，而不是继续增加指数代理的阶数。若进一步研究，必须明确实际positive occurrence与receiver耗散比例、同父历史、所有前缀及源标签重叠；仅在辅助载体有统一控制时才使用149.10/11，不冒称物理Hall支付。若无新的独立预算或正事件判别，暂停范数重写，优先复核144的短定理和148的完整真实构造。
