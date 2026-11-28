# NS-147：实际局部二次径向功的带符号伴随、轴上共轭与查询范数障碍

研究日期：2026-11-29（沿径向序列）。基准 main 53a2acde922b64fe30b114a809792fe5d73b2cd5。直接源：[NS-146](NS-146-causal-source-budget-20261128.md) blob 4249db842ce4678e81da5d7077048626ca789945，[NS-145](NS-145-exterior-arrival-energy-20261128.md) blob ddc3f932f6f8b64876828ad4e60379c14a131bac，[NS-144](NS-144-conservative-vorticity-hardy-20261128.md) blob c65f4fb7e24aad85498216f8c8fa56ab6265b188。单一目标：直接估计真实近轴外源对原局部二次接收者的 signed work，不再要求扩大球绝对浓度小。结果：精确物理配对、无变形伴随能量、源加权相位平方、同一真实 NS 缩放族的查询范数及绝对功障碍。手工解析候选，未 Lean、未独立同行复核、未认证新颖性；不证明正压缩无界或 NS 正则性。

## 1. 统一对象、测度与源归属

沿用145/146的同一真实三维全空间无外力光滑轴对称 NS 正规紧区间 [a,T]，nu>0。取充分高阶光滑有限能量、轴正则及衰减条件，使原文 Hodge 恢复、生成分量与各配对合法；非声称仅能量级弱解即满足这些条件。物理归一化 dbar x=dx/(2pi)，轴对称积分 r dr dz；自然五维归一化 dmu5=r³ dr dz（完整 R5 测度除以 |S³|）。两种测度不得互换。f=u^theta，F=f/r，b 为实际子午速度，U=b^r/r，Gamma=rf，L5=partial_rr+3r^-1 partial_r+partial_zz。A5=-L5 为衰减 Newton 逆对应正算子。E_a=||u(a)||²_2/2，Dphys(t)=nu∫_a^t||grad u||²_2，Dphys<=E_a，物理范数用 dbar x。

固定轴心球 B_R 及 chi=1 于 B_(R/2)、0 于 B_R^c，chi²+sigma²=1，beta=1 于 B_2R、0 于 B_3R^c；光滑平方截断及 p_c,q_c 近轴/离轴出生分解同145。w 为固定光滑平方源权，0<=w<=1，优先 w=w_n=sigma² p_c²（近轴外源）；w=chi² 对角源也可使用。对 w 的平方根选145的实际光滑因子，不假设任意非负函数开方都光滑。eta_w=r Omega_w 为零初值、同一真实 b 产生的标签：
Omega_w,t+b·grad Omega_w-nu L5 Omega_w=partial_z(wF²), Omega_w(a)=0.
H(eta)= -partial_z A5^-1(eta/r) 是实际衰减径向 Hodge 恢复。N_chi=∫chi² f² drdz=||g_chi||²_2，g_chi=chi f/sqrt(r)，D_chi=||grad g_chi||²_2+3||g_chi/r||²_2/4，P_chi(t)=nu∫D_chi。目标
W_w(a,T)=-3∫_a^T∫ H(beta eta_w)chi² f² drdz dt.
不是总生成速度范数、不是扩大球浓度、不是归一化 signed action。其他 old/far/cutoff 等实际余额保持145。每个报告终端 T 对应自身伴随，不可把不同 T 的查询当同一个历史。

## 2. 定理147A：精确带符号物理配对及共轭

令 G_chi=chi² f²/r³=g_chi²/r²，Psi_chi=A5^-1 G_chi。G_chi 对轴的 1/r 奇性在 R5 中可积；正规区间下 G_chi 及其 z 导数属于 L¹∩L²(dmu5)，例如 ∫G_chi²r³ drdz=∫chi^4 F^4 r drdz，F 的 L²_3 和 L∞ 由固定正规数据保证。也可在所需高阶正则下取 L^p_5, 1<=p<4；不假定 G_chi 本身在轴光滑。通过自然五维 Newton 自伴性和 z 导数反对称性，
W_w = -3∫_a^T <beta Omega_w,partial_z Psi_chi>_5 dt.
可先对截断平滑源与接收者证明，再由 HLS（I1:L^(10/7)_5→L²_5）、实际 L¹∩L² 和紧支持/衰减逼近传递；这等同145A的角向核配对，保留实际非局部 Hodge/压力恢复。记 Q_chi=-3 beta partial_z Psi_chi。

