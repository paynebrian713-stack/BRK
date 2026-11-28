# NS-133：临界二次源压缩的时间记忆与反对称障碍

2026-11-28（日期沿用本轮研究记录）。基准 main 432569e00f281bd6e900b53b55c39960a7d981e7。接续 [NS-132 复盘](NS-132-route-audit-20261128.md)、[NS-130](NS-130-dynamic-alignment-20261128.md)。本轮为径向主轨一个有界解析推进，不重新激活全局任务。目的：区分真实方程中的源响应余额与仅靠 Hodge/热传播能够推出的历史符号；不重新发明已知 Duhamel 表示。

## 1. 来源、真实证据与范围

实际读取 arXiv:2604.21213v3 https://arxiv.org/html/2604.21213v3 第3、6节，尤其 Theorem 6.1、(6.1)—(6.5)；arXiv:2610.24142v1 https://arxiv.org/html/2610.24142v1 第1、3、5、6节相关段落，尤其 Prop.5.1、(53)—(56)，Prop.6.4、6.5、6.7 与 Appendix A.1。已有实际 drift 下的 Duhamel、source-age、source-receiver 及四次旋流消费者正 newborn source 结果。本稿的 q=2 接收者与该四次消费者不同，不能据 Appendix A 自动迁移符号。未逐条审查两篇全文证明、未做穷尽新颖性检索。以下是本轮自给解析推导与反例，不宣称文献首次。

BRK 实际回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 根债务开放、0 根结算。NS-127 task lean_be87643e2483405aa942262b831b4add current=true，指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；只认证五项径向预算，不认证本文。related-debt 搜索无匹配；history、budget mapping、consumer binding 未建立。旧 periodic-probe 的软停滞信号不是本轨数学否定。未新增 Lean 任务或写生产账本；模型、人工和完整研发成本未知。

## 2. 真实方程的临界储能余额

在同一无外力、轴对称、光滑 NS 的紧正规时间区间 [a,t] 上，要求轴正则、充分衰减、下述加权积分、Hodge 恢复和时间求导合法（不声称任意有限能量弱解自动满足）。抑制角向常数。F=u^theta/r，U=u^r/r，Omega=omega^theta/r，A=-L5=-partial_rr-3/r partial_r-partial_zz。b=(u^r,u^z) 为真实漂移。g=partial_z(F²)。Omega_old 在同一 b 下齐次演化、初值 Omega(a)；Omega_src 在同一 b 下满足
Omega_src,t+b·grad Omega_src+nu A Omega_src=g，Omega_src(a)=0。
psi=A^-1 Omega_src 取轴正则、衰减 Hodge 分支，U_src=-psi_z。令 <v,w>_2=∫vw r²drdz（此处下标2表示权重指数，不是原 dmu L² 记号）。P_src=-∫U_src F²r²=-<psi,g>_2。
自然自伴测度是 r³drdz；在 r²drdz 中，积分分部得到
<v,Aw>_2=B(v,w)+K(v,w)，
B(v,w)=∫[r² grad v·grad w+vw/2]drdz，
K(v,w)=1/2∫r(w v_r-v w_r)drdz。
B 对称正定，K 反对称。轴边界项 r vw 与 r² v w_r 均消失；无穷远边界亦须合法。
E_src=B(psi,psi)/2。由 Omega_src=A psi 得精确式(133.1)
P_src=-E_src' -K(psi,psi_t)-<psi,b·grad Omega_src>_2-nu<psi,A Omega_src>_2。
N=∫f²drdz，f=u^theta；D_c=∫(|grad f|²+f²/(2r²))drdz。P_old=-∫U_old F²r²。NS-132 的 N'+2nu D_c=3(P_old+P_src) 因而给
(N+3E_src)'=3P_old-2nu D_c-3K(psi,psi_t)-3<psi,b·grad Omega_src>_2-3nu<psi,A Omega_src>_2。(133.2)
N 和 E_src 均为 NS 临界量（psi_lambda=lambda psi(lambda²t,lambda r,lambda z)，切点相应缩放）。这不是新增独立耗散预算；最后三项不预设符号。完全冻结 F 的直接源贡献仍是 -B(A^-1g,A^-1g)≤0；与(133.1)的实际累计符号不同。

