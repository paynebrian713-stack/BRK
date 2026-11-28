# NS-135：临界源记忆的耗散预算及全部未来响应

日期：2026-11-28。基准 main 4253de919fb24cc8383402581bc689a81f9c0b8f。接续 [NS-134](NS-134-pure-swirl-compression-reversal-20261128.md)、[NS-133](NS-133-source-memory-skew-20261128.md)、[NS-132](NS-132-route-audit-20261128.md)。本轮有界推进：停止扩大正压缩反例，检查生成者自身耗散能否支付归一化响应，不要求接收者质量有正的统一下界。结果为手工解析证明、标准热核/二维 GN/积分工具的应用；未新增 Lean、符号或数值运行，未作独立同行核验或穷尽首创性检索。全局任务仍以 STATUS 为准。

## 1. 来源、对象与当前证据

NS-134 在热约束与小幅度真实纯旋流解中证明累计符号反转，不证明净能量增长。本文用绝对响应上界控制正收益，非把 signed 消费者替换为已结清的 unsigned 消费者。定向文献核对：实际打开 Shahmurov arXiv:2604.21213v3 (2026-09-03), https://arxiv.org/html/2604.21213v3 ，摘要、§1 (1.4)—(1.10) 的加权旋流及 signed action；arXiv:2610.24142v1 (2026-10-16), https://arxiv.org/html/2610.24142v1 ，摘要、§1 (2)—(6) 的实际源生成 current 和四次旋流净生产条件。不同消费者，不把已有 quartic 条件当成本文 q=2 热响应估计的证明；未逐条复核两篇全文或认证原创性。

实时 BRK：NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、五根债务开放、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add，verified-lemma/current=true，指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；只认证五项径向 L² 预算，不覆盖本稿。旧 periodic-probe delta/trajectory/stagnation 回读无根结算、软 representation-churn 等信号不裁定本轨；related-debt 无匹配不证明无关。real dynamics、budget mapping、consumer binding 未建立。无生产账本写入；完整人工/模型成本未知。

统一 X=(y,z)∈R^4×R=R^5，r=|y|，A=-Delta_5，H_t=e^(-nu t A)，nu>0，K=-partial_zz A^-1（Fourier 乘子 xi_z²/|xi|²，原点取0）。轴对称指 y 旋转不变，抑制共同 |S^3| 和物理角向 2pi。自然 lifted 测度为 r³drdz；q=2 接收者测度为 r²drdz。令 f=rF，N=∫F²r²drdz。临界耗散
D_c(F)=∫[r²|grad F|²+F²/2]drdz
=∫[|grad f|²+f²/(2r²)]drdz
（展开径向导数并积分 ∫2rFF_r=-∫F²，边界须合法）。以下先取光滑紧支撑轴正则剖面；Schwartz 亦可。后续实际源只使用自然 lifted L² 有限、D_c 有限、积分/恢复合法的充分光滑函数。常数 C,C_*,C_H 为绝对常数，仅证明一致有限性，不宣称最优数值。

## 2. 定理135A：真实热历史的质量损失预算

任意非零实 F0∈C_c^∞(R^5)，y 旋转不变。F1(t)=H_tF0，N1(t)=∫F1²r²drdz，U2(t)=∫_0^t H_(t-s)K(F1(s)²)ds。任意 nu,T>0，
∫_0^T ||U2(t)||∞dt ≤ (C_*/nu²)[N1(0)-N1(T)]. (135.1)
故对 S_heat= -∫_0^T (∫U2 F1² r²drdz)/N1(t) dt，
|S_heat|≤(C_*/nu²)[N1(0)-N1(T)]。(135.2)
N1(t)>0 由热半群注入性，且不需要对剖面/频率统一的正下界。实际上任意非负归一化接收者均可用 ||U2||∞ 控制。以下为独立核与损失比较证明；§3 给出更一般且更直接的证明。

### 2.1 热核与 Jensen

