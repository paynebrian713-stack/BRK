# NS-148：真正分离源的正压缩功、距离过滤与局部黏性吸收障碍

研究日期：2026-11-29。数学起点 [NS-147](NS-147-signed-adjoint-axis-conjugation-20261129.md) blob e5a1a5e428839cd971c09d548c316789e6a00823；写入基准 main 0e650a370862b4dda44419d1db2742cdb630f130（PR #46 已合入 Ξ v0.10，保留 XI-REDUCED-RECORD-OWNER-LIFT-01）。直接依赖 [NS-144](NS-144-conservative-vorticity-hardy-20261128.md)、[NS-145](NS-145-exterior-arrival-energy-20261128.md)、[NS-146](NS-146-causal-source-budget-20261128.md)、[NS-142](NS-142-actual-source-deformation-absorption-20261128.md)。单一研究目标：区分真正空间分离出生的旋流源与 cutoff 重叠，给实际正径向功的条件控制及真正超出局部黏性吸收的真实 NS 反例。手工解析候选，未 Lean、未独立同行复核、未穷尽原创性检索。不是 NS 正则性或爆破证明。

## 1. 对象及无重复源分配

同一真实三维全空间无外力光滑轴对称 NS，固定黏性 nu>0、正规紧区间 [a,T]、轴正则、足够高阶光滑与衰减以保证 NS-144—147 的 Hodge/传播/积分合法。物理归一化 dbar x=dx/(2pi)，轴对称积分 r dr dz；截面 dA=dr dz，自然五维 dmu5=r³ dr dz（完整 R5 测度除以 |S³|）。f=u^theta，F=f/r，b 子午速度，U=b^r/r，eta=(curl b)^theta，Omega=eta/r，L5=partial_rr+3/r partial_r+partial_zz；H(eta)=-partial_z(-L5)^-1(eta/r)。E_a=||u(a)||²_2/2，Dphys(t)=nu∫_a^t||grad u||²_2，物理归一化能量等式 Dphys<=E_a。

沿145固定轴心球 B_R，chi=1 于 B_(R/2)、0 于 B_R^c，chi²+sigma²=1（光滑平方分割），beta=1 于 B_2R、0 于 B_3R^c。原消费者 N_chi=∫chi² f²dA；D_chi=∫(|grad(chi f)|²+chi² f²/(2r²))dA；P_chi=nu∫D_chi；原 signed B_chi 不删。固定 0<d<=R，引入 gamma=1 于 B_(R+d)、=0 于 B_(R+2d)^c，gamma²+zeta²=1，均光滑轴正则的 sin/cos 径向球 cutoff；|grad gamma|+|grad zeta|<=C/d。源密度精确分为 chi²、gamma²-chi²=sigma² gamma²、w_sep=zeta²=1-gamma²；三者和1，全部用同一真实 b 和同一截点 a 的零生源标签。新 P_gamma 是扩大源的实际累计临界耗散，不等于原 P_chi，不免费支付。这里“分离”指固定出生权 w_sep 的闭支撑与 chi 的闭支撑有距离至少 d；不声称生成涡量或有黏性旋流此后仍保持紧支撑。记 eta_gamma、eta_sep、eta_old 使 eta=eta_old+eta_gamma+eta_sep；U=H(beta eta_old)+H(beta eta_gamma)+H(beta eta_sep)+H((1-beta)eta)。总远尾仍以总 eta 支付，不把总场物理能量分别强加给标签。

原目标 W_sep(a,t)=-3∫_a^t∫ H(beta eta_sep)chi² f² dA ds，保留符号。Omega_sep 满足真实同漂移零初值 (partial_s+b·grad-nu L5)Omega_sep=partial_z(w_sep F²)。每个终端 t 对应各自真实反向查询。

## 2. 定理148A：正距离与有限漂移成本下的实际分离源预算

