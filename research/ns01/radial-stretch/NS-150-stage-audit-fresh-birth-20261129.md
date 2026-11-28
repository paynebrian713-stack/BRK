# NS-150：阶段承重审计、续解短桥与首次奇异的同父近轴新生到达

研究日期 2026-11-29。径向基准 NS-149 commit 007cce205b2bc2f13544c52e297927699adf810d；本轮 main 548a4a7010e05c3e643ace00943a671991c5fd78 已含 PR #49 的 Xi v0.11，径向原件未变。本轮为144—149阶段审计及可直接接回续解的解析组合，不另行修改生产契约或激活 Xi 主目标。手工解析候选，未 Lean、未独立专家复核、未确认文献首创性；“首次奇异”均为假设存在后的必要条件，不是构造奇异解。

## 1. 承重链审计

实际回读原稿及关键推导，保留 source blob：
- [NS-132](NS-132-route-audit-20261128.md) 5be63b3ac72485fbcf24ebd92735e8bc2a50648a：B²<=sqrt(2)||Gamma||∞² D_c 的条件桥及原联合 J/Omega 消费者。正则性出口可用§2的直接已知判据缩短，不否定原伸展估计。
- [NS-144](NS-144-conservative-vorticity-hardy-20261128.md) c65f4fb7e24aad85498216f8c8fa56ab6265b188：重核 div_2 b=-U、轴端 Kato 通量非正、源导数 2||g/r||₂||g_z||₂<=2D/sqrt(3)、五维 Newton 角核常数3/2、三维 Hardy 常数4、时间积分 P'=nu D。保留同源累计绝对功<=6sqrt(3)P²/nu²；无外部变形前件，但 P 小或外部输入小才可吸收。不是已有物理能量支付P。
- [NS-145](NS-145-exterior-arrival-energy-20261128.md) ddc3f932f6f8b64876828ad4e60379c14a131bac：总 eta 远尾用实际物理 L² 或 curl b 分部积分；cutoff 的运输预算由 ||b||₃²||g||₂² 与 E、Dphys 控制，Young只扣 P/4。保留固定球/截点条件及R损失，不移植给每个生成标签。
- [NS-146](NS-146-causal-source-budget-20261128.md) 4249db842ce4678e81da5d7077048626ca789945：保守传播正性、L¹收缩、共同终端负载；无径向漂移q_tau=1-exp(-r²/(4nu tau))及实际输运修正正确区分。浓度反例是不同短时间真实父解族，实际接收功趋零；不否定必要的浓度判据。本轮§3—4重新利用实际新生局部浓度，但作为非续解的必要结果而不是先验可支付量。
- [NS-147](NS-147-signed-adjoint-axis-conjugation-20261129.md) e5a1a5e428839cd971c09d548c316789e6a00823：在自然五维测度下 Hodge 的 z 导数反对称符号 Q=-3 beta partial_z A5^-1 G 正确；伴随势 2U 在 r² 共轭下消失；W=-∫wf² Z_z dbar x；普通 A 能量不蕴含 A_z/r² 能量。过渡带反例的实际功为负，不能当作正事件或真正分离载体。
- [NS-148](NS-148-separated-source-positive-work-20261129.md) 8d8b54b6c55e9427d0c7301d035fedf15ff46df6：rZ 共轭 V=U-nu/r²<=|b^r|²/(4nu)；出生gap、Hodge近远界及 Girsanov 有明确正规前件。正功构造的量词按固定源-only Euler、固定有限短时、mu→0 高阶强收敛、实际初始旋流标签的指数泄漏、c=nu/mu 幅度时间恢复、实际生成速度线性投影方程收敛排列。手工核查逻辑与尺度未发现直接代数矛盾；高阶无黏极限、指数导数泄漏、实际标签恢复的组合仍应独立专家验证。它反驳的是局部Pchi、Pgamma小推出统一 W_sep<=CPchi；固定R时全局源强和能量增长，固定E版本必须缩R。未反驳统一尺度临界小性，也非同父 first-singular。
- [NS-149](NS-149-source-path-occupation-20261129.md) 35139abd85636ab137a33aa50dc2ecabca83439b：核对在真实漂移测度下 log L=M_b+H/4、<M_b>=H/2，L² exp(3H/4)=exp(2M_b+5H/4)，以 exp(4M_b-4H) 的平方根和 exp(13H/4) 作CS，得到指数13/2和1/6次方。149.7—11的Holder、出生负载和量纲一致；n是带正势辅助占据而非实际流体质量或父耗散。149D 代理发散而实际功趋零；不证明真实正功无界。本轮不再把任何占据指数矩的一致有界性设成必要研究目标。

