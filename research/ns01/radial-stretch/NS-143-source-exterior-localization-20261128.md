# NS-143：外部变形的源相关局域化

研究日期 2026-11-28（沿径向主轨研究日期）。基准 main 3f761e85ffe0850ea9c4189181ef319546fc781a。直接源：[NS-142](NS-142-actual-source-deformation-absorption-20261128.md) blob 549c8b30f6724d9c7635abd16591e506459f2ade，[NS-141](NS-141-local-source-receiver-budget-20261128.md) blob 5ab5dfde8c66e56ce62ac25d051e31630ae9f437。单一目标：将实际同源响应所需的全空间外部变形形式前件换为源窗口附近的形式预算、显式过渡带及真实远场反馈。手工解析候选，未 Lean、未独立同行复核、未认证首创性。选择固定轴心物理球（不是任意移动或无界径向 slab）；不改变 NS-141 的平方密度源和局部二次 work 消费者。

## 1. 对象和精确分解

沿用 NS-142 的同一光滑无外力全空间轴对称真实 NS 正规区间 [a,T]，nu>0，轴正则、衰减和充分高阶 Sobolev 正则性（所有 Hodge/积分/时间连续性合法）；固定轴上中心，平移为原点，chi(t,r,z) 支撑于固定物理三维球 B_R，0<=chi<=1、轴正则。归一化物理测度 dbar x=dx/(2pi)。f=u^theta，b 子午速度，U=b^r/r，h=chi² f²/r e_r，v=v_chi 为 NS-142 的零初值实际同源生成速度，omega=curl v，b_ext=b-v。所有量依赖同一实际漂移，不把 b_ext 当成独立无旋流 NS。

令 g=chi f/sqrt(r)，N=||g||²₂，D=||grad g||²₂+3||g/r||²₂/4，P(t)=nu∫_a^t D，M(t)=sup_[a,t]N，H(t)=sup_[a,t](N+P)，Q(t)=sqrt(MP)。保留 NS-141 的精确余额
N'+2nu D=-3∫U chi² f² drdz+B_chi，
B_chi=2∫chi D_t chi f²+2nu∫(|grad chi|²-chi chi_r/r)f²。
I_ext(a,t)=∫B_chi-3∫_a^t∫(U_old^act+U_out^act)chi² f²。
该 I_ext 与本稿响应估计的 exterior error 不同，不得混同或认为已付。

由 curl(b×omega) 及 NS-142 (142.1)/(142.11)，在实际解上精确有
v_t-nu Delta v=P_Leray[h+b_ext×omega+v×omega], v(a)=0. (143.1)
P 保留非局部压力；v×curl v=grad(|v|²/2)-(v·grad)v。

## 2. 局部外场无散度延拓与两个形式端点

令 A=A_theta e_theta，A_theta(r,z)=r^-1 ∫_0^r rho b_ext^z(rho,z)d rho，轴上光滑延拓。由 div b_ext=0，partial_z A_theta=-b_ext^r；partial_r A_theta=b_ext^z-A_theta/r。因此 curl A=b_ext；在 B_3R 内 |A|<=C R sup_B3R |b_ext|，|grad A|<=C sup_B3R |b_ext|（包含角向 A_theta/r 项；径向积分段仍在球内）。

取轴正则光滑 beta∈[0,1]，=1 于 B_2R，=0 于 B_3R^c，|grad^j beta|<=C_j R^-j (j=1,2)。定义 B=curl(beta A)=beta b_ext+grad beta×A。B 是轴对称无旋流、无散度的紧支撑速度，等于真实 b_ext 于 B_2R。grad B=beta grad b_ext+R_beta，R_beta 支撑于 2R..3R 且
||R_beta(s)||∞<=C R^-1||b_ext(s)||_{L∞(B_3R)}=:alpha_c(s). (143.2)
B3:=sup_[a,T]||B||_3 <= C R sup_[a,T]||b_ext||_{L∞(B_3R)}，仅需局部数据。

