# NS-142：实际同源子午响应的变形形式吸收及自作用闭合

研究日期 2026-11-28（沿用前序研究日期）。数学基准 main 9e84c5c7e2d93b326fda5b0a3242da60fdd0d542；归档基准 082fdfbce0ad0e1d0c8a792cf565ea741c9df6f7。接续 [NS-141](NS-141-local-source-receiver-budget-20261128.md) (blob 5ab5dfde8c66e56ce62ac25d051e31630ae9f437)、[NS-136](NS-136-transport-hodge-multiscale-obstruction-20261128.md) (blob eaa6549bc64fa09c350eda3b39f9359ea3683bb5)、[NS-138](NS-138-local-compensated-compression-20261128.md)。本轮唯一目标是控制 NS-141 已分配的实际同源输运修正/完整同源反馈，而不更换局部二次消费者。证据为本轮解析推导，未新增 Lean、数值或独立同行核验，未认证首创性；条件预算不冒称由基本能量自动支付。

## 1. 证据与对象

实际 BRK 回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 core debts open、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add verified-lemma/current=true，fingerprint 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b，仅五项径向 L² 预算。delta/trajectory/stagnation/value/actions/history 已回读，旧周期分支软停滞信号不裁定本轨；related-debt 无匹配，relations unknown，history/budget mapping not-established；无生产账本写入，成本未知。归档时保留 BRK-01 独立消费者投影核验及其原证据范围，不能由该附属证书认证本文。

定向文献核查：实际打开 Shahmurov, Axisymmetric Navier–Stokes with Swirl: Regularity and Blow-Up Constraints, arXiv:2610.24142v1, https://arxiv.org/html/2610.24142v1 ，§1、§6 Proposition 6.4–6.7、§9。其实际漂移源生成/四次接收者因果伴随及物理能量支付不同于本文局部二次接收者的三维生成速度端点插值；未获得该文献对本文变形形式条件的认证。未穷尽检索，不采用检索中旧版全局正则性主张。下文使用标准 Sobolev、Hilbert 空间复插值与能量估计，不宣称这些方法本身原创。

同一真实光滑轴对称无外力 NS 的紧正规时间段 [a,T]，nu>0；要求轴正则、充分衰减、Hodge 恢复和所有积分合法，可取足够高阶光滑有限能量解及轴上偶光滑的 cutoff chi∈[0,1]。b=u^r e_r+u^z e_z 为物理三维无散度子午速度，f=u^theta,F=f/r,U=u^r/r,Omega=omega^theta/r，A=-L5。物理三维估计统一以 dbar x=dx/(2pi) 归一化，Sobolev 常数按此测度；物理基本能量 E=||u||²_{L²(dx)}/2。N_chi=∫chi²f²drdz，D_chi=∫(|grad(chi f)|²+chi²f²/(2r²))drdz。沿用 NS-141 的局部余额 N_chi'+2nu D_chi=-3∫U chi²f²+B_chi，保留
B_chi=2∫chi D_t chi f²+2nu∫(|grad chi|²-chi chi_r/r)f²。
同一个平方密度源 chi²F² 分配，不更换为 chi² partial_z(F²)；后者有交换项。

## 2. 精确生成速度方程 (142.1)

Omega_chi 解 (partial_t+b·grad+nu A)Omega_chi=partial_z(chi²F²)，Omega_chi(a)=0，采用真实 b。令 omega_chi=r Omega_chi e_theta，h_chi=(chi f)²/r e_r。物理三维方程
omega_chi,t+b·grad omega_chi=(omega_chi·grad)b+nu Delta omega_chi+curl h_chi。
其中角向伸展 (omega_chi·grad)b=U omega_chi；curl h_chi 的 theta 分量为 partial_z[(chi f)²/r]。令 v_chi=curl(-Delta)^-1 omega_chi，取衰减无散度 Hodge 分支；curl v_chi=omega_chi，v_chi 是轴对称无旋流速度，U_chi^act=v_chi^r/r 等于 NS-141 的五维 Hodge 恢复。可反向先解下面投影速度方程，再取旋度并由线性涡量方程唯一性绑定，避免把低频 Hodge 恢复当作默认任意函数均合法。
由 curl(b×omega)=omega·grad b-b·grad omega（b,omega 无散度），及 b×curl v=grad(b·v)-(grad b)^T v-b·grad v，
v_chi,t -nu Delta v_chi+P_Leray[(b·grad)v_chi+(grad b)^T v_chi]=P_Leray h_chi, v_chi(a)=0。(142.1)
这是实际同源线性响应，P_Leray 保留非局部压力约束，不是独立非线性 NS。对一般光滑轴对称子午力 h 定义同一零初值解算子 T_b；在光滑有界漂移及足够正则力上由标准线性能量/抛物理论定义。轴对称子午子空间由绕轴旋转及包含轴线的反射不变性保持。

