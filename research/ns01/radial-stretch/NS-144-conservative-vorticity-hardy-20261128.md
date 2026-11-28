# NS-144：实际生成涡量的截面总变差、Hardy 径向形式与无变形前件的同源吸收

研究日期沿用 2026-11-28 径向主轨；基准 main 82890e4bdaba66a69de8ddddea8d3ca5d73876fc。直接源：[NS-143](NS-143-source-exterior-localization-20261128.md) blob 4184fbb5158338af6ae34c353a2b66b627085257；[NS-142](NS-142-actual-source-deformation-absorption-20261128.md) blob 549c8b30f6724d9c7635abd16591e506459f2ade；[NS-141](NS-141-local-source-receiver-budget-20261128.md) blob 5ab5dfde8c66e56ce62ac25d051e31630ae9f437。本轮单一目标为 NS-143 的真实同源外泄/返流支付。发现更弱且足够的中间量：不控制143.9的完整生成速度误差 E_R，而用截面 L¹ 涡量直接估计同一个径向二次消费者。手工解析证明候选，未 Lean、未独立同行复核、未认证首创性。不能将本结论迁移给全速度、全梯度、点值压缩或 AH 消费者。

## 1. 精确对象与前件

同一真实三维全空间光滑无外力轴对称 NS 的紧正规区间 [a,T]，nu>0，b=u^r e_r+u^z e_z，f=u^theta，U=b^r/r。采用 NS-141/142 的相同平方密度分配：h_chi=chi² f²/r e_r，v=v_chi 是同一真实 b 生成的零初值衰减 Hodge 速度，omega=curl v=eta e_theta，U_chi=v^r/r，Omega_chi=eta/r。b 和 eta e_theta 足够光滑、轴正则，b 有界、eta 及所需导数有界、eta e_theta∈L²(dbar x)，实际分量及其 Hodge/积分合法。上述是正规解适用域，而非新增统一 a priori 变形/速度界；最终常数不依赖这些有界范数。chi(t,r,z)∈[0,1] 为原轴正则光滑 cutoff，允许随时间变化；主吸收只需有关积分有限、局部余额合法，不要求固定球。§5 的距离估计才要求固定轴心球。

dbar x=dx/(2pi)，轴对称积分为 r dr dz。令 g=chi f/sqrt(r)，N=∫chi² f² drdz=||g||²₂，D=∫(|grad(chi f)|²+chi² f²/(2r²))drdz=||grad g||²₂+(3/4)||g/r||²₂，P_chi(t)=nu∫_a^t D。此处 D 精确保留 NS-141/142 的同一局部耗散（含 cutoff），不是物理总耗散。轴上 g=O(sqrt(r))，相应 H¹ 和 g/r∈L²，要求其他边界合法。原余额
N'+2nu D=-3∫U chi² f² drdz+B_chi，
B_chi=2∫chi (partial_t+b·grad)chi f²+2nu∫(|grad chi|²-chi chi_r/r) f²。
精确分解 U=U_chi+U_old^act+U_out^act；I_ext(a,t)=∫_a^t B_chi-3∫_a^t∫(U_old^act+U_out^act)chi² f² drdz ds。旧/外源直接功不是143.9的生成速度传播误差 E_R。

## 2. 定理144A：实际生成涡量的截面总变差

令 L_chi(t)=∫_{r>0,z∈R}|eta(t,r,z)| drdz。注意不是物理三维 L¹ 涡量，而是 ||Omega_chi||_{L¹(dbar x)}。由实际旋度方程及 div_2 b=-U，
partial_t eta+div_2(b eta)=nu[partial_r(partial_r eta+eta/r)+partial_zz eta]+partial_z(g²), eta(a)=0. (144.1)
这是精确伸展/二维截面雅可比抵消，对任意同一真实漂移 b 成立；不能把 b 替换为 v 或无漂移热流。

