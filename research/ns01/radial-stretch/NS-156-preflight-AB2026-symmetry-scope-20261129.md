# NS-156 前置审计：Alpöge–Buckmaster 2026 无外力爆破声明的对称性、证书与角向投影缺口

日期：2026-11-29。径向基准 main 9219a865fe87d507e1eb784309f99138c1c03e93；直接接续 [NS-1—155 全局复盘](NS-1-155-global-review-20261129.md) blob a64e09b0adc5d7bce4f9fd23bb2e559d20887bed 的§7 A（外部适用域审计优先）。本轮只执行该有界任务，不是NS-156长龄功吸收证明，不改变NS-01／Ξ的全局主目标。证据：实际公开原文与作者仓库核对、经典定理的条件性推论及本稿手工解析的角向投影恒等式；未执行外部Lean、未核验数值证书、未独立同行复核。不得据此宣布一般NS已解决或本路线已证明正则性。

## 1. 原文与当前证书状态（实际读取）

Alpöge–Buckmaster, Finite-time blow-up for the Navier–Stokes equations, 2026-11-20, 79页版本。
- 作者仓库 https://github.com/tristanbuckmaster/navier-stokes ，本轮实际读取 main commit ad53419de079eb8f95f60313473374624a348546。
- 论文 https://github.com/tristanbuckmaster/navier-stokes/blob/ad53419de079eb8f95f60313473374624a348546/paper/finite-time-blow-up-navier-stokes.pdf 。登记索引 https://clopen.solutions/submissions/navier-stokes-finite-time-blow-up-navier-stokes/v1/ 。本轮通过索引所关联PDF的可检索文本实际阅读§1.1、1.2、1.5，Theorem 7.1，Appendix B.1、C.1的有关段落。PDF直链下载被不支持的Content-Type拒绝，索引PDF页面截图请求403；没有独立视觉检查原图或完整79页逐行审阅。以下对称性由原文文字、公式而非图像推断。
- 作者的 https://github.com/tristanbuckmaster/navier-stokes/blob/main/lean/README.md 和根README明确说明形式化与纸本陈述的对应边界；实际读取。Theorem 1.1的形式版本由PeriodicSimilarityProfileExists给BreakdownOnSpace/BreakdownOnTorus，不含(1.6)的爆破速率及剖面收敛；Theorem 7.1的形式版本由certificate产生weak profile，不直接记录近似距离及光滑性，另有库中通向breakdown的链；Appendix B形式化给CellSystemCondition等条件→breakdown。作者声明允许三个标准公理，这不是本轮读取实际依赖或重建结果。
- 证书hash（原文§1.1）：3f7a335b84b6c7631742cacc5343dfcd11cf72f5221ff79b2b9268790b4b22c5。数据文件及128-bit Arb/FLINT区间验证仍未在已读main公开；2026-11-20最终补丁的Lean包在组装发布时未重建。hash不是存在性证明。未独立验证任何一个完整外部proof chain；不宣称外部主张错误。
- Tao 2026-11-20 https://terrytao.wordpress.com/2026/11/20/unforced-euler-singularity-unforced-navier-stokes-singularity-and-the-generalized-riemann-hypothesis/ ：实际读取，策略是数值构造backward DSS再严格扰动恢复，指出证明稿仍需完善。不是独立全证书验收。

冻结外部条件链：实际合格数据 D → certificate（Appendix B）→ 非零光滑剖面W（§7）→ 紧支撑光滑有限能量无外力NS爆破解（§1、§5）。目前不能使用D已满足全部条件作为已证事实。纸本给速率/收敛的额外自然语言命题也不得用已公开的条件性形式statement替代。以下所有关于实际恢复解的结论都在这些明确条件下。

## 2. 对称性差异是对象差异，不是小参数误差