定义终端为零的 Z_chi，在自然 R5 上解
-partial_s Z-b·grad Z-nu L5 Z-2U Z=Q_chi, Z(T)=0. (147.1)
因为 div5 b=2U，这是真正 Omega 传播的伴随，而非无漂移热近似。固定正规区间提升 b,U 光滑有界及需要的导数有界；Q∈L²_tL²_5，标准线性抛物能量给唯一 Z∈C_tL²_5∩L²_tH¹_5，时间弱导数适用。Q_z 同类，轴向差分能量可得 Z_z∈L²_tH¹_5；使用四维径向 Hardy ∫|Z_z|²r drdz<=∫|partial_r Z_z|²r³ drdz，故物理 Z_z∈L²_tL²_3。这里只证明固定正规解上的合法性，不把有界系数的常数当一致先验。对 Q 的 L∞ 可由 G_z∈L¹∩L^p_5(p>5/2且p<4) 与 Newton 近远分割得到；Z bounded 由固定正规区间最大值估计，故 r²Z 在轴上为0。

对实际 Omega_w 方程与147.1时空对偶（零初值、零终端），并分部积分 z，得到
W_w =∫ <Z,partial_z(wF²)>_5 ds
    =-∫_a^T∫ w f² partial_z Z dbar x ds. (147.2)
F²∈L²_tL²_5（F bounded，∫F²dmu5=||f||²_2），弱对偶可由光滑空间时间逼近；物理配对由上述 Z_z 与实际 f² 的 L² 合法性。原146的截面伴随变量正是 A_chi=r² Z_chi：配对 η=rΩ，dA=drdz 时 <Ω,Z>_5=<η,A_chi>_dA。共轭 L_-1(r² Z)=r² L5 Z、b·grad r²=2U r²，故
-partial_s A_chi-b·grad A_chi-nu L_-1 A_chi=J_chi=r²Q_chi, A_chi(T)=0, A_chi|axis=0,
L_-1=partial_rr-r^-1 partial_r+partial_zz. (147.6)
是同一实际查询，不是换消费者。

## 3. 定理147B：两种源物理支付

令 M_Gamma=||Gamma(a)||∞。实际环量最大值原理及物理角向梯度控制 f/r，给
||w f²||_(L²_tL²_3)<=M_Gamma sqrt(Dphys(T)/nu). (147.3)
于是
|W_w|<=M_Gamma sqrt(Dphys/nu)||Z_z||_(L²_tL²_3); (147.4)
W_w<=M_Gamma sqrt(Dphys/nu)||[-Z_z]_+||_(L²_tL²_3). (147.5)
也可只在 w>0 的实际源区取查询范数；但这仍是绝对/单侧充分界，不保留所有 source phase。

另一种方式令 h_w=sqrt(w) f（sqrt w 为已选的光滑源因子，例如 sigma p_c），B_w=nu∫||partial_z h_w||²_2。保留实际源导数：
W_w=2∫ h_w partial_z h_w Z dbar x ds. (147.8)
B_w<=2Dphys+C nu(T-a)E_a/R²，由 |partial_z sqrt(w)|<=C/R、||f||²_2<=2E_a。于是
|W_w|<=2sqrt(B_w/nu)||h_w Z||_(L²_tL²_3). (147.9)
其中 h_w Z∈L² 可由 C_tH¹_5 的适当能量/物理 Hardy 与固定正规 f bounded 得到；实际相位必须保留。任意 κ>0，
W_w=(κ/R)B_w + R/(κ nu)∫ h_w² Z²
 -(κ nu/R)∫|partial_z h_w-R/(κ nu)h_w Z|². (147.10)
此为真实 source/cutoff 的轴向平方配方（κ 无量纲、R 长度），物理源耗散仅作为此估计的已有预算，不另算进原 N_chi 的临界 P_chi。未证明平方正项或差值的独立统一界。对 source weights 的空间/时间重叠必须检查实际耗散份额，不能多次使用 B_w 作为独立容量。