Kato（r>0 的分布意义）：
partial_t |eta|+div_2(b|eta|)<=nu[partial_r(partial_r|eta|+|eta|/r)+partial_zz|eta|]+|partial_z(g²)|.
轴正则 eta=r c(z,t)+O(r³)，故轴端扩散通量 partial_r|eta|+|eta|/r→2|c|，在半平面积分中贡献 -2nu|c|≤0，漂移边界项为0。可由光滑凸绝对值逼近在 r>0 推出 Kato，再取轴端极限；轴端 |eta| partial_r test→0。

不预设 L¹：先测 w_L(r,z)=exp(-sqrt(1+r²+z²)/L)，L>=1。eta、所需导数有界保证加权积分，先用紧截断再去除。|grad w_L|<=w_L/L，|partial_r w_L|/r<=w_L/L，|Delta_2 w_L|<=C(1/L+1/L²)w_L。扩散 adjoint 对测试是 Delta_2 w_L-r^-1 partial_r w_L。丢弃非正轴项后，加权 L¹ 导数<= (sup|b|/L+C nu(1/L+1/L²))加权 L¹+∫|partial_z(g²)|w_L。初值0，Gronwall，令 L→∞，单调收敛给
L_chi(t)<=∫_a^t∫|partial_z(g²)|drdz ds. (144.2)
这是独立预算，不使用 v 的临界速度范数，不保留任何 b 大小的指数因子。

∫|partial_z(g²)|drdz=2∫|g/r||partial_z g| dbar x <=2||g/r||₂||partial_z g||₂ <= (2/sqrt(3)) D
（a²+3b²/4>=sqrt(3)ab）。因此
L_chi(t)<=2 P_chi(t)/(sqrt(3)nu). (144.3)
源定义是 partial_z(chi² f²/r)，不是 chi² partial_z(f²/r)。后者的 cutoff 交换项若删去，会改变真实分配。

## 3. 定理144B：径向 Hodge 核的显式 Hardy 形式界