AB原文§1.1第4页、B.1式(B.1)—(B.2)、C.1第70—71页明确：数值近似Wbar不是axisymmetric。指定N=19，关于第三坐标轴旋转2pi/19协变，关于第一坐标轴旋转pi协变；自相似时间平移半周期同时绕z轴旋转pi/19；近似周期约0.36。论文§7.1/7.4的条件profile恢复保留指定离散时空对称（但“保留有限群对称”本身不能逻辑推出恰好只有该群，故不能只凭此证明精确W非轴对称）。B.2的柱坐标谐波E_l(theta,phi)=exp(i[2pi(2l2-l1)theta+19 l1 phi])，theta=s/S。其角向允许m∈19Z，时间模态与m/19满足奇偶耦合；严格SO(2)轴对称只允许柱坐标分量的m=0。勿将Cartesian各分量的Fourier编号与柱坐标分量混淆。原文C.1还讨论角向平均场与m=19谐波；没有实际数据可在本轮测其模态能量。

### 定理 A（经典Liouville的直接推论，非新Liouville定理）

设W为AB (1.2)—(1.3)的非零光滑剖面，周期或旋转周期，统一|W(s,y)|<=C/(1+|y|)，粘性归一化为1。则W不可能在整个自相似历史上关于经过相似中心的同一固定轴严格轴对称。

证明：由AB(1.4)恢复的u_*(t,x)=(T-t)^(-1/2) W(log(T/(T-t)), x/sqrt(T-t)) 是(-infty,T)上的真实光滑无外力NS解，且|u_*|<=C/(|x|+sqrt(T-t))<=C/r（r为距所选固定轴的距离）。若W始终轴对称，则任取t0<T，在(-infty,t0)上限制u_*并平移时间到(-infty,0)，它是有界的轴对称古老弱解（界C/sqrt(T-t0)），满足C/r。Koch–Nadirashvili–Seregin–Šverák, Liouville theorems for the Navier–Stokes equations and applications, Acta Math. 203 (2009) 83–105, DOI10.1007/s11511-009-0039-6, preprint https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf Theorem 5.3（本轮实际读取原定理、证明相关文字及第16页截图）直接给u_*=0。任取t0<T，故W=0，矛盾。无须假设u_*全空间有限动能，古老解定理不要求此项。若改变粘性，按标准幅度/时间换算，结论不变。证毕。

这给出即使AB数据最终通过验收，也不能将其非零精确剖面认作本路线严格轴对称剖面。只证明固定轴经过相似中心的命题，不推断任意时变轴或其他对象类。有限能量恢复解与原无限空间衰减DSS剖面须区分；后者的1/|y|尾不保证L²有限。

### 定理 B（条件性非轴对称主尺度存留）

进一步假定AB的实际profile是周期S、isometry I，且纸本Theorem 1.1的(1.6)恢复估计成立。记P0为固定z轴的SO(2)旋转协变投影，Q0=I-P0。P0在dot H1中是正交投影（旋转群酉，Haar平均）；W∈dot H1且W趋零。定理A保证存在s0使d0=||∇Q0 W(s0)||₂>0（如果每个s梯度为零，则Q0 W为空间常量，衰减迫使为零）。沿相位s_n=s0+nS，d(s_n)=d0。

由(1.6)的自相似版本||∇(Utilde(s)-W(s))||₂<=C exp(-kappa s)（纸本§1.1，非形式statement已认证的结论），
||∇Q0 Utilde(s_n)||₂ >= d0-C exp(-kappa s_n) >=d0/2
对充分大n。物理还原||∇Q0 u(t_n)||₂=(T-t_n)^(-1/4)||∇Q0 Utilde(s_n)||₂（T=1时t_n=1-e^(-s_n)），故
||∇Q0 u(t_n)||₂ >= (d0/2)(T-t_n)^(-1/4).
在总梯度具有纸本同阶上界的条件下，非轴对称梯度分量占比沿该子列有剖面依赖的正下界。未计算d0、未声称uniform all phase、未给跨证书一致常数。这个推论只需条件profile和纸本恢复估计，不需要知道实际未发布的每个模态；它不证明外部claim自身，也不把dot H1爆破速率本身当作L∞ Type I上界。对固定通过相似中心的其他轴可重复同一证明。若要断言任意偏心轴的真实恢复解，须另外绑定奇异点和轴，未在此扩大。