## 3. 两个变形端点及临界插值

S_b=(grad b+(grad b)^T)/2，S_{rz} 为其子午二阶块，角向特征值 S_{theta theta}=U。q0=[-lambda_min(S_{rz})]_+，q1=U_+。假设固定 delta_i∈[0,1)，可积非负 alpha_i(t)，对 a.e. t、所有 scalar phi∈H¹(R³)，
∫ q_i |phi|² dbar x ≤ delta_i nu ||grad phi||²₂ + alpha_i(t)||phi||²₂，i=0,1。(142.2)
向量测试由分量相加。量词为整个物理空间的二次形式，不仅在接收窗口内。A_i(t)=∫_a^t alpha_i，K_b(t)=exp((A0+A1)/2)/sqrt((1-delta0)(1-delta1))。

对 v=T_b h，物理 L² 能量有
(1/2)(||v||²₂)' +nu||grad v||²₂ = -∫ v^T S_b v+<h,v>。
v 无角向分量，第一项≤∫q0 |v|²。curl 方程的 L² 能量
(1/2)(||omega||²₂)' +nu||grad omega||²₂ = ∫U |omega|²+<curl h,omega>。
omega 只有角向分量，第一项≤∫q1|omega|²；无需对 S_b 求导。由无散度 Fourier 恒等式 ||omega||₂=||v||_dot H¹，||grad omega||₂=||v||_dot H²，且 <curl h,omega>=<h,curl omega>。设 c_i=(1-delta_i)nu，便得
(1/2)(||v||²_dot H^i)' +c_i||v||²_dot H^(i+1) ≤alpha_i||v||²_dot H^i+||h||_dot H^(i-1)||v||_dot H^(i+1)。
乘 e^(-2A_i)，Young、零初值积分，得在任意固定 [a,t]
||T_b h||_{L²_t dot H^(i+1)}≤e^A_i/c_i ||h||_{L²_t dot H^(i-1)}，
||v(s)||_dot H^i≤ e^A_i(t)/sqrt(c_i) ||h||_{L²(a,t;dot H^(i-1))}，所有 s∈[a,t]。
这里 c_i>0，alpha_i≥0，允许取 t 上统一值。

同一线性算子在共同光滑稠密域上的两个有界延拓相容。Homogeneous Sobolev 使用 Fourier 权 |xi|^(2s)，以归一化物理 L² 为基准，所有 s 在此证明的 [-1,2]；按规范分布/齐次空间约定取相容的 Hilbert 插值尺度。时间 L² 权空间复插值 [L²_t dot H^-1,L²_t L²]_(1/2)=L²_t dot H^-1/2，输出同理。轴对称子午子空间是 O(2) 绕轴的旋转和反射对极向量的群平均投影的共同像；投影与 |D|^s 交换，故受限空间亦插值。可先对光滑力证明端点、延拓并插值；实际光滑源在该域或由合法逼近恢复。得到
||v_chi||_{L²(a,t;dot H^3/2)} ≤ K_b(t)/nu ||h_chi||_{L²(a,t;dot H^-1/2)}。(142.3)
对固定终点求值算子同样插值再取 sup_s，得到 sup||v||_dot H^1/2≤K_b(t)/sqrt(nu)||h||_{L² dot H^-1/2}（精确插值分母为 [(1-delta0)(1-delta1)]^(1/4)，此处用更宽松 K_b）。这个额外估计用于§7。

## 4. 完整同源功吸收及旧热修正