用147的真实接收强迫 Q_chi=-3 beta partial_z(-L5)^-1(chi² f²/r³)，反向 Z 满足 -Z_s-b·grad Z-nu L5 Z-2UZ=Q_chi，Z(t)=0。令 A=r² Z、J=r² Q_chi、Y=A/r=rZ。147的精确配对为 W_sep=∫_a^t∫ A S_sep dA ds，其中 S_sep=partial_z(w_sep f²/r)。共轭 L_-1(rY)=r(Delta_3 Y-Y/r²)，b·grad r=b^r，给
-Y_s-b·grad Y-nu Delta_3 Y=(U-nu/r²)Y+J/r, Y(t)=0. (148.1)
U-nu/r²=b^r/r-nu/r²<=|b^r|²/(4nu). (148.2)
令 K_b(t)=nu^-1∫_a^t||b(s)||_∞² ds。它是实际正则区间的无量纲速度预算，不是由 E_a 自动支付。此处固定坐标球，不宣称 Galilean 不变的漂移成本。

源测度 dmu_sep=r|S_sep| ds dA，且
r|S_sep|<=2w_sep |f f_z|+|partial_z w_sep|f²
<=C(1+R/d) r[(f_z)²+(f/r)²].
理由是 cutoff 导数仅支撑 B_(R+2d)，r|partial_z w_sep|<=C(1+R/d)；2|f f_z|<=r(f_z²+f²/r²)。所以 mu_sep([a,t]×H)<=C(1+R/d)Dphys(t)/nu。

接收强迫的两个界：
(i) 147C 的实际角向核及三维 Hardy 给 |J(y)|<= (9/2)beta(y)∫ g_chi(x)²/|x-y|² dbar x，g_chi=chi f/sqrt(r)，故 ||J||∞<=18 D_chi。于是对 A_near=B_(R+d/2)，||1_A_near J/r||_(L^(3/2)_3)<=C(R+d)D_chi<=CR D_chi；柱坐标下 r^(-3/2) 对 r dr dz 在有界球可积。
(ii) 若 y∉A_near，beta(y)非零则 |y|<=3R。原五维 Hodge 角向核相对 dA_y 的绝对值 <= C r_y² |x-y|^(-4)（此处 x,y 的欧氏距离也可用截面最小距离下界，角向积分保留）；x∈B_R 与 y 的距离至少 d/2，故 |1_A_near^c J/r|<= C R d^(-4)N_chi。第二界是接收查询的非局部直接远尾，不假设涡量从未输运。