G_v(Z)=(4πv)^(-5/2) exp(-|Z|²/(4v)) 为 e^(v Delta_5) 核。
对 tau>0，H_tau K 的卷积核为 -∫_(nu tau)^∞ partial_zz G_v dv（Fourier 验证）；由显式高斯导数 |partial_zz G_v|≤C v^-1 G_(2v)。积分即给 |kernel(H_tau K)(Z)|≤C(√(nu tau)+|Z|)^-5：估计 ∫_h^∞ v^-7/2 exp(-|Z|²/(8v))dv，分别由 h^-5/2 与 |Z|^-5 控制，Z=0 时用前者。
热正性与 Jensen: F1(s)²≤H_s(F0²)。绝对值核比较、高斯卷积及 Tonelli 得
|U2(t,X)|≤C∫ F0(Y)² L_t(X-Y)dY，
L_t(Z)=∫_0^t ds ∫_(nu(t-s))^∞ v^-1 G_(2v+nu s)(Z)dv。
令 h=nu t。内层 v≤h 时 h≤2v+nu s≤3h，故 G≤C h^-5/2 exp(-|Z|²/(12h))≤C(√h+|Z|)^-5。该段 v^-1 积分为 log(t/(t-s))，s∈[0,t] 积分恰为 t。v≥h 时 2v≤2v+nu s≤3v，v 积分≤C(√h+|Z|)^-5，再积分 s。端点 s=t 零测，不需为 K 在零时间使用绝对可积核。得
|U2(t,X)|≤Ct∫ F0(Y)²(√(nu t)+|X-Y|)^-5dY。(135.3)

### 2.2 角向平均与径向尺度