## 3. 定理 C：角向平均的精确Reynolds应力与环量缺口

设任意真实光滑三维无外力NS解u（先在固定正规时空区间），按SO(2)协变平均分解：
v=P0 u, w=u-v, P0 w=0。
定义R=P_tensor(w⊗w)，tensor按R_alpha两次协变旋转后作Haar平均。因为旋转平均与div、grad、Laplace及时间导数交换，而混合项P_tensor(v⊗w+w⊗v)=0，得
v_t+(v·∇)v+∇pbar=nu Δv-div R, div v=0. (A)
也可在自相似变量中投影并保留(1/2)(v+y·∇v)，交叉项同样消失。该等式对实际平均场成立，不是独立外力构造。压力梯度部分可吸收到pbar，不能不加证明删除solenoidal部分。

在柱坐标的旋转协变分量，R_{ij}=⟨w^i w^j⟩_phi。令f_v=v^theta, b_v=(v^r,v^z), Γ_v=r f_v。由对称张量的柱坐标散度
(div R)_theta=∂r R_{rθ}+2R_{rθ}/r+∂z R_{zθ}
（平均后角导项为0），有精确
(∂t+b_v·∇-nu L_-1) Γ_v= -r^-1 ∂r(r² R_{rθ}) - ∂z(r R_{zθ}), (B)
L_-1=∂rr-r^-1∂r+∂zz。
取g=-div R，则F_v=f_v/r方程比154多出g^theta/r。对于154的任意匹配凸函数β_k，原能量/耗散的加权余额必须新增
∫ r² β_k'(F_v) (g^theta/r) drdz =∫ r β_k'(F_v)g^theta drdz.
Omega_v方程也新增(curl g)^theta/r。故154.5、155的高源因果表示及有限物理余项不能直接继承为平均场无外力定理。Γ_v有界可来自外部profile pointwise界，但不等同于原严格轴对称最大值原理；平均后因果源与接收者均改变。

在AB条件周期剖面上，若其SO(2)平均非零且投影应力力是纯梯度（整个历史P_Leray div R=0），则平均场经原变量恢复是无外力轴对称古老解，仍满足C/(|x|+sqrt(T-t))，定理A的Liouville论证强制平均为零，矛盾。故在“平均非零”的条件下，非轴对称余量的无散度动量转移不能整体被吸收到压力；这里不是证明旋流方向的单个stress项必非零，也未取得正功符号或下界。

### 离散对称不能代数推出(B)右端消失

m和-m模态的乘积可进入零角模态。更具体的兼容瞬时场例子（不是NS轨道）：取m=19，a(r)为非零光滑紧支撑于离轴环带的函数，p(z)为非零光滑紧支撑奇函数、q(z)为偶函数，令pq不恒零；A=a(r)p(z), B=r a(r)q(z)，ψ=A cos(mθ)+B sin(mθ)。令w=curl(ψ e_z)，则w^r=∂θψ/r,w^θ=-∂rψ,w^z=0，光滑有限能量、散度零、角平均为零。它具有C19及R_*=(x1,-x2,-x3)的协变，因为ψ(r,-θ,-z)=-ψ(r,θ,z)，且绕z旋转2pi/19不变。直接角平均得
R_{rθ}=m/(2r)(A B_r-B A_r)=m/(2r)a(r)^2 p(z)q(z),
R_{zθ}=0。
右端径向通量-r^-1 ∂r(r²R_{rθ})并非恒零。乘cos(2pi s/S)还可满足AB半周期空间旋转关系（仅运动学，不声称解NS），应力乘其平方。这证明离散对称甚至该时空谐波选择规则不能凭代数删除角向stress。实际NS动力学可能给进一步抵消，但需独立证明。标准NS缩放u_λ=λu(λ²t,λx)下R_λ=λ²R(λ²t,λx)，(B)右端随λ²缩放，与Γ的时间导数同阶；固定角模态数没有自动的物理收缩小因子。