g_chi=chi f/sqrt(r)，则 N_chi=||g_chi||²₂，D_chi=||grad g_chi||²₂+3||g_chi/r||²₂/4（NS-138，轴端点合法）。h_chi=g_chi²e_r；||h_chi||_{3/2}=||g_chi||_3² ≤||g_chi||₂ ||g_chi||₆≤ C_S sqrt(N_chi D_chi)。此处以及下文 C_S 是 dot H¹→L⁶ 的常数。C_{1/2} 取适用于向量/矩阵的 dot H^1/2→L³ 常数及其对偶 L^3/2→dot H^-1/2。故 ||h_chi||_{L²_t dot H^-1/2}≤C_h sqrt(M_chi∫D_chi)，C_h=C_{1/2} C_S，M_chi=sup_[a,t] N_chi。
无旋流速度的物理角向导数给点态 |v_chi^r/r|≤|grad v_chi|，故 ||U_chi^act||₃≤C_{1/2}||v_chi||_dot H^3/2。注意原局部 work 用 drdz，恰有 ∫|U_chi^act|chi²f²drdz=∫|U_chi^act|g_chi² dbar x。Hölder 与时间 Cauchy–Schwarz，结合(142.3)，得到
3∫_a^t∫|U_chi^act|chi²f² drdz ds ≤ C_A K_b(t) M_chi(t)/nu ∫_a^t D_chi，C_A=3 C_{1/2}² C_S²。(142.4)
此估计不需要接收者质量正下界，统一于 cutoff、尺度；直接绑定同一个局部耗散（含截断成本）。在 b=0 时 K_b=1，得到相同消费者的无漂移功估计，非替换 NS-135B 的 L¹_t L∞ 整体尾部结论。
NS-141 中 W_chi=U_chi^act-V_chi，三角不等式给
3∫∫|W_chi|chi²f²≤ C_A(K_b+1) M_chi/nu ∫D_chi。(142.5)
它不声称 W 在小变形下必然趋零；优先使用(142.4)以保留 V 与 W 的抵消，不重复收费。
取 Ncrit_act=nu²/(C_A K_b(T))。若 M_chi(t)≤Ncrit_act，代回原局部余额：
N_chi(t)-N_chi(a)+nu∫D_chi≤I_ext(a,t)，
I_ext=∫ B_chi -3∫∫(U_old^act+U_out^act) chi²f²。(142.6)
若 N_chi(a)<Ncrit_act 且首次达到阈值，则 I_ext≥Ncrit_act-N_chi(a)+nu∫D_chi。(142.7)
这是在完整实际漂移的形式预算条件下去掉 W_chi 的独立债务。未控制旧/外源、边界或该形式预算本身。

## 5. 局部可检验的形式充分条件及平移

q=max(q0,q1)，kappa_l^S(t)=sup_z0 ||q||_{L^(3/2)(|z-z0|≤l,dbar x)}，径向与角向不限。若可测 l(t)>0 有 kappa_l^S≤nu/(2 C_S²)，用 NS-138 的轴向平方分解 chi_j，supp 位于半宽 l 的 slab，Σchi_j²=1、Σ|chi_j'|²=π²/(4l²) a.e.。Hölder/Sobolev 逐块求和及 IMS 给
∫q|phi|²≤(nu/2)||grad phi||²₂+π²nu/(8l²)||phi||²₂。(142.8)
故取 delta0=delta1=1/2、alpha0=alpha1=π²nu/(8l²)，K_b(T)≤2exp(π²nu/8 ∫_a^T l^-2)。(142.9)
必须要求该时间积分有统一上界，不能由基本能量直接推出。此充分条件不需全空间 q L^3/2 小性，也不需应变点值 sup 受统一限制；仍要求全体轴向窗口一致，不是仅同源接收窗口内的局部条件。逐时空间形式不需要 cutoff 时间导数。标准 NS 缩放下 q_lambda=lambda²q(lambda²t,lambda x)，l_lambda=lambda^-1 l(lambda²t)，∫alpha_i dt、kappa_l^S、K_b 不变。

z'=z-Z(t) 下实际漂移 btilde=b(t,r,z'+Z)-dot Z e_z，生成速度 vtilde 为 v_chi 的平移，不额外加常速度，力同样平移；方程(142.1)协变，q_i 仅平移，形式前件及实际 signed work 保持。固定实验室无漂移 V 与实际响应之差可能含常平移；共同移动坐标中的热基线为 ∫H K(chi_tilde² F_tilde²)（换回原坐标时有 Z(t)-Z(s) 的平移），纯均匀轴向漂移的移动框架修正为0。此为线性传播协变检查，不把非零均匀速度冒充全空间有限能量 NS。