## 3. 精确时间循环：不对称性有可观察的累计效应

本节至第5节为指定非负平方源的线性源生成模型，不是自洽 NS。首先在 r>0、z 周期2pi、无漂移、nu=0 下构造。取非零实 phi∈C_c^infty((1,2))，chi=r phi，A1=-partial_rr-3/r partial_r+1。径向配对仅用 r²dr。
D=<phi,A1 chi>_2-<chi,A1 phi>_2=∫r(chi phi'-phi chi')dr=-∫r phi²dr<0。(133.3)
alpha(tau)=cos tau-1，beta(tau)=sin tau，tau∈[0,2pi]；两端(alpha,beta)=(0,0)。m(tau)=alpha' A1 phi+beta' A1 chi。
取固定 q=q0²，q0 非负 C_c^infty((1/2,3))，在 m 的共同紧支撑邻域严格占优，使 q≥2|m| 且在该处 q>0。h=F²=q+m cos z≥0；F=sqrt(h) 光滑，因为在 q0 零点邻域之外的扰动为零，F=q0。源 g=partial_z h。零初值 Omega_src,t=g，U_src=-partial_z A^-1 Omega_src=(alpha phi+beta chi)cos z。
P_src=-π<alpha phi+beta chi,alpha' A1 phi+beta' A1 chi>_2。
对角项积分零；∫alpha beta'=π，∫beta alpha'=-π；故
∫_0^(2π) P_src d tau=-π² D=π²∫r phi²dr>0。(133.4)
N_per=2π∫q r²dr>0 恒定，因此累计归一化压缩亦正。该反对称循环不能用只依赖 psi 端点的储能差表示。反向循环改变无黏性累计符号。此处周期背景不是全空间有限能量证据。

## 4. 正黏性、无漂移的强迫热模型

任意固定 nu>0，固定上节径向剖面；t∈[0,2π eps]，tau=t/eps。h_eps=q+m(t/eps)cos z。解 Omega_t+nu A Omega=partial_z h_eps，Omega(0)=0。真实线性响应
U_eps(t)=eps R_eps(tau)cos z，
R_eps(tau)=∫_0^tau A1^-1 exp[-nu eps(tau-s)A1] m(s)ds。
在自然径向 H=L²(r³dr) 中，A1 自伴且≥1；半群强连续及 A1^-1 有界。以 m 的固定两维跨度和有界时间系数得 R_eps→alpha phi+beta chi（H 中一致 tau）。接收者 m 径向紧支撑且离轴，故 r² 配对连续。于是
eps^-2 ∫_0^(2π eps) P_eps(t)dt→π²∫r phi²dr>0。(133.5)
选择足够小但固定 eps>0，累计压缩严格正，N_per 不变。未将粘性储能项假定为非正；证明使用严格极限。

## 5. 全轴向局域化

