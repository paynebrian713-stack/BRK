# NS-145：实际外源近场浓度、物理远场与窗口边界支付

研究日期沿用 2026-11-28 径向主轨。基准 main c17c994ce13d2a2242036423bc04bf4896e75a55。直接源：[NS-144](NS-144-conservative-vorticity-hardy-20261128.md) blob c65f4fb7e24aad85498216f8c8fa56ab6265b188；[NS-1—144 复盘](NS-1-144-route-review-20261128.md) blob 6ecbe6d1499920b75b7c60573dc806e54c565a0f。单一目标：以同一实际 q=2 局部接收者缩小 I_ext 的未知部分，不恢复全速度，不改变 Ξ 主桥。手工解析候选，未 Lean、未独立同行审查、未认证首创性。

## 1. 冻结对象及原余额

同一真实三维全空间无外力光滑轴对称 NS 的正规紧区间 [a,T]，nu>0，轴正则、足够衰减/高阶正则，源分量 Hodge 恢复、Kato 与积分合法如 NS-144。所有量来自同一真实漂移 b；不在重切点免费清除旧源。dbar x=dx/(2pi)；所有物理三维范数下文用此测度；E_a=||u(a)||_2²/2，Dphys(t)=nu∫_a^t||grad u||²，能量等式给 Dphys<=E_a。eta=(curl b)^theta=partial_z b^r-partial_r b^z；Omega=eta/r；f=u^theta，U=b^r/r。E_a 是归一化物理能量，不是省略角因子之前的完整 dx 能量。

固定轴心球 B_R（中心取原点），取轴正则径向球截断 chi∈[0,1]，=1 于 B_(R/2)，=0 于 B_R^c；选 chi=cos(pi/2*平滑阶跃)，使 sigma=sin(同一参数) 光滑且 chi²+sigma²=1。|grad chi|<=C/R、|chi_r/r|<=C/R²，sigma 也有同类导数界。g_chi=chi f/sqrt(r)，g=f/sqrt(r)，N_chi=||g_chi||²=∫chi²f²drdz，D_chi=||grad g_chi||²+3||g_chi/r||²/4，P_chi=nu∫D_chi。原 NS-141/144 余额完整保留：
N_chi'+2nu D_chi=-3∫U chi²f²drdz+B_chi，
B_chi=2∫chi (b·grad chi)f²drdz+2nu∫(|grad chi|²-chi chi_r/r)f²drdz。
固定截断没有时间导数；推广移动窗口须另付 2∫chi chi_t f²。

eta=eta_old+eta_chi+eta_out，旧分量初值 eta(a)，其余初值0，均由同一真实保守涡量方程
eta_t+div_(r,z)(b eta)=nu[partial_r(eta_r+eta/r)+eta_zz]+partial_z(w f²/r)
演化，生成权 w 分别为 chi²、sigma²；旧源 w=0。由线性唯一性分解精确成立。记 H 为线性衰减轴对称 Hodge 的 U 恢复（输入 eta），取固定光滑轴正则 beta=1 于 B_2R、0 于 B_3R^c、0<=beta<=1，导数尺度为 R^-j。
U=H(beta eta_chi)+H(beta eta_old)+H(beta eta_out)+H((1-beta)eta). (145.1)
这是改变估计分组而非改变消费者：远场保留总 eta，不能把基本能量界分别施加给其源标签。无符号取消假设。

## 2. 定理145A：总涡量远场由真实物理能量控制