## 4. 纠正全局复盘的范围并裁定下一步

已知轴对称Type I排除不能被忽略。Chen–Strain–Tsai–Yau, Lower bound on the blow-up rate... II, https://arxiv.org/abs/0709.4230 （正文刊于 CPDE 34, 2009, 203–232），实际核对摘要中时间Type I点值界的适用强解；前篇 https://arxiv.org/abs/math/0701796 及其PDF Theorem1.1（已读截图）给更具体(r²-t)^(-1/2)界，但含压力等前件。Seregin https://arxiv.org/abs/2006.04140 的局部Type I能量定义另有适用域。Ożański–Palasek（注意是双作者），Ann. PDE 9,15 (2023), https://doi.org/10.1007/s40818-023-00156-7 给严格轴对称强解weak L³的定量控制。本轮核查上述经典结果，不混同不同Type I定义。上次复盘“NS-150—155尚未排除Type-I/DSS尺度账本”的字面只针对本项目新增必要条件，不得理解为严格轴对称Type I仍是开放候选。当前径向主轨的全局目标仍为有旋流严格轴对称、超出已知Type I排除的实际Type II机制，而非复制AB的非轴对称DSS。

- 外部对象核对已完成到足够裁定适用域：AB的条件非零profile机制不是原严格轴对称对象，不能直接否定原154/155，也不能用其近似角平均验证原无外力定理。
- 对该外部构造的actual finite-data证书检查仍阻塞。没有公开数据不能计算Γ_v、原消费者改造后的stress功或d0，不能构造其具体轨道数值图，未重建Lean。若作者释放证书可另开有界证书/对象核查，不在此预设结果。
- 不把三维角向mean投影自动认作真实无外力轴对称父史；若未来研究一般三维近轴对称，必须另定义stress消费者与相位/预算，不能暗中扩展NS-154的作用域。此轮不激活这一新任务。
- 仍保留上次复盘§4的原目标：实际固定阈值短物理滞后、长耗散年龄集合Q上的signed work满足 W_Q <= (1/2-epsilon)P_c+C 才能走向原续解。AB并未支付该目标，也没有提供其严格轴对称反例。
- 按复盘优先级建议接下来执行原静态成果128/129的有限验收，恢复五项具体轴向包络、独立平方范数O(1)误差及原稿/量词，再决定是否尝试有界NS-156。用户若明确继续径向动态，则只攻真实共同carrier的短滞后signed coercivity，并加入既有Type I/weak L³排除作为已知边界；不再增设纯全局代理。保留Ξ v0.13 genuine first-hit coercivity，不以本审计的角向模态差异制造AH需求。

## 5. BRK 证据

本轮实际读取 NS_INTERACTION_DEV_V01 state/contract/frontier 同一head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9、contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，5根未单独认证，consumers/payments/verified_results空，scope为归一化周期瞬时场。budget mapping/real dynamics/infinite scale未建立，joint-budget unknown无证书边，related-debt文本无匹配，delta/stagnation只为旧周期分支软信号。NS-127任务lean_be87643e2483405aa942262b831b4add当前verified-lemma，仅五径向L²预算、debt_settlement=false，不覆盖本轮对称性/外部PDE。未提交新Lean、未改生产契约、未结清任何债务，完整成本未知。
保留Ξ v0.13 主桥 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、当前 XI-FIRST-SINGULAR-DISJOINT-GROWTH-01、实际 XI-SOURCE-ARRIVAL-TO-FIRST-HIT-COERCIVITY-01。

五维：Object=条件外部DSS与本轨严格轴对称对象区别；Recovery=条件profile非轴对称与主尺度余量的数学推论、角平均的精确强迫缺口；Budget=角向应力未付，未获得原signed work吸收；History=外部profile/有限能量恢复分开，非同父轴对称奇异史；Uniformity=d0依赖实际profile，固定离散群不保证stress小，未核验数值证书。结论仅为可靠的范围裁定及经典定理/投影公式组合，不声称论文级首创性。