对任何轴正则衰减无旋流 Hodge 速度 v，omega=eta e_theta∈L²(dbar x)，Omega=eta/r∈L¹(dbar x)，有 a.e. x
|v^r(x)/r| <= (3/2) ∫_{R³} |Omega(y)|/|x-y|² dbar y. (144.4)
证明先对光滑紧支撑 eta e_theta。五维 lift X=(r e1,z)∈R⁴×R，psi=(-Delta_5)^-1 Omega，v^r=-r psi_z，v^z=2psi+r psi_r；curl v=r Omega e_theta，衰减且物理 L²，故为同一衰减 Hodge 分支。五维 Newton 核 Γ5(X)=|X|^-3/(8pi²)，|partial_z Γ5(X)|<=3/(8pi²)|X|^-4（|S⁴|=8pi²/3）。以源径向坐标 rho、夹角 theta∈[0,pi]、轴坐标 z' 积分，d=|X-Y|，S³ 角积分为 |S²| sin²theta dtheta=4pi sin²theta dtheta。因为
rho² sin²theta <= r²+rho²-2r rho cos theta+(z-z')²=d²，
故 rho³ sin²theta/d⁴<=rho/d²。
得到 |U_v|<= (3/(2pi))∫ rho |Omega(rho,z')|∫_0^pi d^-2 dtheta d rho dz'。三维物理归一化角积分等于 (1/pi)∫_0^pi d^-2 dtheta，故常数 3/2。对一般 eta 取轴正则空间截断 eta_n，|eta_n|<=|eta| 且 eta_n→eta in L²。其衰减物理 Hodge 速度满足 ||grad(v_n-v)||₂=||eta_n-eta||₂，且 |(v_n-v)^r/r|<=|grad(v_n-v)|，故 a.e. 子列收敛。右侧由原 |Omega| 积分上界，得到(144.4)，不假设一般 Omega 必为五维 L¹。核常数为有效常数，不宣称最优。

任意三维标量 phi∈H¹，平移不变 Hardy：
∫ |phi(x)|² |x-y|^-2 dbar x <=4||grad phi||²₂。
Tonelli 后
∫ |U_v| |phi|² dbar x <=6||Omega||₁ ||grad phi||²₂。
尤其同一实际 v_chi、phi=g：
∫ |U_chi|g² dbar x<=6 L_chi ||grad g||²₂ <=12 P_chi D/(sqrt(3)nu). (144.5)
这是径向二次形式，不是全梯度或 L∞ 点值。没有删除非局部 Hodge 响应，包括全部外泄后作用回窗口的生成涡量。

## 4. 定理144C：无变形前件的累计同源功吸收

结合144.5、dbar x=r drdz 与 P_chi'=nu D：
3∫_a^t∫|U_chi|chi² f² drdz ds
<=18∫_a^t L_chi D ds
<= (36/(sqrt(3)nu))∫ P_chi D
= 6 sqrt(3) P_chi(t)²/nu². (144.6)
这是真实同漂移的同源绝对功界；没有假设局部/全局形式预算 K、速度/旋度临界范数、外场分离、E_R 小性或 sup N 小性。前件为§1正规性及源分配；此绝对功界不要求 P 小。令 P_*=nu²/(6 sqrt(3))，原余额给
N(t)+2P_chi(t)-P_chi(t)²/P_* <= N(a)+I_ext(a,t). (144.7)
在 P_chi(t)<=P_* 时，
N(t)+P_chi(t)<=N(a)+I_ext(a,t). (144.8)
若 t* 首次达到 P_*，则 I_ext(a,t*)>=P_*-N(a)+N(t*)。更强，令 A(t)=N(a)+sup_{a<=s<=t}I_ext(a,s)>=N(a)>=0；若 A(t)<P_*，则 P_chi 不可能在[a,t] 首次达 P_*，否则144.7左边>=P_*。解二次不等式的小根（已由时间连续性排除大根）得
P_chi(t)<=P_*[1-sqrt(1-A(t)/P_*)]，
sup_[a,t](N+P_chi)<=A(t). (144.9)
不声称阈值最优。只在同一实际源、原二次消费者与明确输入条件下有效。没有把 P 或 E_R 当成独立物理能量来源；P 只在原余额计一次。N(a) 与 signed I_ext 仍需独立估计。大 P 时右端二次项不可吸收，不能从该式证明 P 统一有限。若 chi 任意移动，B_chi 的实际时间/空间边界成本完整保留。故不宣称局部或全局正则性。

## 5. 固定源球的外泄与瞬时 Hodge 返流（附属同消费者估计）

在 NS-143 固定轴心球 B_R 的情形，取轴正则径向物理球截断 zeta=0 于 B_(3R/2)，=1 于 B_2R^c，0<=zeta<=1；|grad zeta|<=C/R，|Delta_2 zeta-r^-1 partial_r zeta|<=C/R²。记 A_R={3R/2<=|x|<=2R}，L_out(t)=∫zeta|eta|drdz，L_A=∫_A_R |eta|drdz（轴对称截面）。用144.1 Kato 测 zeta（可乘上一节 w_L 后取极限），源项消失，轴项非正，初值0：
L_out(t)<=∫_a^t∫ |eta|[b·grad zeta+nu(Delta_2 zeta-r^-1 partial_r zeta)]_+ drdz ds
<=C∫_a^t L_A(s)[||b(s)||_{L∞(A_R)}/R+nu/R²]ds. (144.10)
又 L_out<=L_chi。故若 T_R(t)=∫_a^t (||b||_{L∞(A_R)}/R+nu/R²)ds，
L_out(t)<= (2 P_chi(t)/(sqrt(3)nu)) min(1,C T_R(t)).
这只是短窗口额外外泄估计，不要求 T_R 小来证明144.6；T_R 也未由基本能量支付。

把当前实际 eta 分解为 zeta eta 和 (1-zeta)eta，令 U_{v,out} 是前者瞬时衰减 Hodge 径向恢复，非 NS-141 的外部旋流源 U_out^act，亦非 NS-143 的自由 Stokes force G_f。任意接收点 x∈B_R 与 zeta eta 源间距离至少 R/2，因此144.4给
||U_{v,out}(t)||_{L∞(B_R)}<=6 L_out(t)/R²，
3∫_a^t∫|U_{v,out}|chi² f² drdz ds<=18/R²∫_a^t N(s)L_out(s)ds. (144.11)
这是全真实生成涡量外泄后的径向返流界，真实输运扩散保留；不声称 Gaussian 传播或估计全速度压力。它是144.6的附属诊断，不作为额外收费加到完整同源绝对功上。即使 T_R 很大，144.6 仍然有效。

## 6. 文献、缩放与范围

实际定向检索 Gallay–Šverák, Remarks on the Cauchy problem for the axisymmetric Navier-Stokes equations, Confluentes Mathematici 7 (2015), DOI 10.5802/cml.25, https://cml.centre-mersenne.org/articles/10.5802/cml.25/ ，检索到 §5 的(5.1)–(5.2) 正负同漂移分解和截面 L¹ 下降，明确该守恒型机制是经典；也检索到 Renormalization and energy conservation for axisymmetric fluid flows, https://doi.org/10.1007/s00208-020-02050-0 §4 保守方程。Shahmurov arXiv:2610.24142v1 https://arxiv.org/html/2610.24142v1 实际读取摘要/§1、§5.1 源记忆及 §9；其实际同漂移 post-cut source、quartic consumer 和源记忆已有明确先例，不等同于本文二次 cutoff 的 L¹-Hardy 累计耗散平方估计。Hodge、Hardy、Kato 本身是经典工具；本轮未穷尽既有定理或确认新颖性；未采用旧版全局正则性主张。所有本稿承重常数和源绑定在上文直接推导。

NS 自然缩放 lambda：eta→lambda² eta，drdz→lambda^-2 drdz，L_chi 不变；g→lambda^(3/2)g，D→lambda²D，P_chi、N、P_* 不变；U_chi→lambda² U_chi，work 时间积分尺度不变；R→R/lambda，T_R 无量纲不变。常数无尺度损失、无 b 的应变预算。但不是首次奇异同父历史的一致输入上界。

NS-142/143 对完整生成速度/旋度及外部形式/误差的结果不被否定，143.9 E_R 未估计；仅就原 q=2 局部伸展消费者，144.6–144.9 严格去掉那条证明路径所需的外部形式及 E_R 前件，换为原 D 的累计小阈值（不是原 M 小阈值）。恢复全速度、其他消费者需重新检查。没有把局部 P 认作全空间基本能量支付；NS-140 全局绝对暂态质量膨胀、NS-142B 形式 no-go 均相容。

BRK 实际 state/contract/frontier 同一 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，consumers/payments/verified_results 空，五根义务 not-individually-certified。scope 规范化周期光滑瞬时场，不覆盖此真实全空间历史；related-debt 文本无匹配；joint-budget unknown singleton，无证书边/settlement；history real dynamics/infinite scale/cross-component binding not-established；budget mathematical_bound_mapping not-established/general sharing not-supported。无生产契约/消费者/预算写入，无新增 Lean 任务；完整成本未知。

五维边界：Object 同一真实源分配、零初生涡量、原局部临界二次接收者；Recovery 仅径向二次形式与固定球瞬时 Hodge 尾部，不恢复完整生成速度或 AH source ownership；Budget 单个原 D 的积分支付生成涡量 L¹ 和同源功，未支付旧/外源、边界、跨窗口联合容量；History 同一正规截点与真实漂移，未获得 first-singular 同父无限历史；Uniformity 常数及阈值尺度不变，实际累计 P、I_ext 的一致性仍开放。保持 Xi 主目标 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01；NS-128—129 论文验收仍开放。

下一径向候选 NS-145：旧涡量及邻接/外部旋流源的直接径向输入 I_ext。固定原消费者，尝试对真实 old/out eta 用144.4–144.5的 near/far 分区给可吸收局部 L¹ 浓度与可支付远尾，明确同一实际漂移下的旧源搬运和外源进入；保留 signed cutoff B_chi，检验是否能用基本物理能量和真实输运支撑局部首次阈值，或严格给出尚缺的浓度/迁移机制。禁止直接假定全局 L¹ 涡量小、把每次 re-cut 旧源清零、或把有限单窗口估计冒称无限历史联合支付。