定向文献：Rencławowicz–Zajączkowski, On Some Regularity Criteria for Axisymmetric Navier–Stokes Equations (2019), DOI 10.1007/s00021-019-0447-0，实际打开 Remark 2.5 的式(2.9)（环量支付 f⁴）。Shahmurov, Axisymmetric Navier–Stokes with Swirl: Regularity and Blow-Up Constraints, arXiv:2610.24142v1, https://arxiv.org/html/2610.24142v1 ，实际读取 §6 Prop.6.4–6.7、§9：已有五维 energy-funded source、归一化 quartic causal adjoint、权一锐性和完成平方；作者明确未给真实终端伴随统一 signed bound。147.2、147.10 的一般方法不是原创，当前仅为原局部 q=2 空间源标签及相位绑定的具体变体；下面的共轭能量与实际 scaling witness 的新颖性尚未穷尽核查。未采用旧版 NS 全局正则性主张。

## 4. 定理147C：无变形的普通伴随能量，及径向债务位置

J_chi(t,y)= -3 beta(y)∫ K_H(x;y) chi² f²(t,x) drdz_x。由144.4的直接角向核证明（而不是对总 U 的绝对上界作反向推论），对固定源点 y（任意方位角，由轴对称）有
|J_chi(t,y)|<= (9/2) beta(y) ∫ |g_chi(t,x)|²/|x-y|² dbar x.
因此 Hardy 给 ||J_chi||∞<=18 D_chi；而接收 x∈B_R、beta 支撑 B_3R，Minkowski 及 ||1_B3R(y)|x-y|^-2||_(L^(6/5)_y)<=C sqrt(R) 给
||J_chi||_(L^(6/5)_3)<= C sqrt(R) N_chi.
也有 ||J_chi||_2<=C||g_chi²||_(6/5)<=C N_chi^(3/4)D_chi^(1/4)，来自3D HLS I1及 Sobolev/插值（可选使用）。

在147.6的反向时间 tau=T-s，physical div3 b=0；∫ A L_-1 A dbar x=-||grad A||²_2+∫ A(0,z)²dz=-||grad A||²_2。轴项0，不设人工外界面零通量。合法性：Z 的自然5D能量对权1+r²（先有界截断）成立，因 J/r²=Q 紧支持、固定 b,U bounded，权梯度/扩散相对权有界；由此 A∈C_t L²_3∩L²_tH¹_3，且 A(0,z)=0（上节Z bounded）。空间积分由截断极限；可先平滑 G_z 近轴、再用5D加权能量和上述界传递。于是
(1/2)||A(s)||²_2+nu∫_s^T||grad A||²_2 =∫_s^T∫ J A dbar x dt.
Sobolev+Young给
||grad A||_(L²_tL²_3)<= C sqrt(R)/nu (∫ N_chi² ds)^(1/2). (147.7)
无形变系数、压力预算或生成速度临界范数。由最大值原理亦有 ||A||_(L∞_t,x)<=18 P_chi(T)/nu（A终端及轴端0，J bounded；可在有限域后取衰减极限，或直接使用146的正收缩伴随）。这不控制 A_z/r²。若只取 r>=d>0 的出生权 w 1_(r>=d)，z导数不作用于径向指示函数；从147.4、147.7 得
|W_(w 1_(r>=d))| <= C M_Gamma sqrt(Dphys/nu) d^-2 sqrt(R)/nu ||N_chi||_(L²_t).
只作远离轴出生的显式查询界，未声称优于145.9。近轴因子仍需精细的实际配对；不得把普通伴随能量或 A∞ 除以 r² 后当成独立受控。

## 5. 定理147D：真实 NS 的轴向查询范数 no-go；同一族 signed work 不趋零但为负