对任一子午速度 c，q_0(c)=[-lambda_min(S_c,rz)]_+，q_1(c)=(c^r/r)_+，S_c=sym grad c。由 min eigenvalue 的 Lipschitz 界及角向特征值，q_i(B)<=1_{B_3R}q_i(b_ext)+alpha_c。要求存在 delta_i∈[0,1)，alpha_i(s)>=0 可积，使 a.e. s、所有 scalar phi∈H¹(R³)：
∫_{B_3R}q_i(b_ext)|phi|² dbar x <= delta_i nu||grad phi||²₂+alpha_i(s)||phi||²₂ (i=0,1)。
这只检查局部系数（测试仍是全空间 H¹）；可由该球内 L^{3/2} norm 的小性 C_S²||q_i||_{3/2}<=delta_i nu 给 alpha_i=0。延拓 B 满足 NS-142 (142.2) 且 alpha_i^B=alpha_i+alpha_c。令
K=exp((∫(alpha_0+alpha_1))/2+∫alpha_c)/sqrt((1-delta_0)(1-delta_1)), C_e=2K
（固定 [a,T] 常数）。调用 NS-142 §3 的真实投影速度 L² 端点与角向旋度 L² 端点及 Hilbert 插值，零初值 T_B 对任何适当轴对称子午力 J 满足
X(T_B J;t):=sup_[a,t]||T_B J||_dot H^1/2+sqrt(nu)||T_B J||_{L²(a,t;dot H^3/2)}
<= C_e/sqrt(nu)||J||_{L² dot H^-1/2}.
此处 T_B 解 w_t-nu Delta w=P_Leray[B×curl w+J]；与142.1 精确等价。无需原 b_ext 在 B_3R^c 的形式条件；仍需局部累计 K 的统一预算。并非把任意时间的局部小性自动延伸到全局。

## 3. 实际过渡带与远场强迫

另取 theta∈[0,1] 同样 =1 于 B_2R、=0 于 B_3R^c；可取 theta=beta。取光滑 kappa∈[0,1]，=0 于 B_4R，=1 于 B_5R^c。定义
G=[b_ext-B+(1-theta)v]×omega,
G_f=kappa G=kappa b×omega, G_c=(1-kappa)G。
G_c 支撑于闭过渡带 2R..5R，G_f 支撑于 B_4R^c。没有遗漏自己生成的远场非线性项；两者都是同一实际 omega 上的分配，非冻结独立外力。精确式
v_t-nu Delta v=P_Leray[h+B×omega+theta v×omega+G_c+G_f]. (143.3)

令 v_F(t)=∫_a^t exp(nu(t-s)Delta)P_Leray G_f(s)ds（实际远场作用的自由 Stokes 响应，非全真实传播子）。定义 d(y)=|y|-3R 对 |y|>=4R，和
F_R(t)=R∫_a^t ∫_{|y|>=4R} |G_f(s,y)|d(y)^-3 dbar y ds. (143.4)
足够光滑有限能量及响应 enstrophy 合法时 G_f∈L¹_{t,x}，也可直接要求加权积分有限；高阶正则性确保用于 w 方程的全域空间量有限。

定理143A：存在绝对 C_F，可使 Z(t)=C_F F_R(t) 同时上界
||v_F||_{L∞_t L³(B_3R)}+sqrt(nu)(||grad v_F||_{L²_t L³(B_3R)}+||curl v_F||_{L²_t L³(B_3R)}). (143.5)
证明：令 H_tau 为三维标准热核；全 Stokes 核 S_ij(tau,x)=delta_ij H_(nu tau)(x)+partial_i partial_j ∫_(nu tau)^∞ H_sigma(x)d sigma。用 Gaussian 导数界、将 sigma 积分在 |x|² 处分段（或变量替换），得 |grad^k S_tau(x)|<=C_k(sqrt(nu tau)+|x|)^(-3-k), k=0,1。用 dbar x 时核的归一化常数吸收于 C。接收点 x∈B_3R，源点 |y|>=4R，|x-y|>=d(y)>=R。每一 s,y 的速度核时间 sup <= C d(y)^-3；一阶核时间 L²(0,∞) <=C/(sqrt(nu)d(y)^3)，因 ∫_0^∞(sqrt(nu tau)+d)^-8 d tau=1/(21nu d^6)。对每个 s,y 先取接收球 L³（体积的三分之一次方 C R）再取时间范数，Minkowski 得(143.5)。常数不含 R、时间长度、远场应变、窗口数。特别 F_R<=R^-2∫||G_f||₁，且
F_R<=R^-2∫||b||_{L²(B_4R^c)}||omega||_{L²(B_4R^c)}ds. (143.6)
后者不以总物理涡量替代生成涡量；尚未支付后者。

旋度的更强估计：curl P G_f=curl G_f，直接使用 Gaussian 导数核 C(nu tau)^-2 exp(-|x-y|²/(C nu tau))；对 0<tau<=t-a，将指数分成两个因子，一个<=exp(-c R²/[nu(t-a)])，另一个的时间 L² 积分仍<=C/(sqrt(nu)d³)（变量替换或扩展到∞）。故
sqrt(nu)||curl v_F||_{L²_t L³(B_3R)}
<= C exp(-c R²/[nu(t-a)]) F_R(t). (143.7)
这不适用于全部 grad v_F：非局部压力导致多项式尾。只称远场自由 Stokes 响应的直接旋度，不声称真实漂移传播整体 Gaussian。