U_far=H((1-beta)eta)。对 x=(r,z)∈B_R，源 y=(rho,z')，s=|y|，定义 d²=r²+rho²-2r rho cos(theta)+(z-z')²。由 NS-144 的五维 Newton 表示，远场核（相对 d rho dz'）为
K_R(x;y)=3/(2pi) (1-beta(y)) rho² ∫_0^pi sin²(theta)(z-z')/d^5 dtheta。
符号对应 U=-partial_z(-Delta_5)^-1(eta/r)；以下只用绝对值。s>=2R 时 d>=s/2，rho<=s，|z-z'|<=d。因而
|K_R|<=C rho s^-3，|partial_rho K_R|+|partial_z' K_R|<=C rho s^-4。
第二式包括 beta 导数，其支撑 2R<=s<=3R，R^-1<=3/s；rho² 的导数给 2rho，角核导数由 |grad d|<=1 控制。无远场轴奇性：rho=0 处 K_R=0。上述角核公式先对紧支撑光滑 eta；对一般 eta∈L² 用空间截断，NS-144 的 grad Hodge L² 收敛与核的 Cauchy–Schwarz 可识别同一恢复。无需假设总 Omega 有全局 L¹。

直接配对用 dbar x 的权 rho：
|∫ K_R eta d rho dz'| <= ||eta||_2 (∫_{s>=2R}(K_R/rho)^2 rho d rho dz')^(1/2)
<= C R^-3/2 ||eta||_2。
利用实际 eta=curl b 的 theta 分量，在半平面分部积分：
∫ K_R eta = -∫ (partial_z' K_R)b^r +∫(partial_rho K_R)b^z。
轴项为0。无穷远可先加大尺度截断再取极限，新增导数配对由 b∈L² 与核尾衰减消失。故同样以加权 CS 得 C R^-5/2 ||b||_2。统一于 B_R：
||U_far||_∞ <= C min(R^-5/2 ||b||_2, R^-3/2 ||eta||_2). (145.2)
这里 ||eta||_2=||curl b||_2<=||grad u||_2。于是累计：
∫_a^t||U_far||_∞ <= C min((t-a)sqrt(E_a)/R^(5/2), sqrt((t-a)Dphys(t)/nu)/R^(3/2)). (145.3)
以实际总场支付，不推导 eta_out 或 eta_chi 各自远场的物理能量界。局部 vorticity/velocity 截断恢复已有经典先例；定向检索 A Note on Local Regularity of Axisymmetric Solutions to the Navier–Stokes Equations, DOI 10.1007/s00021-022-00667-6，检索文本明确展示涡量局部化、Newton 逆和速度 cutoff 项。未逐条核对其全部定理；不声称145A或方法本身首创。

## 3. 定理145B：真实 cutoff 成本的独立上界

运输项绝对积分 <= C/R ∫_a^t ||b||_3 ||g||_2 ||g_chi||_6 ds。三维 Holder 与 Sobolev：
||g_chi||_6<=C sqrt(D_chi)，||g||_2²<=||f||_2||f/r||_2，
||b||_3²<=C||b||_2||grad b||_2。
轴对称物理向量梯度的角向项给 ||f/r||_2<=||grad u||_2，且 ||grad b||_2<=||grad u||_2；故 ∫ ||b||_3²||g||_2² <= C E_a Dphys/nu。时间 CS 得运输项 <= C/(nu R) sqrt(E_a Dphys P_chi)。Young 分配精确选 <= P_chi/4 + C E_a Dphys/(nu²R²)。

扩散项绝对积分 <= C nu/R² ∫_a^t||g||_2² ds <= C sqrt(nu(t-a) E_a Dphys)/R²，仍用 ||f||_2<=sqrt(2E_a)、时间 CS 与角向物理梯度。
因此
∫_a^t B_chi <= P_chi(t)/4+C_R(t), (145.4)
C_R(t)=C[E_a Dphys(t)/(nu²R²)+sqrt(nu(t-a) E_a Dphys(t))/R²]. (145.5)
固定截断类 C 一致；可选充分大的统一常数，使 C_R 非减。已保留 signed 原余额，但用绝对值上界支付；没有宣称边界非正。只消耗原临界 P_chi 的1/4，剩余用独立物理数据上界。基本能量可同时用于数学估计，不是给多个窗口重复生成可消费容量。

## 4. 定理145C：近场外源浓度条件下的局部闭合

定义 L_R(t)=∫ beta|eta_out|drdz，ell_*=nu/72，p_*=nu²/(12sqrt(3))。近场外源由144.4及三维 Hardy：
3∫ |H(beta eta_out)|chi² f² drdz<=18 L_R(t)D_chi(t)。
故若 sup_[a,t] L_R<=ell_*，累计 <=P_chi/4。近场同源也由同一个 Hardy 证明，||beta eta_chi||_(L¹ drdz)<=2P_chi/(sqrt(3)nu)，故累计 <=6sqrt(3)P_chi²/nu²；不是由完整 U_chi 的绝对功反推其任意截断。若 P_chi<=p_*，此项<=P_chi/2。

固定 a 的旧 Omega 分量满足齐次 D_t Omega_old=nu L5 Omega_old。物理 dbar x 的 L² 收缩（L5=Delta_3+2r^-1 partial_r，附加轴迹非正）、L∞ 最大值原理，均在正规适用域成立。用144.4 的三维 |x-y|^-2 核近远分割，对 beta Omega_old 同样成立：
||H(beta eta_old)||∞<=C||Omega(a)||_2^(2/3)||Omega(a)||∞^(1/3)=O_a，
其中若某范数0则对应分量0。旧流标准估计已在前复盘登记，不宣称原创。

记 A_R(t)=N_chi(a)+C_R(t)。令 k_R(s)=3[O_a+C min(R^-5/2 sqrt(E_a),R^-3/2||grad u(s)||_2)]，由145A 取常数使 k_R 支配旧/总远场功的 N 系数。令
K_R(t)=C(t-a)||Omega(a)||_2^(2/3)||Omega(a)||∞^(1/3)+C min((t-a)sqrt(E_a)/R^(5/2),sqrt((t-a)Dphys(t)/nu)/R^(3/2))
为∫k_R 的非减上界。
在 P_chi<=p_*、sup L_R<=ell_* 时，原 N'+2nuD_chi 积分中的吸收份额依次为同源1/2、近外源1/4、cutoff1/4，合计1，不重复；得
N_chi(s)+P_chi(s)<=A_R(s)+∫_a^s k_R N_chi。
令 H=N_chi+P_chi>=N_chi，用积分 Gronwall H(s)<=A_R(s)exp(K_R(s))。若 A_R(t)exp(K_R(t))<p_* 且 sup_[a,t]L_R<=ell_*，P_chi(a)=0、连续性排除首次达到 p_*：届时 H>=p_* 与上述界矛盾。结论
N_chi(t)+P_chi(t)<=A_R(t)exp(K_R(t)). (145.8)
在此输入条件下 P_chi 小性是结论，非新的独立前件。亦可对全 [a,t] 取 sup H。若 A_R exp(K_R) 严格小于 p_* 而 H 首次达到 p_*，则在该时刻之前或当时 L_R 必曾超过 ell_*；由于 L_R(a)=0 且紧支撑 beta 下连续，存在首次到达 ell_* 的时刻。未证明一定出现 H 事件，亦未证明该阈值为 epsilon-regularity 判据。

## 5. 定理145D：分离远离轴线出生的源与实际近轴输入

进一步缩小 L_R 债务。选 rho_0=R/8，轴正则径向柱 cutoff q(r)=0 于 r<=rho_0、=1 于 r>=2rho_0，p(r)^2+q(r)^2=1，p,q 光滑，均以 sin/cos 构造。另取轴心球 cutoff psi=1 于 B_3R、0 于 B_4R^c、xi²+psi²=1，psi,xi 光滑。外源平方权精确分成三个：
w_perp=sigma² q²，w_adj=sigma² p² psi²，w_rem=sigma² p² xi²。
四个源标签 chi²,w_perp,w_adj,w_rem 之和为1；实际生成 eta_out=eta_perp+eta_adj+eta_rem，同一漂移及零初始。这里标签描述源出生的位置，不表示生成涡量此后仍支撑在那里。

远离轴线出生的源：由于 q 不依赖 z、w_perp<=1、支撑 r>=rho_0，且 |partial_z w_perp|<=C/R，源的截面总变差
∫|partial_z(w_perp f²/r)|drdz
<= ∫ [2w_perp |f f_z|/r²+|partial_z w_perp|f²/r²]dbar x
<= (rho_0^-1+C/R)||grad u||²
<= C/R||grad u||²。
第一项在 r>=rho_0 用 2|f/r||f_z|<= (f/r)²+f_z²；二者是物理梯度项。应用144A的 Kato、零初生及轴端非正，得
||eta_perp(t)||_(L¹ drdz)<= C Dphys(t)/(nu R). (145.9)
这是整个后续历史总变差上界，允许该涡量被搬运至轴；不需追踪其后续位置。

近轴邻接源：chi_adj=sigma p psi，P_adj=nu∫D_(chi_adj)。144.3 给 ||eta_adj||_(L¹ drdz)<=2P_adj/(sqrt(3)nu)。其出生区位于 r<=R/4、B_4R 内、B_(R/2) 外；不是当前接收者的 D_chi，也未由物理 E 自动支付。

近轴远源：w_rem=0 于 B_3R，因而其直接源项在 beta 支撑上消失。对实际 eta_rem 的 Kato 测 beta，保留输运与扩散的 adjoint：
J_rem(t)=∫_a^t∫|eta_rem|[b·grad beta+nu(Delta_2 beta-r^-1 beta_r)]_+ drdz ds，
其中 Delta_2=partial_rr+partial_zz。轴通量非正，初始为0，所以 ∫beta|eta_rem|<=J_rem；J_rem 支撑在 B_3R\B_2R 的过渡带，是真实生成标签进入 beta 的非负净输入上界，不是源项或精确带符号通量。没有假设远处涡量保持在原处，也没有用无漂移 Gaussian 代替实际传播。
三项相加：
L_R(t)<= C Dphys(t)/(nu R)+2P_adj(t)/(sqrt(3)nu)+J_rem(t). (145.10)
若 A_R exp(K_R)<p_* 而 H 首次达 p_*，则由§4和单调性，必须有
C Dphys/(nu R)+2P_adj/(sqrt(3)nu)+J_rem >= nu/72
（对该首次 H 时间，或此前实际 L_R 首次达 ell_* 的时间）。这是必要输入的量化分离，不是实际 work 下界。若第一项<=nu/144，则后两项合计>=nu/144。没有完成 P_adj 或 J_rem 的独立一致控制。可用相同 cutoff 族平方分解核算，sum D_(chi_i)=D_c+∫ f² sum|grad chi_i|²drdz，sum B_(chi_i)=2nu∫f² sum|grad chi_i|²；因此各局部 D 含 cutoff 成本，不可作为新独立物理耗散相加。真实 η 标签可用于记账，但尚未建立 AH physical occurrence identity / Hall 预算。

## 6. 缩放、证据及下一项

全部估计在 NS 自然缩放 u_lambda=lambda u(lambda²t,lambda x) 下量纲一致，nu 固定，R->R/lambda、时长->lambda^-2、E_a 与 Dphys->lambda^-1，N、P、L_R、J_rem、A_R、K_R 不变。该一致性不是从固定全局 E_a 得到 shrinking R 时的统一小性；145.3/5/9 明确含 E/R、Dphys/R 类临界比。固定截点 a 时旧数据有限，不保证 a 趋奇异终时时一致。固定轴心球条件不自动迁移移动 tube。没有构造反例，也没有独立控制 near-axis adjacent production 或 actual arrival；145.10 是带具体剩余量的上界，不证明 NS 正则性。文献只定向核查上述局部恢复及前稿经典 Kato/Hardy，未穷尽新颖性。

实际 BRK 读取 state/contract/frontier：NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5 root debts open，consumers/payments/verified_results 空。related-debt 文本无匹配，joint-budget unknown、relations 空，history real dynamics/infinite scale 未建立，budget mapping 未建立。NS-127 lean_be87643e2483405aa942262b831b4add 实际 current=true，仅五个径向因子 L² 归属/界，不覆盖145；未提交新 Lean 或生产账本，成本未知。当前契约仍为归一化周期瞬时场。保留 Ξ v0.8 主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01 与前置 XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01，未改变主任务选择或宣布跨轨迁移。静态128/129仍开放。

五维：Object 同一真实固定截点、平方密度标记与局部 q=2 接收者；Recovery 只恢复径向功、总场远尾及实际标签近场上界，不恢复全速度、压力或跨记录 identity；Budget 明确从同一物理能量支付总远尾/边界/离轴源，原P吸收总份额1，余量 P_adj/J_rem 与物理局域小性仍开放，不能重复计费；History 同父有限正规区间，未重置旧源或证明无限历史；Uniformity 常数/缩放一致，但缺少缩尺度时输入的实际一致性。

NS-146 候选：固定同一真实父解和截点，研究145.10中近轴邻接源 P_adj 与远源到达 J_rem 的联合支付。优先尝试有界重叠空间分割下的 actual source generation/transport 对偶或守恒通量；将远源出生与后续实际到达区分，检验能否以物理局部时空预算或独立临界量给统一上界，或者给出真实 NS 的失败作用域。不得把 J_rem 当成已知能量，不用全局粗临界耗散上界假设替换所求，不以重复时间 re-cut 清零旧源；不把空间标签的分割直接称为 Ξ occurrence 非重复支付。若只得到指定漂移反例或条件估计，明确范围。