在物理三维扩散 dX=b(s,X)ds+sqrt(2nu)dB 上，以 (148.2) 对真实 Y 做 Feynman–Kac 上界。可先在 r>epsilon、|x|<L 停止过程：147给 A 与 Z 在固定正规区间 bounded，故 Y bounded 且 r=epsilon 时 |Y|<=epsilon sup|Z|；空间远边界随 L→∞ 击中概率趋0。V=U-nu/r² 上界可积，任意停止时刻的指数均<=exp(K_b/4)，所以轴上和无穷远边界项消失，得到
|Y(s,y)|<= exp(K_b(t)/4)∫_s^t E^b_(s,y)|J(l,X_l)/r(X_l)| dl.
只在此正规适用域使用，不对弱解直接假设奇异势 Feynman–Kac 合法。对 far 强迫直接用(ii)的 sup；对 near 强迫，Girsanov（参考过程 X^0=y+sqrt(2nu)B）密度 L=exp(∫b/sqrt(2nu) dB-1/2∫|b|²/(2nu))。正规区间确定性 K_b 有限，指数鞅及 Holder q=3,p=3/2 给 ||L||_3<=exp(K_b/2)，因 E L³<=exp(3K_b/2)。y 属真正分离出生区（|y|>=R+d），near 终点距离>=d/2，故对 h=1_A_near J(l)/r，
E^b |h(X_l)| <= exp(K_b/2)(E^0 |h(X_l^0)|^(3/2))^(2/3)
<= C exp(K_b/2) [nu(l-s)]^-1 exp(-c d²/[nu(l-s)]) ||h||_(3/2).
用 tau^-1 exp(-c d²/tau)<=C d^-2 exp(-c' d²/tau) 对 0<tau<=nu(t-a)，合并(i)(ii)，
sup_{a<=s<t, |y|>=R+d}|Y(s,y)| <= C exp(C K_b(t)) [ R/d^4 ∫_a^t N_chi + R/d² exp(-c d²/[nu(t-a)]) P_chi(t)/nu ].
由精确 W_sep=∫Y (r S_sep) ds dA 与 mu_sep 支付得到一般 d 界
|W_sep|<= C(1+R/d) exp(CK_b) Dphys/nu [R/d^4 ∫ N_chi + R/d² exp(-c d²/[nu(t-a)]) P_chi/nu].
当 d/R 为固定比例时，写作
|W_sep(a,t)|<= C_d exp(CK_b(t)) [ Dphys(t)/(nu R³) ∫_a^t N_chi(s)ds + Dphys(t)/(nu²R) exp(-c d²/[nu(t-a)]) P_chi(t)]. (148.3)
常数 C_d 依赖比例及固定截断形状，不依赖尺度。两项分别为查询远尾与实际传播后的近端查询，非实际 work 的正负项精确拆分。此为绝对值充分上界，故也控制正功。没有支付 K_b 本身。

直接推论：N_chi<=2R² D_chi（chi 支撑 B_R，D 的 1/(2r²) 项），于是
|W_sep(a,t)| <= C_d exp(C K_b(t)) Dphys(t)/(nu² R) P_chi(t). (148.3R)
当 P_chi>0 且 W_sep>=theta P_chi（theta>0），必须 exp(CK_b) Dphys/(nu² R)>=theta/C_d。这不是局部非重复支付下界，因为 Dphys 是整个父解区间且 K_b 未独立控制。P_chi=0 时 W_sep=0。

定向文献实际 web 检索：Feynman–Kac 经典公式见 https://maxim.ece.illinois.edu/teaching/spring23/SDE_book.pdf 的检索文本 Theorem 13；本稿只用标准 Itô、Girsanov 指数鞅和高斯估计，并给出所需指数推导。不声称这些经典工具或组合是文献首创。未作完整文献排查。

## 3. 同源/邻接预算与条件性接回145

NS-144A 应用于 gamma 源，L_gamma(s)=∫|eta_gamma|dA<=2 P_gamma(s)/(sqrt(3)nu)。由 beta 截断后的实际 Hodge+Hardy：
3∫_a^t∫|H(beta eta_gamma)|chi² f² dA ds
<=18∫ L_gamma D_chi
<=12sqrt(3)/nu² ∫_a^t P_gamma(s) dP_chi(s)
<=12sqrt(3)/nu² P_gamma(t)P_chi(t).
不能用完整 U_gamma 的某个 signed 界替代任意截断的绝对功；上式是对截断涡量重新使用 Hardy，合法。

若 P_gamma(t)<=nu²/(24sqrt(3))（扩大源耗散前件）且 C_d exp(CK_b(t))Dphys(t)/(nu²R)<=1/4，则所有前缀上 gamma 源功<=P_chi/2，真正分离源功<=P_chi/4，原 cutoff 成本145B<=P_chi/4+C_R。旧源及总远尾仍用145A/C 的 k_R,K_R（固定截点旧涡量数据）。合计消耗原 2P_chi 的一半，得到
N_chi(s)+P_chi(s)<= A_R(s)+∫_a^s k_R N_chi,
sup_[a,t](N_chi+P_chi)<= A_R(t) exp(K_R(t)), A_R=N_chi(a)+C_R. (148.3C)
不需要扩大球涡量 L¹ 浓度小性，也没有假定原接收者 P_chi 小；但是 P_gamma、K_b 与物理尺度比的联合控制仍是额外前件，不能把扩大源当成免费同源。此为固定窗口正规区间条件估计，不是 epsilon-regularity 判据。

## 4. 定理148B：固定正距离的纯外源正压缩，实际接收者及扩大源 P 同趋零

精确量词：固定 nu,R>0，取 d=R/8 和上述固定 chi,gamma,beta。任意给定正的小性容差 eps>0，存在一族真实光滑轴对称无外力 NS 解（均用同一指定 nu，各成员不同光滑紧支撑纯旋流初值），其正规终端 T_mu→0，旧涡量初值为零；有 sup_[0,T_mu] (N_chi+N_gamma)<eps，P_chi(T_mu),P_gamma(T_mu)→0；真实 W_sep(0,T_mu) 趋严格正常数，且 N_chi(T_mu)-N_chi(0) 趋同一个正数。因此 W_sep/P_chi→+∞，不可能仅凭两个接收/扩大窗的临界质量小及各自累计耗散小，推出任意统一 W_sep<=C P_chi。出生源严格分离，不是 cutoff overlap 的重命名。固定 R 下本构造全局源能量、全局环量及漂移预算增大；不否定148A或任何含统一临界物理小性的定理。

### 4.1 实际 Euler 源生成的初始负 U

选择非零光滑紧支撑四维旋转不变的 F_s^0,F_r^0。接收者支撑于 B_(R/4)；源支撑于轴向 z 近 7R/4、r 足够小的紧区域 S⊂ B_2R\overline B_(R+2d)，与两边界正距离。可取 away-axis 支撑使初始三维向量 rF e_theta 光滑紧支撑。源-only 的真实 Euler 光滑局部解 u^E 初值纯旋流 r F_s^0 e_theta，b^E(0)=Omega^E(0)=0。在 t=0，由轴对称真实方程 Omega_t=partial_z(F²) 及 Hodge，
U^E_t(0)=-partial_zz(-Delta_5)^-1 (F_s^0)²。
五维 Newton 势 Γ5=c5|X-Y|^-3，离支撑的核为
K(X,Y)=3c5 (|X_perp-Y_perp|²-4(z-z')²)/|X-Y|^7.
选择 S 足够窄，所有 x∈B_(R/2) 与 y∈S（含四维径向角）满足 K<0 且距离正；非零平方源和紧致性给 U^E_t(0,x)<=-2kappa<0。由真实光滑时间连续性（轴上 U 以正则延拓定义），取固定 T0>0 小，使 U^E(s,x)<=-kappa s 于 B_(R/2)，并使 source material support 仍在 B_2R\overline B_(R+2d)、receiver material support 仍在 B_(R/2)。进一步选择 T0 使下面统一漂移界乘 T0 小于源支撑与 supp gamma 的距离一半。T0 按固定剖面和统一高阶初值界选择，而非依赖趋零黏性。

在真实 b^E,U^E 上定义被动旋流 F_r^E，(partial_s+b^E·grad)F_r^E=-2U^E F_r^E，初值 F_r^0。f_r^E=rF_r^E，n_r=∫|f_r^E|²dA；支撑始终在 chi=gamma=1 的内部。由 div_2 b=-U 和 f 方程有 n_r'=-3∫U^E |f_r^E|²dA>=3kappa s n_r，n_r(0)>0。故
Δn=n_r(T0)-n_r(0)>0. (148.4)
Euler 源支撑随同一物质流演化，其 Omega^E 初值0、沿同一流只由源支撑内的 partial_z(F_s^E)² 生成，故所有 eta^E 支撑在 beta=1、w_sep=1 的固定外区（T0 内）。没有预置子午压缩。

### 4.2 小黏性基准族与泄漏控制

令 mu→0+，c_mu=nu/mu，delta_mu=rho/c_mu，rho>0 固定后可任意小。考虑黏性 mu 的真实三维 NS，初值纯旋流 r(F_s^0+delta_mu F_r^0)e_theta。由标准高阶 Sobolev 能量（黏性项非正）及差分 Gronwall，在共同 [0,T0] 存在真实光滑解 u^mu，高阶界独立小 mu，且 u^mu→u^E 于 C_t H^k_3（先取固定充分高阶的光滑初值、在更高阶取统一界，差分中的 mu Delta u^E 与 delta_mu 初始差为小量）。无边界光滑无黏极限经典参见实际检索 Masmoudi, Examples of singular limits in hydrodynamics, https://math.nyu.edu/~masmoudi/handbook.pdf §2.1 Thm2.1；本稿并不调用有边界的 Kato 边界层假设。轴对称由唯一性保持。子午与旋流分量是物理反射投影，收敛保持；U=b^r/r 及其需要导数由轴上积分公式与高阶 C^m 控制。lifted b=(b^r y/r,b^z) 在R5 的速度与一阶导数、U及一阶导数统一有界并收敛。

实际 F^mu 方程线性于 F（但 b^mu,U^mu 为同一实际解），(partial_s+b^mu·grad-mu L5)F=-2U^mu F。因此按初值线性分解 F^mu=F_s^mu+delta_mu F_r^mu，各分量使用同一实际 b^mu,U^mu，初值分别 F_s^0,F_r^0。此处是旋流初始标签，不是将 F_s/F_r 独立求解非线性 NS，也不删除平方源的交叉项。由于漂移与势高阶统一收敛，F_r^mu→F_r^E 于固定空间 C¹、时间一致：差分方程强迫为 mu L5 F_r^E、系数差乘已知 F_r^E 或其导数；在R5 用最大值/Gronwall及一阶交换项估计即可。

为放大 c_mu 时不把一般 O(mu) 无黏极限误当作源泄漏消失，另给严格指数估计。lifted F_s^mu 的时间反向扩散表示：从当前 X∈lift(supp gamma) 出发，Y_0=X，dY_tau=-b_lift^mu(s-tau,Y_tau)d tau+sqrt(2mu)dB_tau，乘势 exp(-2∫_0^s U^mu(s-tau,Y_tau)d tau)，终端取 F_s^0(Y_s)。该公式由 Itô 时间反转直接得出。记 g>0 为初始 source 与 supp gamma 的 lifted 距离，T0 sup |b_lift|<=g/2。若 F_s^0 或其一阶导数在 Y_s 非零，则 sqrt(2mu)|B_s|>=g/2，概率<=C exp(-g²/(C mu T0))。同一布朗路径的起点导数流满足确定性线性 ODE，范数<=exp(C T0)，势权及其起点导数有统一界；在期望下求导仅涉及 F_s^0 或其导数的支撑事件。故
sup_[0,T0] sup_lift(supp gamma)(|F_s^mu|+|grad_5 F_s^mu|)<=C exp(-c0/mu). (148.5)
这是实际源在近接收/扩大窗内的泄漏，不是指定无漂移热模型；常数依赖固定 T0、剖面和 gap。黏性非零时并未声称全时支撑分离，分离源标签仍由固定出生权保证。

### 4.3 实际生成速度收敛而非冻结 Hodge 近似

记 base 黏性 mu 的实际 w_sep 生成速度为 v_sep^mu（NS-142.1），解
v_s-mu Delta v+P_Leray[(b^mu·grad)v+(grad b^mu)^T v]=P_Leray h_sep^mu，v(0)=0，
其中 h_sep=w_sep f²/r e_r=-w_sep(u_theta·grad)u_theta，故光滑 H^k 乘积收敛可直接使用真实物理向量，无需以粗 r^-1 奇性作先验。Euler 背景 w_sep=1 于 f_s^E 的支撑，且 (grad b^E)^T b^E=grad(|b^E|²/2)，因此 v_sep^E=b^E 满足相应投影方程（零初生），由线性唯一性绑定。高阶差分能量使用统一光滑 b 系数、mu Delta b^E 和 h_sep 差作为小强迫，不以 1/mu 吸收，给 v_sep^mu→b^E 于 C_t H^k_3（k 充分大）。再以 beta 截断角向涡量；beta curl b^E=curl b^E。Biot–Savart/Hodge 的 Fourier 导数恒等式、beta 的光滑乘积、Sobolev 嵌入及 |v^r/r|<=|grad v| 得
H(beta eta_sep^mu)→U^E uniformly on [0,T0]×B_R.
此为同一真实漂移、平方源（包括实际交叉项）的生成分量收敛，且压力通过 Leray/Hodge 保留。

### 4.4 恢复固定 nu 与真正正净生产

令 u_mu^nu(t,x)=c_mu u^mu(c_mu t,x)，p_mu^nu=c_mu² p^mu(c_mu t,x)，T_mu=T0/c_mu。代入方程得精确给定黏性 nu=c_mu mu 的真实无外力 NS；初值是 c_mu source 加 rho receiver 的光滑纯旋流，旧 Omega(0)=0。生成标签的速度同样按 c_mu 变换（真实同漂移方程与零初值），故 U_sep,near^nu(t)=c_mu H(beta eta_sep^mu)(c_mu t)。

在重标度基准时间 s∈[0,T0]、supp gamma 上，由(148.5)及 receiver 收敛，
c_mu F^mu(s)=c_mu F_s^mu(s)+rho F_r^mu(s)→rho F_r^E(s) in C¹ (uniform time).
于是 sup N_chi,N_gamma 的极限为 rho² sup n_r，N_chi(T_mu)-N_chi(0)→rho² Δn。P_chi(T_mu),P_gamma(T_mu)→0，精确 c_mu P_chi(T_mu)/nu→rho²∫_0^T0 D(f_r^E)ds>0（gamma 同理）。证明用实际 D(f)=∫(|grad f|²+f²/(2r²))dA，f=rF 使轴端合法，截断支持有限，C¹ 收敛足以支配；f_r^E 支撑于 chi=gamma=1 内，正量来自非零 f_r^E。任选 rho 足够小以保证 sup(N_chi+N_gamma)<eps 对所有充分小 mu 成立。
实际 signed cross work（dt=ds/c_mu 抵消生成 U 的 c_mu）：
W_sep(0,T_mu)=-3∫_0^T0∫ H(beta eta_sep^mu)(s) chi² [c_mu f^mu(s)]² dA ds
→ -3rho²∫_0^T0∫ U^E(s)|f_r^E(s)|² dA ds =rho² Δn>0. (148.6)
因此 W_sep/P_chi→+∞. (148.7)
实际原 cutoff 累计边界项也趋零：b_mu^nu dt=b^mu ds 有界，chi 导数支撑上 f_r^E=0，扩散边界另有 c_mu^-1 时间因子；old 零。gamma 源累计绝对功由§3 P_gamma P_chi→0，真实远尾可由同一基准涡量的 beta 外截断收敛为零与时间幅度抵消验证（不能用固定 R 下发散的物理粗上界宣称它小）。故真实局部净质量增量由真正分离旋流的生成场驱动，不是从初始旧流或重叠的局部生成偷取。

边界：固定 R 下 E^nu(0)=c_mu² E^mu(0)→∞，Dphys^nu(T_mu)=nu c_mu∫_0^T0||grad u^mu||² ds=O(c_mu)，全局环量通常随 c_mu 增长，K_b 也随 c_mu 增长（b^E 非恒零）。本构造否定局部小量单独吸收，未否定含尺度临界外部小性/漂移成本的估计。

## 5. 推论148C：固定全局 E 与小总物理耗散仍不自动支付缩尺度事件

给定 E_*>0，取上述 u_mu^nu 的标准 NS 自然缩放 lambda_mu=E_mu^nu(0)/E_*→∞，u'_mu(t,x)=lambda_mu u_mu^nu(lambda_mu²t,lambda_mu x)。同时将全部空间窗口缩为 R_mu=R/lambda_mu、d_mu=d/lambda_mu，终端缩为 T_mu/lambda_mu²，d_mu/R_mu=1/8。每条真实解的 E'=E_* 精确，Dphys'=Dphys^nu/lambda_mu=O(c_mu^-1)→0；N,P,W 原临界不变量，仍有小接收者与扩大源质量、P→0、正净增量及 W/P→∞。全局环量未被统一限制，E_*/R_mu 及 Dphys'/R_mu 等尺度比分别等于原固定 R 的比值，不小；K_b 标准缩放不变。反驳仅凭固定全局能量+趋零总物理耗散+两局部质量/耗散小，在全部 shrinking windows 上获得统一正功吸收的命题。不是同一父解的无限尺度链；不是单个解的首次奇异性或一般正则性反例。不能从不同初值的族推断一个解反复生成。

## 6. 证据、尺度、与下一步

NS 标准缩放下 K_b、P_chi、P_gamma、N、W、Dphys/(nu²R)、nu(T-a)/d² 均相应不变；(148.3)/(148.3R)在 d/R 固定时常数尺度一致。§4 的 mu→0→c_mu 恢复为指定黏性，是另一种幅度/时间换算，不混同标准缩放。所有解析推导仅正规光滑全空间轴对称对象；未得到独立同行审查或 Lean 证书。经典 Hodge、Feynman–Kac/Girsanov、光滑无黏极限为工具；本稿的实际分离源反例和组合预算未确认原创性。

实际 BRK state/contract/frontier 同 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5 root obligations not individually certified，consumers/payments/verified_results 空。related-debt 文本无匹配；joint-budget unknown无证书边；history real dynamics/infinite scale 未建立；budget mapping not-established；旧周期分支 stagnation/delta 仅启发，不能裁定本轨。未提交新 Lean 或修改生产账本，完整成本未知。现有冻结域是规范化周期光滑瞬时场，不覆盖本稿。当前 Ξ v0.10，主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、父前置 XI-REPLAY-ANCHOR-DESCENT-01、当前 XI-REDUCED-RECORD-OWNER-LIFT-01 保留；本稿实际出生权不自动等于 AH occurrence，未支付 owner lift、Hall 或 source-owned growth。128/129 静态验收仍开放。

五维：Object 同一真实局部二次接收、具有正出生间隔的真实源标签；Recovery 真实 signed work 与分离距离的条件界，完整近轴/跨记录绑定仍无；Budget 明确扩大源 P_gamma 不是原P，物理源测度乘实际漂移成本，必要尺度比而非重复独立容量；History 单固定截点、各反例不同有限正规父解，未建立同父首次奇异；Uniformity 估计具有正确缩放且反例严格保留出生间隔比例，固定R低全局尺度比的正功无界仍未得到。无 NS、BRK、Gate P 或 Ξ 结算。

NS-149 建议：停止只改中间范数，研究真正正外源事件的 source-side 尺度临界支付。在 148.3R 的 necessary condition 中，试把 K_b 的全空间 sup 速度成本改为与实际源—接收路径关联的局部物理支付，并证明一次 W_sep>=theta P_chi 的事件在相应源域/时空管道具有不可重复的明确正成本（或给出保持局部尺度临界前件的真实反例）。需同时保留近邻 P_gamma 的真实产生历史、净增长阈值与跨窗口重复占用；禁止仅凭不同初值缩放族宣称同父循环或把临界比中 R 的损失删除。若不能降低额外漂移前件，明确条件范围，考虑从具体正事件反推必要物理载体，而非继续堆叠充分范数。