定向文献：Bradshaw–Phelps, Spatial decay of discretely self-similar solutions to the Navier–Stokes equations, Pure Appl. Anal. 5 (2023), 377–407, DOI 10.2140/paa.2023.5.377, arXiv:2202.08352，Lemma 2.1 为经典 Oseen tensor 导数估计；本稿直接由热核证明所用 k=0,1。仅做核估计定向核查（检索返回论文文本），未穷尽局域化文献，不能宣称首创性。

## 4. 真正保留速度压力与涡量端点的局部反馈闭合

令 w=v-v_F，omega_w=curl w。两者仍无散度轴对称子午速度（旋转和反射保持）；w(a)=0。由(143.3)和 v_F 定义精确得
w_t-nu Delta w=P_Leray[B×omega_w+J],
J=h+G_c+B×curl v_F+theta v×omega. (143.8)
因此速度 L² 能量仍是 NS-142 的 -∫w^T S_B w 和 <J,w>。旋度方程为
partial_t omega_w+B·grad omega_w=(omega_w·grad)B+nu Delta omega_w+curl J；
角向伸展正是 U_B omega_w，源包含 curl G_c、curl(B×curl v_F)、curl(theta v×omega)。没有删去 cutoff 导数、实际输运扩散或压力；不在人工有界域上假设零通量。v_F 自由 Stokes 部分与 w 相加精确恢复整个实际传播。不是只局域化一个端点。

设 C_*>=1 统一覆盖 dot H^1/2→L³、dot H^3/2→grad/curl in L³ 及 dual L^{3/2}→dot H^-1/2，C_N=C_*³。令 C_S 为 dot H¹→L⁶，C_h=C_* C_S，C_W=3 C_S C_*。X(t)=X(w;t)，Y(t)=X(t)+Z(t)。由(143.5)及 Sobolev，
||v||_{L∞ L³(B_3R)}<=C_*Y，
||curl v||_{L² L³(B_3R)}, ||grad v||_{L² L³(B_3R)}<=C_*Y/sqrt(nu).
由于 theta 支撑于 B_3R，dual Sobolev + Hölder：
||theta v×omega||_{L² dot H^-1/2}<=C_N Y²/sqrt(nu)；
||B×curl v_F||_{L² dot H^-1/2}<=C_* B3 Z/sqrt(nu)（可用143.7改进其中的旋度因子）。
NS-142 的同源 h=g² e_r 给 ||h||_{L² dot H^-1/2}<=C_h sqrt(MP/nu)；||g²||_{L² L^{3/2}}<=C_S sqrt(MP/nu)。

定义实际 exterior error
E_R(t)=C_e/sqrt(nu)||G_c||_{L²(a,t;dot H^-1/2)}+(1+C_e C_* B3/nu)Z(t). (143.9)
E_R 非负、连续非减（固定 T 的 C_e,B3，Z=C_F F_R）。注意它是源生成响应相关诊断量，不等于物理能量，不是已独立支付的 NS 输入。
应用 T_B 得
Y(t)<=C_e C_h Q(t)/nu+E_R(t)+(C_e C_N/nu)Y(t)^2. (143.10)
设 L(t)=C_e C_h Q(t)/nu+E_R(t)，c=C_e C_N/nu。如果 4c L(t)<=1/2，则对所有 s<=t，Y(s)<=L(t)+cY(s)^2。Y(a)=0，Y 连续；若 L(t)>0，首次达到2L(t)将有2L<=L+4cL²<=3L/2，矛盾。L=0 用连续性排除首次进入 Y>=1/c。故 Y(t)<=2L(t)。
因为在源球内 |U_v|=|v^r/r|<=|grad v|，Hölder 和时间 Cauchy–Schwarz 得
3∫_a^t∫|U_v|chi² f² drdz<= C_W Q(t)Y(t)/nu
<= (2 C_W C_e C_h/nu²)M(t)P(t)+(2 C_W/nu)Q(t)E_R(t). (143.11)