取非零、非负 eta∈C_c^infty(R)，h_L(t,r,z)=eta(z/L)²[q(r)+m(t/eps,r)cos z]，F_L=eta(z/L)sqrt(q+m cos z)。每个有限 L 的 f_L=r F_L 为真实光滑轴对称有限能量瞬时旋流剖面，Gamma_L=r²F_L 有界。仍在指定源的无漂移线性热方程，非自洽 NS。
在 H=L²(r³dr)，B_r=-partial_rr-3/r partial_r 为四维径向自然自伴非负算子，ker B_r=0（径向调和解 c1+c2/r² 不在 H，除零）。对轴频 xi 定义 K_xi=xi²(B_r+xi²)^-1，K_0=0；由谱定理 ||K_xi||≤1，xi→0 强趋零，xi→±1 强连续。完整热-Hodge 乘子为 exp[-nu(t-s)(B_r+xi²)] K_xi，亦一致有界且在相应频点强连续。
U_L=∫_0^t exp[-nu(t-s)A](-partial_zz A^-1) h_L(s) ds。
q 与 m 的三个轴向频率0,±1分别局域化。以 Plancherel，xi=eps_ax zeta 或 ±1+eps_ax zeta、eps_ax=1/L，乘子强连续及 |widehat(eta²)(zeta)|² 支配收敛，固定 s,t 上
L^-1/2 || exp[-nu(t-s)A]K h_L(s)-eta(z/L)² exp[-nu(t-s)A]K h_per(s)||_{H L²_z}→0，
右端周期函数先经对应离散频率乘子后局域化。范数一致有界（q,m 固定径向紧支撑、时间系数有界），在 s∈[0,t] 积分得 L^-1/2 ||U_L-eta(z/L)² U_eps||→0；t 积分可支配。
P_L=-∫U_L h_L r²drdz。在 H L²_z 中接收者 h_L/r 的范数 O(sqrt L)，Cauchy–Schwarz使 P_L/L 的响应替换误差趋零。慢变周期平均得
P_L/L→(∫eta⁴)/(2π) P_eps，
N_L/L→(∫eta²)/(2π) N_per。
q≥2|m|给 N_L/L≥(∫eta²)(∫q r²dr)/2>0。时间支配收敛得到
lim_{L→∞} ∫_0^(2π eps) P_L/N_L dt=(∫eta⁴/∫eta²) ∫_0^(2π eps) P_eps/N_per dt>0。(133.6)
固定足够小 eps 后取足够大有限 L。结论：任意固定正黏性下，有全空间光滑有限能量非负平方源和零生源生成的线性热-Hodge 响应，累计临界二次归一化压缩严格正。源初始响应仍非正，因为直接瞬时定理未失效。此为有限区间解析反例；不宣称实际 NS 实现、无限累计增长、固定统一时长、耗散扣除后仍正或奇异性。

## 6. 对照自然测度与下一步

同一无漂移线性模型若改用 P3=-∫U_src F²r³drdz，则 A 在自然测度下自伴。P3=-<psi,g>_3=-1/2 d/dt ∫|grad psi|² r³drdz -nu∫|Omega_src|²r³drdz。零生初值给整个区间 ∫P3≤0。这是未归一化的不同消费者，不能用它替换 q=2 的 P_src/N。真实 b 不为零时另有输运项。此对照解释 r² 反对称权重的作用，而不声称它是所有真实正反馈的唯一机制。

精确否定范围：瞬时负源响应 + 非负平方源 + 正黏性热传播 + 全空间有限能量剖面，不足以推出临界二次累计源压缩非正。不同于先前静态近饱和 no-go；不能把指定 F 的时间循环作为真实 NS 反例。仍须证明 F 的实际演化 D_t F+nu A F=-2UF 能否实现/排除该时间反馈。即使给出累计正压缩，也不能自动推出 N+3E_src 增长或无限作用量。

NS-134 候选最小问题：不再给任意 prescribed F，先在纯旋流小幅度初值的弱非线性极限中，固定 F1(t)=exp(-nu t A) F0，Omega2=∫ exp[-nu(t-s)A]partial_z F1(s)² ds；检查其真实热约束下的累计 q=2 源压缩是否必然非正，或有严格正例。若严格反例，再以真实小幅度 NS 解的有限时间强解扰动估计建立 q=2 比值的实际恢复（非零分母、轴上除法、有限时间误差、同一初值及同一 nu，不能只写形式展开）。若非正证明成立，定位首次真正非线性/输运破坏项。单次成功标准：符号定理或精确反例，不以更多抽象预算符号代替。仍须进一步研究临界预算和首奇异同父历史。

跨轨五维：object=同一真实解的二次源余额及明确分离的线性反例；recovery=实际 F 演化、真实 b、源响应、N 归一化及 AH 记录的对应尚未建立；budget=未得新的独立时间预算，原基本耗散和 D_c 不重复支出；history=零生单切点真实公式不保证跨切点源身份/不重复，线性反例无同父 NS 动力学；uniformity=每固定 nu 存在例，无统一尺度持续性或完整正则性结论。未结清 NS、Gate P、Xi 或根债务，NS-128—129 保留。证据为本轮解析证明，未 Lean/数值/独立同行复核。 