## 6. 定理142B：基本能量不能支付统一形式预算

固定 delta∈[0,1)，令
a_delta(t)=sup_{phi∈H¹,||phi||₂=1}{∫q0|phi|²-delta nu||grad phi||²₂}。
光滑正规区间下 q0 bounded，a_delta 有限、非负（扩展大尺度测试梯度可任意小），可测性可由可数稠密测试保证。任何(142.2)中对应 delta 的 alpha0 均≥a_delta。
任给 E,nu,T,M>0，存在真正光滑紧支撑初值、全局无旋流轴对称 NS 解，初始物理 E 精确，物理总耗散≤E，而 ∫_0^T a_delta>M。(142.10)
证明：取 ψ=beta z times 光滑紧支撑轴正则 cutoff，内球 cutoff=1。由 v^r=-r ψ_z、v^z=2ψ+rψ_r，内球 b^r=-beta r、b^z=2beta z，S_rz=diag(-beta,2beta)，q0=beta。固定支持于内球且离轴的归一化光滑测试 phi_*，选 beta>delta nu||grad phi_*||²，余量严格正；经典无旋流整体正则性给真实解，C¹ 时间连续性给 0<s0<s1、gamma>0，使固定 phi_* 形式余项≥gamma。
标准 NS 缩放 lambda 后，q0 scale lambda²，phi_lambda=lambda^(3/2)phi_*(lambda x)，测试 L² 不变、梯度平方 scale lambda²；在 I_lambda=[s0/lambda²,s1/lambda²] 上形式余项≥gamma lambda²，单次时间支付≥gamma(s1-s0)，基本动能 E_v/lambda。选择 lambda_k=Lambda q^k、q>sqrt(s1/s0)，Lambda 足够大使 I_k⊂(0,T)、两两不交、能量和<E/2（全部有限）。补一个无旋流紧支撑初值储备精确补足 E。
沿共同轴充分分离各固定有限真实全局无旋流剖面。NS-136 §5：交叉非线性误差在 C_t H^k→0、真实解与速度和在 C_t H^k→0（k≥4，固定有限剖面，常数依赖它们）。其他块的 C¹ 尾部在对应固定观测支撑统一趋零；实际梯度恢复及对称矩阵 min eigenvalue 的 Lipschitz 依赖，使每个缩放、平移测试的形式余量保持≥gamma lambda_k²/2。因初始支撑不交 E 精确相加。真实能量等式成立；对不交时间窗口求和 ∫ a_delta≥m gamma(s1-s0)/2，任意大。证毕。每个 m 不同初值，非无限同父轨迹。
这只否定全空间形式预算能由 E,nu,T、总物理耗散上界统一支付；见证无旋流、h_chi=0、实际同源功也为零，绝不能升级为真实同源反例。它证明必须关注变形与真实生成者的作用，而非所有远处变形。

## 7. 加强：只要求旧流和外源的形式前件（142.11–142.15）

定义实际 b_ext=b-v_chi，即 NS-141 的旧流+外源 Hodge 速度（取同一衰减分支）；它仍依赖实际共同漂移，未被替换为独立无旋流解。b_ext 也是光滑无散度子午速度。由 (grad v_chi)^T v_chi=grad(|v_chi|²/2)，Leray 精确消去，(142.1)化为
v_chi,t-nu Delta v_chi+P[(b_ext·grad)v_chi+(grad b_ext)^T v_chi]=P[h_chi-(v_chi·grad)v_chi]。(142.11)
只要求 b_ext 的 q0,q1 满足(142.2)，不预设 v_chi 自身的变形受控。