定理143B（条件性的局部同源吸收）：固定常数
Theta_R=nu² min{1/(16 C_e² C_N C_h),1/(4 C_W C_e C_h)},
epsilon_R=nu/(16 C_e C_N)。
若 H(t)<=Theta_R 且 E_R(t)<=epsilon_R，则所有 s<=t 有 4c L(s)<=1/2（M,P<=H）。(143.11) 第一项<=P/2；第二项用 Young <=P/2+2 C_W² M E_R²/nu²。代回原局部余额：
N(s)+P(s)<=N(a)+I_ext(a,s)+2 C_W² M(s)E_R(s)^2/nu², s<=t. (143.12)
所以
H(t)<=N(a)+sup_[a,t] I_ext(a,s)+2 C_W² M(t)E_R(t)^2/nu². (143.13)
若 H(a)<Theta_R、t* 是首次达阈值且 E_R(t*)<=epsilon_R，则
sup I_ext(a,s)+2 C_W² M(t*) E_R(t*)²/nu²>=Theta_R-N(a), s∈[a,t*] 的 sup。 (143.14)
若先触及 epsilon_R，只得到新的实际 exterior feedback 事件，不能宣称自源吸收已继续成立。这里原 P 仅作一次支付；新增 E_R² 项仍是明确外部诊断，不是独立能量预算。I_ext 是旧/外源对旋流接收者的直接 work 加原 cutoff B_chi；E_R 是旧/外场及远场自响应对 v_chi 传播的间接作用，两者不同，未提供任何联合独立付费或 Hall margin。

## 5. 真实涡量尾部：下一步的精确起点

取固定轴正则 zeta=0 于 B_R 邻域、=1 于 B_2R^c，grad zeta 支撑于中间；curl h 在 zeta 非零区域为0。直接用实际生成旋度方程 omega_t+b·grad omega=(omega·grad)b+nu Delta omega+curl h，测试 zeta² omega（物理无散度 b，omega 角向）：
(1/2)d/dt||zeta omega||²₂+nu||grad(zeta omega)||²₂
=∫ U zeta²|omega|² +∫ zeta b·grad zeta |omega|²+nu∫|grad zeta|²|omega|². (143.15)
左端零初始，未控制右端正伸展及实际外输运/扩散漏出。此是实际生成涡量而非自由 Stokes 的远场传播；不能因143.7 即将(143.15)右端支付。下一候选 NS-144：对(143.9)的 G_c 与 F_R 建立独立于目标 Y/E_R 的传播或返流控制；优先以(143.15)的分区/加权涡量通量和 b×omega 的尺度临界局部配对查是否能得到 E_R<=o(1)*nu+已支付源耗散的可吸收项，或构造满足同一真实源与局部形式预算却有强 exterior return 的严格反例。必须避免用待证全局 response norm 支付自身。任意 moving tube、跨窗口非重复和 first-singular 同父尺度链均未实现。

## 6. 缩放与证据裁定

NS 缩放 lambda：R→R/lambda，b,v→lambda b,v，omega→lambda² omega，G→lambda³ G；F_R 的 R d^-3、dt dx 与 G 因子相消；B3、Z、E_R、Y、M、P、Q、K 和阈值均临界不变（nu 固定）。alpha_i、alpha_c→lambda² alpha_i(lambda²t)，累计量不变。没有从固定 E 推出这些量在首次奇异尺度统一有界，也没有否定 NS-142B 全空间形式 no-go。真实无源 h=0 则 v=omega=G=0，源相关反馈精确零，不受远处无关应变大小直接支配；非零源仍需真正传播控制。

BRK 实际 state/contract/frontier：NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates，consumers/payments/verified_results 空，五根义务 not-individually-certified。scope 规范化周期光滑瞬时场，不覆盖本全空间真实 NS；related-debt 文本无匹配，joint-budget unknown singleton，无证书边/settlement；history real dynamics/infinite scale/cross-component binding not-established；budget mathematical_bound_mapping not-established、general sharing not-supported。本稿不提交生产契约、消费者、预算或 Lean 目标，不升级前序历史证据；成本未知。未重核 NS-127（本证明不依赖其径向五项 L² 预算）。

五维边界：Object=同一真实正规源、生成速度、原局部二次接收者；Recovery=无散度延拓、两个端点及实际 pressure/curl/exterior feedback 精确恒等，未恢复 AH source ownership；Budget=局部形式/延拓成本+实际 collar/far 误差、原耗散单次使用；外部误差支付尚依赖真实 response，未形成 a priori 独立支付；History=单固定正规截点、同一历史，不覆盖首次奇异无限族；Uniformity=核和小参数式尺度不变，K/B3/E_R 仍需实际统一控制，固定球条件不覆盖一般移动窗口。当前仅手工解析条件性估计/债务窄化，未结清 NS、Gate P、Xi 或 BRK 核心债务；保持 Xi 主目标 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01，不在本轮另启跨轨任务。NS-128—129 论文验收仍开放。