此审计为同一研究会话的复算及范围核对，不声称已完成每条PDE证明的独立验收；并非重新执行全部 Lean 或独立计算。NS-1—107完整原历史及v0.1b-EN静态原稿仍未恢复；128/129仍开放。

## 2. 续解出口的简化

假设真实三维全空间光滑轴对称无外力NS在[0,T*)（T*<infty）正规、每个紧正规子区间有足够高阶Sobolev正则与轴正则使前序Hodge、Kato、积分成立；物理有限能量及初始Gamma=rf的L∞界 M<infty；取a为任意正规截点（Omega(a)有界，例如正时间的光滑高阶数据）。nu>0固定。物理归一化 dbar x=dx/(2pi)，轴对称积分r dr dz；截面 dA=dr dz，f=u^theta，g=f/sqrt(r)，U=b^r/r，eta=omega^theta，Omega=eta/r。N=∫f²dA=||g||²₂，D_c=∫(|grad f|²+f²/(2r²))dA=||grad g||²₂+(3/4)||g/r||²₂。
真实全空间余额 N'+2nu D_c=-3∫U g²dbar x。N在正规截点有限（Cauchy物理||f||₂||f/r||₂）；g的轴行为O(sqrt(r))确保H¹。

精确 |f|³=|Gamma|g²；最大值原理与三维Sobolev给
||f||_9³<=M||g||_6²<=C M D_c.
因而 ∫_a^T* D_c<infty -> f∈L³_t L⁹_x -> continuation。 (150.1)
末步调用 Chen–Fang–Zhang, Regularity of 3D axisymmetric Navier–Stokes equations, DCDS 37 (2017), 1923–1939, DOI 10.3934/dcds.2017081 (https://www.aimsciences.org/article/doi/10.3934/dcds.2017081)，实际检索 Theorem1.1(1) d=0,p=3,q=9 满足2/p+3/q=1,q>3；相应强解与H²数据适用，粘性可换算为1。完整物理dx与dbar x差固定常数不改变可积性。该桥是已有判据的直接组合，不声称新判据、不否定NS-132用于恢复原stretching消费者的独立价值。也可使用NS-132的B_c/联合涡量条件出口作备份。

## 3. 定理150A：真实新生涡量的必要局部临界浓度

记轴心球B_rho(z0)=B_rho((0,0,z0))，m_total(rho,t)=sup_z0∫_{B_rho(z0)} |Omega(t)| dbar x。首先证明若存在固定rho>0、正规b0<T*及ell∈(0,nu/9)，使sup_{b0<=t<T*} m_total(rho,t)<=ell，则续解。

取R=rho/9。固定光滑轴正则径向p=1于r<=R、0于r>=2R，p²+q²=1（sin/cos截断），q=0于r<=R。轴向取局部有限光滑平方partition zeta_j(z)，j∈Z，支撑于|z-jR|<=R，sum_j zeta_j²=1、sum|zeta_j'|²<=C/R²（固定紧支撑bump的R平移族除以平方和平方根）。chi_j=p zeta_j，于轴心球B_3R(jR)内支撑；q²+sum chi_j²=1，sum|grad chi_j|²+|grad q|²<=C/R²。g_j=chi_j g,g_out=qg。所有求和由非负积分、局部有限及W^{1,2}平方恒等式合法：
sum_j||grad g_j||²+||grad g_out||²=||grad g||²+∫g²(sum|grad chi_j|²+|grad q|²)<=D_c+C R^-2 N.
同一原消费者，无需为每个g_j另建局部时间方程；不增加独立耗散。

对每个j，beta_j=1于B_6R(jR)，0于B_9R(jR)^c，使用真实总eta的精确近远Hodge分解U=H(beta_j eta)+H((1-beta_j)eta)。近端NS-144B给 ∫|H(beta_j eta)|g_j²<=6||beta_j Omega||₁||grad g_j||²<=6ell||grad g_j||²。远端NS-145A给||H((1-beta_j)eta)||_{L∞(B_3R(jR))}<=C R^-5/2||b||₂；可以用总curl b（不对新生标签施加物理预算）。常数独立j。故
3 sum_j∫ |U|g_j² <=18ell sum_j||grad g_j||²+C R^-5/2 sqrt(E_0)N.
此近场只需局部Omega L¹，不要求总Omega全局L¹。离轴r>=R，由3DHolder、Sobolev插值及Young:
3∫|U|g_out²<= C R^-1||b||₃||g_out||₂||grad g_out||₂
<=18ell||grad g_out||²+C/(ell R²)||b||₃²N.
选ell>0使Young份额与近场相同，不能将两个系数相加后重复吸收。物理能量给||b||₃²<=C||b||₂||grad b||₂，时间可积（有限T*）。因此精确全空间余额推出
N'+(2nu-18ell)D_c<= C_R(t)N, (150.3)
C_R(t)<=C[ell/R²+sqrt(E_0)/R^(5/2)+||b(t)||₃²/(ell R²)]∈L¹(b0,T*).
Gronwall和积分给sup N+∫D_c<infty，经150.1续解。截断成本已计入C_R(t)；不需未知局部到全局覆盖或移动cutoff。rho固定时系数可很大，但时间可积足够；不是uniform shrinking-R界。

对任意固定正规a，按实际同漂移分解Omega=Omega_old^(a)+Omega_new^(a)，旧分量齐次、初值Omega(a)，新分量零初值、源partial_z(F²)（全空间w=1）。最大值原理||Omega_old^(a)(t)||∞<=||Omega(a)||∞。故
m_total(rho,t)<=m_a(rho,t)+(2/3)rho³||Omega(a)||∞,
m_a(rho,t)=sup_z0∫_{B_rho(z0)}|Omega_new^(a)(t)|dbar x.
如果lim_{rho↓0} limsup_{t↑T*} m_a(rho,t)<nu/9，选足够小固定rho，使旧贡献与新生limsup之和<ell<nu/9，选晚b0使条件成立，矛盾。于是
lim_{rho↓0} limsup_{t↑T*} m_a(rho,t)>=nu/9, for every regular a<T*. (150.2)
由rho单调性，每个固定rho>0的limsup也>=nu/9。阈值在dbar x规范下有效，非最佳；全物理dx相差2pi。仅为有限时间全局强解 noncontinuation 的必要条件，未证明同一空间奇异点/同一z0、liminf或连续保持浓度，更未证明浓度充分导致奇异。新生标签重切仅为线性分量定义，实际旧流没有被删；固定a的旧数据可很大，但取rho更小即可压低局部旧质量。

另一更短直接推论：S=partial_z(f²/r)。144A给L_new^(a)(t)<=∫_a^t∫|S|dA ds。若S的截面总变差时空积分在某个晚区间有限，选更晚a使tail<nu/9，150.2被否定，续解。甚至任意固定近轴柱r<r0的该积分有限即足够，因为
∫_a^T*∫_{r>=r0}|S|dA ds<=Dphys(a,T*)/(nu r0)
（r|S|<=r[(f_z)²+(f/r)²]）。因此假设首次奇异，则任意晚a及r0>0均有∫_{(a,T*)×{r<r0}} |partial_z(f²/r)|dA ds=infty。此为已知强制源守恒机制和本轨Hardy/续解组合；不宣称该条件在全部文献中首次出现。

## 4. 定理150B：真正同父、时间不交的近轴出生到达抽取

假设上述同一父解T*首次奇异。给定任意正序列R_j→0（接收尺度）、h_j→0（出生径向上界，可预先令h_j/R_j→0）、eps_j>0（可趋零）。实际物理耗散 Dphys(s,t)=nu∫_s^t||grad u||²，有有限尾且Dphys(s,T*)→0（同一能量上界）。归纳选regular cut a_j>t_(j-1)、a_j↑T*，并使
Dphys(a_j,T*)<=min{nu² h_j/72, eps_j nu² R_j}.
此选点先于终端接收，不从待证源强控制选择。取光滑径向p_j²+q_j²=1，p_j=1于r<=h_j/2、0于r>=h_j；q_j=0于r<=h_j/2。两权无z导数。S_j=partial_z(p_j² f²/r)，S_far,j=partial_z(q_j² f²/r)。在同一真实b、同一截点a_j生成eta_j和eta_far,j（零初值）；eta_new^(a_j)=eta_j+eta_far,j。离轴出生的截面L¹预算由144A、r>=h_j/2、2|f f_z|<=r[(f_z)²+(f/r)²]给
sup_{a_j<=t<T*}||eta_far,j(t)||_(L¹(dA))<=2 Dphys(a_j,T*)/(nu h_j)<=nu/36.
由150.2及R_j任意固定，存在t_j∈(a_j,T*)和轴向中心z_j，使
∫_{B_Rj(z_j)}|Omega_new^(a_j)(t_j)| dbar x>nu/12.
于是
∫_{B_Rj(z_j)}|eta_j(t_j)|dA>nu/18, (150.4)
球内dA积分指半平面截面（等于Omega_j的归一化物理L¹）。这是真实指定新生标签的到达质量，非仅任意源的代理上界。它可以来自更早的轴向远处；出生r<h_j并不等于出生在接收球，也未假设输运时始终在r<h_j。

固定接收终端 phi_j=1_{B_Rj(z_j)} sgn(eta_j(t_j))（半平面测试），取146的实际保守传播T_b(t,s)和P_j(s)=T_b(t_j,s)^* phi_j，|P_j|<=1。精确signed到达配对
∫_{B_Rj(z_j)}|eta_j(t_j)|dA=∫_{a_j}^{t_j}∫ P_j S_j dA ds.
故每个时空出生窗口I_j×{r<h_j}（I_j=[a_j,t_j]，彼此严格时间不交）有
A_j=∫_{I_j}∫ |S_j|dA ds >=nu/18.
这是同一个假设奇异的真实父解上，由actual source生成、终端到达见证给出的不可重复临界总变差需求；各a_j标签的旧流在150.2证明中明确保留，不免费重置原物理历史。由于A_j>=常数，sum A_j=infty。相比不同初值反例，这是条件同父无限序列的真正构造。
另一方面令mu_j=r|S_j|ds dA，B_j=nu mu_j(total)。逐点nu r|S_j|<=nu p_j² r[(f_z)²+(f/r)²]，故
sum B_j<=Dphys(0,T*)<=E_0, B_j/(nu² R_j)<=eps_j. (150.5)
并且 exact arrival =∫ (sgn S_j) P_j/r dmu_j。上式(150.4)—(150.5)说明临界到达需求发散而实际物理成本可和；不存在数学矛盾，因为二者间的1/r放大无统一控制。尤其可预先取h_j≪R_j，出生与接收尺度不能混为一谈。不能从A_j>=nu/18反推B_j>=c nu² R_j；在假设奇异的抽取中B_j/R_j可任意小。亦不证明真实正压缩功W_j>=theta Pchi_j，或同一接收点复发；终端|eta|到达不是signed径向功，必须另做消费者绑定。
这个抽取提供单父、新生、时间不交、临界源variation发散与有限物理预算的明确接口；不冒称AH95/96的physical-window records、Xi定义、canonical/selector equivariance或reciprocal-Xi divergence。当前Xi v0.11固定抽取仍可和，实际AH family需单独证明。同一父解及非重复时窗只是部分恢复条件。

## 5. 相关文献及研究边界

本轮实际定向检索/读取：Liu, arXiv:2103.11200v2 https://arxiv.org/html/2103.11200v2，§3.3和附录A含临界截面涡量/旋流及源强迫估计；Gallay–Šverák 2015 DOI10.5802/cml.25 已有截面L¹和critical Morrey量；Chen–Fang–Zhang 2017 定理1.1(1)明确提供§2出口；Palasek arXiv:2610.29012v1 https://arxiv.org/html/2610.29012v1 §1与§5给经典J/Omega续解及5/4环量对数改进；Shahmurov arXiv:2610.24142v1 https://arxiv.org/html/2610.24142v1 已有post-cut实际生成响应、quartic signed work及first-singular条件；另检索 Zhang, On weighted regularity criteria for the axisymmetric Navier–Stokes equations, DOI10.1016/j.amc.2016.10.001（加权方位涡量判据）。未穷尽临界L¹/Morrey局部浓度及近轴源variation判据的先例，因此150.2/4只能作本路线解析组合候选，不能宣称首创；未采用任何未经审查的全局正则性预印本结论。普通轴对称有旋流NS正则性仍为研究问题。

尺度：N、P、Omega的物理L¹、S截面时空L¹、nu均NS自然缩放不变；B_j、Dphys与R_j均scale lambda^-1；150.2、4、5尺度一致。阈值是有效常数；未证明最优。第一奇异时刻是假设，未展示任何实际奇异NS解。

## 6. 证据与真正下一项

实际在线BRK state/contract/frontier仍为NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根义务开放，consumers/payments/verified_results空。NS-127 lean_be87643e2483405aa942262b831b4add 回读 verified-lemma/current=true，仅五径向因子真实L²预算，debt_settlement=false，不覆盖本稿。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale未建立、budget mapping未建立；旧周期分支软停滞不裁定此真实全空间研究。本轮未提交Lean、未改生产契约、未结清债务，完整成本未知。冻结域仍为规范化周期瞬时场。保留Ξ v0.11 主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01，当前 XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）；fixed-extraction transported-record的scoped provenance闭合不推广为erased-record inverse或fresh selector equivariance。150B不是Xi已完成源定理；其新生到达窗口与AH原记录的recovery、scale及Hall binding仍未支付。静态128/129仍开放。

五维：Object=同一真实轴对称父解、实际新生标签和原全局q=2续解消费者；Recovery=从总场局部临界浓度到D_c，再从假设奇异到新生到达，未恢复正功或AH实际source family；Budget=临界variation非重复增长、物理birth measure可和，1/r放大是未付桥；History=在假设首次奇异的同一父解内归纳抽取任意晚不交时窗，非实际奇异性构造，不强制同一z中心；Uniformity=nu/9、nu/18统一、尺度一致，未给出独立物理成本或reciprocal-Xi界。

阶段策略：144短定理和148完整正事件构造优先独立复审；145—149作为条件工具及明确no-go保留，不继续提高全空间/指数代理阶数。NS-151建议只研究150B的真实到达查询 p_j/r 中在出生极近轴处的有效抵消：保留同一真实b、终端接收符号、源S_j=partial_z(p_j² f²/r)的实际轴向导数及半平面吸收，尝试证明足以支付actual arrival或actual signed work的独立上界，或给出严格真实NS反例；比较150B近轴生源抽取与AH95/96/Ξ v0.11原记录精确定义，不能用相似术语替代绑定。如果仅得到已知条件、一般L¹源模型或任意路径代理，按作用域停止该子路线。目标不是强制每个固定阈值都成为物理正成本，而是找到能够防止临界variation发散/真实再生的额外实际结构。可把上述抽取作为下一独立数学证明候选，先做外部复审而不冒称Clay推进已闭合。