固定任意 nu,R>0及145的轴心球平方截断；选择轴上 x0=(0,0,z0) 位于 chi 的过渡带，0<c=chi(x0)<1，beta(x0)=1。w=w_n=sigma² p_c²（在x0处 p_c=1）有 w(x0)=1-c²>0。给定任意正的小性容差，存在真实纯旋流初值的正规解族 u_lambda（各成员不同初值，短区间 [0,T_lambda]），使 E_lambda/R,Dphys_lambda/R→0，M_Gamma、sup N_chi、P_chi 可保持在任意预先指定的正小性上界内，旧 Ω(0)=0。但
||[-partial_z Z_chi^lambda]_+||_(L²_tL²_3) >= c1 sqrt(lambda)→∞,
甚至只取 w>=c2>0 的源区亦成立。 (147.11)
并且 W_w^lambda→c²(1-c²) W_base<0，非零；||h_w^lambda Z_chi^lambda||_(L²_tL²_3)>=c3 sqrt(lambda)（lambda足够大）。因此否定仅凭这些小物理预算和统一小的临界上界就能统一控制上述两种单侧/绝对查询范数，或迫使绝对 work 随物理预算趋零。不能推出 W_w^+ 无界、突破临界耗散吸收阈值或净质量增长。尤其本见证是在光滑平方分配的重叠处，不代表互不重叠的真实 source/receiver carrier。

证明：取非零光滑紧支撑纯旋流初值 f0=r a0(r²,z)，a0 光滑、partial_z(F0²) 非零。可先取任意小但固定非零幅度，标准局部强解理论给同一正黏性 nu 的真实正规解 u 于[0,T0]（轴对称由唯一性），选择 T0 小，使 sup N_all,P_all,M_Gamma 全部符合指定小上界。初始 b=0、Ω=0，故全生成标签即总 Ω。令 W_base(t)=-3∫_0^t∫ U f² drdz ds（chi=beta=w=1 的未截断基准）；U(0)=0，U_t(0)=-partial_z phi0，phi0=A5^-1 partial_z(F0²)。如 NS-134 §4 的轴正则分部积分，
∫ U_t(0) F0² r² drdz = ∫ (r²|grad phi0|²+phi0²/2) drdz >0.
因为 -L5 phi0=partial_z(F0²)，自然衰减与轴边项合法；非零源保证严格。故 W_base(T0)<0 对足够小固定 T0>0 成立（W_base(0)=W_base'(0)=0，W_base''(0)<0）。此符号是未归一化累计功的早期负符号，并非引用134的晚期归一化正例。

标准 NS 缩放及轴向平移：
u_lambda(t,x)=lambda u(lambda² t,lambda(x-x0)), T_lambda=T0/lambda².
E_lambda=E_0/lambda，Dphys_lambda(T_lambda)=Dphys_base(T0)/lambda，Gamma norm不变。重标度 cutoff chi_hat_lambda(X)=chi(x0+X/lambda)→c，beta_hat_lambda→1，w_hat_lambda→1-c² 逐点；空间导数 O(lambda^-1)；在固定基准的正规 N,D 预算下展开/支配收敛给 N_chi^lambda(0)→c² N_all(0)，P_chi^lambda(T_lambda)→c²P_all(T0)，sup N_chi<=sup N_all。未需对缩放后的高阶范数统一；各成员为真实 NS，非指定漂移或指定源模型。

把查询重标度 Z_chi^lambda(t,x)=lambda² Zhat_lambda(lambda²t,lambda(x-x0))；源 G_chi^lambda scale lambda^5，Q_chi scale lambda^4，故 Zhat_lambda 在基准时间区间满足147.1，b,U 均为固定真实基准，只有接收权变。自然五维 Ghat_lambda→c² G_all 于L²_t L^(10/7)_5（G_all=f²/r³在固定正规区间L¹∩L²，支配收敛及插值）；由HLS，Qhat_lambda→c²Q_all 于L²_tL²_5，包括 beta_hat 截断。标准终端差分能量（∫b·grad Z Z=-∫UZ²，势2U保留）给
Zhat_lambda→c² Z_all 于 C_tL²_5∩L²_tH¹_5.
Z_all 不恒为0（Q_all=-3partial_z A5^-1 G_all 不为0：G_all非零且z可积，若partial_z Psi=0则partial_z G=0，与衰减矛盾）。Z_all∈L²_5，所以其 z 导数不可能处处非负而非零：对 a.e.(s,r)，H¹∩L²_z 的单调函数只能为0。故存在有限时空紧集 K away-axis，使 ||[-c² partial_z Z_all]_+||_(L²(K;r drdz ds))>0。自然5D与物理测度在K可比，强收敛保持此严格下界；w_hat_lambda在K统一趋1-c²。变回物理缩放，||partial_z Z_chi^lambda||²_(L²_tL²_3) 因子 lambda（导数lambda³，物理体积lambda^-3，时间lambda^-2），单侧范数同样。得147.11。无需把所有查询都在源的非零 f 支撑上：上述结论已限定 w>0，但 f 的实际幅度/相位另由下段检验。