源半径 R>0，ell=√(nu t)。S³ 球面平均满足
sup_X ∫_(S³)(ell+|X-(Rω,z')|)^-5 dσ(ω)
≤C ell^-5 min(1,(ell/R)^3)。(135.4)
ell≥R 直接界。ell<R 且接收半径 r<R/2，距离≥R/2；否则以夹角 theta∈[0,π]，距离≥cR theta；面积元 C sin²(theta)dtheta≤C theta²dtheta，积分≤C R^-3 ell^-2∫_0^∞ x²/(1+x)^5 dx。常数不依赖接收位置或 z'。
将自然测度 R³dRdz 转为 N1 的初值测度 R²dRdz，从(135.3)得
||U2(t)||∞≤Ct∫F0(R,z)² R² [R ell^-5 min(1,(ell/R)^3)]dRdz。
在 t=R²/nu 分割积分：小时间 t R ell^-5 (ell/R)^3=1/(nu R²)；大时间 t R ell^-5=R nu^-5/2 t^-3/2。因此任意 T，
∫_0^T t R ell^-5 min(1,(ell/R)^3)dt≤3 nu^-2 min(1,nu T/R²)。
由 Tonelli，
∫_0^T ||U2||∞dt ≤C nu^-2∫F0²r² min(1,nu T/r²)drdz。(135.5)

### 2.3 同一热演化的实际质量损失

w=1/r，-Delta_5 w=r^-3 在分布意义成立（四维径向，原点通量为 O(r)，没有 Dirac 质量）。对 r>0，
w-H_T w=nu∫_0^T H_s(r^-3)ds。
s≤r²/nu 时四维高斯位移 |Z|≤r 的概率≥固定 p0>0（例如 p0=∫_(|v|≤1)(4π)^-2 exp(-|v|²/4)dv），该事件上 |y+Z|≤2r。故 H_s r^-3≥p0/(8r³)。取 c0=p0/8，则
w-H_Tw≥c0 r^-1 min(1,nu T/r²)。
由热 Jensen 及热核对称性，
∫ w(H_TF0)² dX≤∫F0² H_T w dX；
N1(0)-N1(T)≥c0∫F0²r² min(1,nu T/r²)drdz。(135.6)
结合(135.5)得(135.1)。另外真实热方程分部积分得 N1'=-2nu D_c(F1)，因此(135.7)为 ∫||U2||∞≤(2C_*/nu)∫D_c(F1)。全时间由单调极限得有限上界 C_* N1(0)/nu²。

同一热历史 disjoint intervals [a_k,b_k]，在每段使用零生响应 U_{2,k}(t)=∫_(a_k)^t H_(t-s)K(F1(s)²)ds，应用本定理于 F1(a_k)（Schwartz）并求和：
Σ_k ∫_(a_k)^(b_k)||U_{2,k}||∞dt ≤ C_* N1(0)/nu²。(135.8)
此式只覆盖段内零生记忆，不自动覆盖所有未来响应；下一节解决无漂移模型中的这一限制。

## 3. 定理135B：更一般的全部未来热-Hodge记忆支付

对任意实光滑轴正则 y 旋转不变 G，至少要求 G∈L²(r³drdz)、D_c(G)<∞，以下表达合法，则
∫_0^∞ ||H_t K(G²)||∞dt≤(C_H/nu)D_c(G)。(135.9)
无需 G 本身服从热方程。证明先取紧支撑光滑 G，以下壳层证明亦覆盖所述自然 L² 与有限 D_c 的光滑类（G² 的壳层和在自然 L¹ 收敛，正时间有界卷积核，随后 Tonelli）。

取光滑平方单位分解 Σ χ_k(r)²=1 on r>0，R_k=2^k，supp χ_k⊂[R_k/2,2R_k]（或固定等价倍数），|χ_k'|≤C/R_k，有限重叠；可取平滑壳层 bump 按平方和归一化。G_k=χ_kG，延拓为 R²(r,z) 上零支撑的 H¹ 函数。
由§2.1 核界 |kernel(H_tK)|≤C(ell+|X-Y|)^-5。对 r'∼R，接收半径 r、轴向距离与径向距离组成 rho=√((r-r')²+(z-z')²)，角向平均
∫_(S³) (ell+|X-Y|)^-5 dσ ≤ C R^-3 (ell+rho)^-2。
证明：r≥r'/2 时 |X-Y|≥c(rho+r' theta)，积分 theta²/(ell+rho+cRtheta)^5；r<r'/2 时 rho≥cR，直接由 (ell+rho)^-5 得所需界。自然源测度 r'^3∼R³ 抵消 R^-3。
故对 t≤R²/nu，二维卷积以 L² 核和 L² 输入估计，||(ell+|·|)^-2||_(L²(R²))=C ell^-1（极坐标积分），再由二维 GN，
||H_t K(G_k²)||∞ ≤ C ell^-1 ||G_k||_(L⁴(dr dz))² ≤ C ell^-1||G_k||_(L²(dr dz))||grad G_k||_(L²(dr dz))。
t≥R²/nu 时用整体核界 C ell^-5 和自然源 L¹ 质量≤C R³||G_k||²_(L²(dr dz))，得
||H_t K(G_k²)||∞≤C R³ (nu t)^-5/2||G_k||²_2。
小时间积分 ∫_0^(R²/nu)(nu t)^-1/2 dt=2R/nu；大时间积分 ∫_(R²/nu)^∞ R³(nu t)^-5/2dt=2/(3nu)。合并 Young，
∫_0^∞||H_tK(G_k²)||∞dt≤C nu^-1(||G_k||²_2+R_k²||grad G_k||²_2)。
平方分解与有限重叠、截断导数界给 Σ ||G_k||²_2=∫G²drdz，Σ R_k²||grad G_k||²_2≤C∫(r²|grad G|²+G²)drdz≤C'D_c(G)。
三角不等式、Tonelli 证明(135.9)。

任意轴对称真实或指定源 F(s)，满足自然 L² 和所述可积性；取两两不交的可测源时间集 I_k⊂[0,∞)（有限时间源可向未来作零延拓，仅指线性响应）：
V_k(t)=∫_(I_k∩[0,t]) H_(t-s)K(F(s)²)ds。
由 Minkowski/Tonelli 与(135.9)，
Σ_k∫_0^∞||V_k(t)||∞dt≤(C_H/nu)∫_(∪ I_k)D_c(F(s))ds。(135.10)
按源集合计费而非按接收者集合计费；未来响应可重叠，但同一源时刻不得重复分配。若右侧无穷，估计只是扩展非负积分界，不证明预算有限。该定理用的是无漂移热传播，不是完整实际漂移传播子。取热 F1(s)，并将源限制于[0,T]，由热质量恒等式即重新证明135A（甚至其全部未来尾部预算，C_*=C_H/2 足够用于这一证明）。这是更直接的后续复用途径。

## 4. 真实 NS 接口：精确热分解及条件性吸收

在同一充分光滑无外力轴对称全空间 NS 正规区间，轴正则、衰减及 Duhamel/Hodge 恢复合法：
Omega_t+nu A Omega=partial_z(F²)-b·grad Omega，
b=(u^r,u^z)，U=u^r/r=-partial_z A^-1 Omega，Omega=omega^theta/r。
取切点为0（任意正规切点可平移），则
U=U_H+R，
U_H(t)=∫_0^t H_(t-s)K(F(s)²)ds，
R(t)=H_t U(0)+∫_0^t H_(t-s)partial_z A^-1 (b·grad Omega)(s)ds。(135.11)
源使用实际 F 而非热近似；输运误差符号正如上式。U_H 不是 NS-133 的实际漂移生成流；差别保留在 R。由(135.10)仅得到 ∫_0^T||U_H||∞≤C_H/nu ∫_0^T D_c(F)；D_c 尚非已知有限的统一终端预算。

真实 q=2 余额 N'+2nu D_c=-3∫UF²r²drdz。设 L(t)=3∫_0^t||R_-||∞ds，Y=e^-L N，得 Y'+2nu e^-L D_c≤3Y||U_H||∞。
条件定理：若 N(0)>0，L(T)≤K0，且 N(0)e^K0≤nu²/(6C_H)，则在整个正规区间
N(t)≤e^K0 N(0)，nu∫_0^T D_c≤e^K0 N(0)。(135.12)
证明：在 sup_[0,t]Y≤2N(0) 的连续性区间，积分得
Y(t)+2nu e^-K0 ∫D_c≤N(0)+6 C_H N(0)/nu ∫D_c≤N(0)+nu e^-K0∫D_c。
这排除首次达到2N(0)，闭合连续性；若 N(0)=0，零旋流唯一性另行处理。此处 R_- 是点值负部，不声称其 L¹_tL∞ 已受基本能量控制。若在逼近终时有同一 K0、小性阈值、适用域，则可接 NS-132 的临界 B² 和联合 J/Omega 控制。不是无条件小旋流正则性，不扩到一般三维 NS。

## 5. 结论、作用域及下一前沿

本轮从「存在正收益」进至「热-Hodge 记忆的绝对响应由临界耗散统一支付」。无漂移全未来记忆预算无需人为选时间或对接收者质量设下界；对实际 NS 可以使用实际平方源，剩余为初始旧流与子午涡量输运 R。小性及 R 累计界是显式条件，不假装已满足。没有由 NS-134 正压缩见证推导大数据净增益，也未否定其符号反转。

NS-136 候选：以实际 R 中 transport-Hodge correction
R_tr(t)=∫_0^t H_(t-s)partial_z A^-1 (b·grad Omega)(s)ds
为唯一新增诊断对象。先在同一光滑解中用 lifted divergence div_5 b=2U 及 b·grad Omega=div_5(b Omega)-2U Omega 分离精确项，检验是否有不依赖待证 N 或高阶能量先验的 L¹_tL∞ 负部控制/可吸收估计；若得到的估计只能由 BKM 型假设支付，原样记录并寻找明确失败作用域。此为候选方向，不宣布 R 可由原能量控制，也不把小数据/额外假设的成功升级为全局任意旋流。原 NS-128—129 独立论文债务仍开放。

跨轨：Object=轴对称全空间真实平方源与线性热-Hodge传播（以及有条件的真实余额）；Recovery=实际漂移响应与 R、AH 记录身份/消费者对应仍需桥接；Budget=无漂移响应按互斥源集使用同一 D_c 一次计费，D_c 有限性未无条件得到；History=线性响应尾部可重叠但按源集计费，未绑定同父 first-singular 与 Hall region；Uniformity=135A/B 常数与频率、接收者、时间、尺度无关，135.12 仍受小性与 R 上界约束。保持 AH 的 XI-FIRST-SINGULAR-HALL-MARGIN-01，不结清 NS/Gate P/Xi 或 BRK 根债务。证据：解析证明，未 Lean/独立同行验收。