P_chi(t)=nu∫_a^t D_chi（此符号为累计耗散，不是之前 P 的带符号生产），X(t)=sup_[a,t]||v_chi||_dot H^1/2+sqrt(nu)||v_chi||_{L² dot H^3/2}。C_e=2 K_{b_ext}(T)，C_N=C_{1/2}³。§3 端点积分及终点求值插值给 T_bext 的 L² dot H^-1/2→X 界 C_e/sqrt(nu)，而
||(v·grad)v||_dot H^-1/2 ≤ C_N||v||_dot H^1/2||v||_dot H^3/2
由 dual Sobolev、Hölder (3,3,3/2)、dot H^1/2→L³ 与 ∇v 的同一嵌入。将真实方程视为 T_bext 对其真实 RHS 的作用，得
X(t)≤C_e C_h/nu sqrt(M_chi(t)P_chi(t)) + C_e C_N/nu X(t)²。(142.12)
若 sqrt(M_chi P_chi)≤nu²/(8 C_e² C_N C_h)，则对固定 t 的 a*=C_e C_h sqrt(M_chi(t)P_chi(t))/nu，所有 s≤t 亦有 X(s)≤a*+(C_e C_N/nu)X(s)²，4(C_e C_N/nu)a*≤1/2。X(a)=0、连续性排除首次达到2a*（a*=0 时力为0或直接小根论证），得 X(t)≤2a*。没有由二次不等式直接选择小根而忽略时间连续性。
以 §4 的真实 work 配对，||v_chi||_{L² dot H^3/2}≤X/sqrt(nu)，||h_chi||_{L² L^3/2}≤C_S sqrt(M_chi P_chi/nu)，得
3∫∫|U_chi^act|chi²f² ≤ 2 C_e C_A M_chi P_chi/nu²。(142.13)

定义 H_chi(t)=sup_{a≤s≤t}(N_chi(s)+P_chi(s))，Theta=nu² min{1/(8 C_e² C_N C_h),1/(2 C_e C_A)}。若 H_chi(t)≤Theta，则 M_chi,P_chi≤Theta、sqrt(M_chi P_chi)≤Theta；对每个 s≤t 应用上述估计，实际同源绝对功≤P_chi(s)。代回原余额得 N_chi(s)+P_chi(s)≤N_chi(a)+I_ext(a,s)，故
H_chi(t)≤N_chi(a)+sup_{a≤s≤t} I_ext(a,s)。(142.14)
若 H_chi(a)<Theta 且首次达到Theta，则 sup I_ext≥Theta-N_chi(a)。(142.15)
代价：以质量+累计耗散的联合阈值替代单纯质量阈值。收益：不预先假设窗口自身生成的变形已受控，只对旧/外源实际速度设形式前件。后者仍依赖完整实际解、全空间形式量词，未由 E 自动支付；不是独立外背景已解完的假设。所有量均尺度临界。边界成本及 I_ext 保持 signed；只使用原局部耗散一次，不另加生成速度耗散作为独立物理支付。

## 8. 裁定及下一步

142A 与§7 给实际同源 work 的条件性吸收，去掉 NS-141 中 W 的独立债务（在明确额外前件下）；142B 否定全空间统一形式剩余的基本能量支付。没有建立无条件小旋流正则性、实际局部奇异性不可再生或同父 first-singular 绑定。NS-143 候选：限定一个实际源窗口及其传播管道，研究外部变形形式前件能否换为源相关的局部估计加可核算远场/边界项。必须同时恢复速度与涡量两个端点的局部化：速度的 Leray/压力非局部项、涡量的真实输运扩散通量；不能只在原 cutoff 内假定 q 小就把外场忽略。若不能支付全域形式量词，明确给出源相关的局部外场障碍，不继续无条件用全局 E 或 sup strain 当成独立支付。成功标准：至少一个具有明确定义的实际 source-to-receiver exterior/collar estimate 或严格的失败作用域。NS-128—129 论文验收仍开放。

跨轨五维：Object=真实轴对称正规解的平方密度源及其物理生成速度、真实局部二次 work；Recovery=同一实际漂移、压力投影、两端点/插值、原局部耗散绑定成立，AH 原生物理窗口/source-fibre 未绑定；Budget=条件性变形形式、局部真实 D_chi 单次支付，外部形式/输入仍开放；History=固定正规 cut 及同源零生响应，142B 各有限族同父但跨族不同初值，非首次奇异无限历史；Uniformity=常数与 cutoff/尺度无关，K_b/外部 K 是明确额外临界预算，基本能量不能统一支付；无生产核心债务结算。保留最新 AH 主目标及 BRK-01 附属核验。