147.2 在自然5D下等价 -∫w F² Z_z dmu5 dt；F²∈L²_tL²_5，w_hat_lambda→1-c²，实际查询强收敛，因此 W_w^lambda（临界不变量）→c²(1-c²)W_base(T0)<0。B_w^lambda=O(lambda^-1)，由147.9和固定非零功下界，||h_w^lambda Z_chi^lambda||_(L²_tL²_3)>=c3 sqrt(lambda)。所以改用实际源加权的值查询也不能追求它自身仅由临界上界和小物理能量给出统一有界性；必须保留物理预算×查询的尺度、真正 signed phase 或源/接收分离。此反例不是正压缩、净再生或无限同父奇异史；既不否定147.4/9也不否定144的二次耗散上界（该族P小但固定非零）。

## 6. 接回145消费者的准确方式

沿145近场拆分，近场自源在 P_chi<=p_*=nu²/(12sqrt3) 时吸收P_chi/2；离轴出生源由145.9可吸收P_chi/4，只要 C Dphys/(nu R)<=nu/72（取相应统一常数）；cutoff吸收P_chi/4。旧流和总远场仍由145A/B估计。令 W_n^*(t)=sup_[a,t][W_(w_n)(a,s)]_+，每个 s 的查询以 s 为真实终端。保留原A_R(t),K_R(t)。若离轴条件成立且
[A_R(t)+W_n^*(t)] exp(K_R(t))<p_*,
则同145C的积分Gronwall与首次达P_*论证，得 sup_[a,t](N_chi+P_chi)<= [A_R+W_n^*] exp(K_R)，不需要扩大球的 L_R<=nu/72。此为 signed work 替代浓度的条件性接回，不是已证明 W_n^* 小；若只在某一终端给出 signed 功，不能省略所有前缀检查。

## 7. 证据及下一项

BRK 实际 state/contract/frontier 同一 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根开放，consumers/payments/verified_results空。related-debt 文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale 未建立、budget mapping not-established。delta/stagnation旧周期分支仅启发信号。未提交 Lean 或生产契约，完整成本未知。未复跑127；本稿不依赖其径向因子证书。保留 Ξ v0.9 主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、父前置 XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01、当前 XI-REPLAY-ANCHOR-DESCENT-01；本稿不支付 actual occurrence/replay/Hall。128/129仍开放。

五维：Object=同一真实局部二次接收、实际外部平方源及终端查询；Recovery=精确 signed 配对、r²共轭、物理源侧和普通能量恢复，带权查询的统一性未恢复；Budget=原物理轴向耗散可复用为上界、相位平方保留，不能重复认作新临界容量；History=固定正规截点及有限区间，scaling witness各自不同初值，非同父首次奇异历史；Uniformity=147.4/9/10在NS缩放下量纲一致，但单独范数不受粗小性统一控制；所有新定理仍手工解析，未结清NS/BRK/Xi/Gate P。

NS-148 候选：区分真实近轴外源与平方截断 transition overlap。147D 的外源/接收者在过渡带同一物理微尺度重叠，造成不可忽视的负自作用；它不否定正 signed 输入，也不否定真正互相分离的源—接收对。优先研究 exact signed off-diagonal work：以接收支撑内/过渡带出生、真正支撑外出生分组（若改用宽源 cutoff，明确新增 collar 源与临界耗散，不免费改回同源），利用实际因果相位/物理能量和时间间隔，争取在明确固定正距离或可控制的同父移动间隔下对正功给独立尺度一致界，或构造真实正功相对于局部黏性吸收不可支付的反例。禁止仅再证明查询范数无界或重复不带接收者的浓度反例；不得把147D负功当正再生障碍。若仅得到热模型或有额外漂移假设，明确作用域。真正临界耗散一致性仍是 NS-132 上游债务。
