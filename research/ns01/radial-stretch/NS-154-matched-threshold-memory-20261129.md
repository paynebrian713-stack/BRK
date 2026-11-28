# NS-154：同阈值源—接收者匹配、固定振幅有限余量及真实耗散年龄记忆

日期 2026-11-29。径向数学输入 [NS-153](NS-153-threshold-signed-compression-20261129.md) blob 247e22f58e6ff9deb60ddd20fbd71dd32121a385；基准 main 1765d64022fee1de25e04aeab3b6109b0cf1bace（已包含 PR #55 的 Ξ v0.13 demand-comparison no-go）。直接依赖 [NS-152](NS-152-high-amplitude-source-20261129.md) blob 8e5d9b7a838e7fd6bbfc58b9b859fd835320550b、[NS-150](NS-150-stage-audit-fresh-birth-20261129.md)、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md)、[NS-133](NS-133-source-memory-skew-20261128.md) blob ea9ce79b12262249388618bc01b8b8b20030813c。唯一目标：解决153的高源/接收者不匹配及中间振幅源，判断瞬时抑制与真实延迟反馈的区别。新增结果：匹配凸能量、固定低振幅耗散及源功独立支付、同阈值冻结源负符号、实际超阈值累计功的有限余量同一性，以及短耗散年龄剔除后的长记忆必要性。手工解析候选，未Lean、未独立同行审查、未确认原创性。没有构造奇异解或证明NS无条件正则性。

## 1. 对象及精确全空间余额

沿用150/152/153的同一真实光滑有限能量三维全空间轴对称无外力NS，nu>0，正规紧区间[a,t]，轴正则、充分高阶Sobolev和衰减以保证原Hodge、实际传播和积分合法。若使用T_*<∞，始终假设首次不能续解且先在t<T_*上推导。物理归一化dbar x=dx/(2pi)，轴对称积分r drdz；截面dA=drdz，临界配对⟨v,w⟩_(r²)=∫v w r²dA。f=u^theta，F=f/r，Gamma=r²F，U=b^r/r，Omega=omega^theta/r，eta=rOmega。M=||Gamma(0)||∞<∞，实际最大值原理||Gamma(s)||∞<=M。E0=||u(0)||²_(L²(dbar x))/2，D=Dphys(a,t)=nu∫_a^t||grad u||²<=E0。物理几何梯度含U²、F²及标量|grad f|²。固定正规a有||F(a)||∞、||Omega(a)||₂、N(a)有限。N=∫r² F²dA，D_c=∫(r²|grad F|²+F²/2)dA，P_c=nu∫_a^t D_c；原真实式
N'+2nuD_c=-3∫U r² F² dA.
若P_c(a,T_*)<∞，150.1的已知旋流Serrin出口给续解；因此假设首次奇异则对每个固定a，P_c(a,t)→∞。此项采用已有150判据，未重新证明原文献的所有定理。
F方程 (partial_t+b·grad-nu L5)F=-2UF，L5=partial_rr+3/r partial_r+partial_zz；真实Omega方程同一左侧，源partial_z(F²)。对于凸C¹、分段C²且合法积分的偶函数β，使用div_2(r² b)=r²U、∫r² L5 β=-∫β（轴边界r β与r² β_r为零），得到
E_β'= -nu D_β -∫ U r² (2Fβ'(F)-β(F))dA,
E_β=∫r²β(F)dA，D_β=∫[r²β''(F)|grad F|²+β(F)]dA。
阈值处一阶导连续，无delta二阶质量；平滑逼近传递，等值集的弱梯度a.e.为0。固定正规区间下用适当空间截断合法，不把正则常数当uniform prior。记w_k=(|F|-k)_+，E_k=∫r²w_k²，D_k=∫(r²|grad w_k|²+w_k²/2)，P_k=nu∫D_k，同153，0<=D_k<=D_c。

## 2. 定理154A：匹配的凸临界能量

令H_k=(F²-k²)_+（152的实际高源密度），要求2Fβ_k'-β_k=H_k，且β_k=0于|F|<=k。记x=|F|，ODE积分得
β_k=0 (x<=k)，β_k=x²/3+k²-(4/3)k^(3/2)sqrt(x) (x>k). (154.1)
β_k(k)=β_k'(k)=0；β_k''=2/3+(1/3)(k/x)^(3/2)于x>k，因而2/3<=β''<=1，1/3 w_k²<=β_k<=1/2 w_k²（从k积分两次）。定义 mathcalE_k=E_βk、mathcalD_k=D_βk，(2/3)D_k<=mathcalD_k<=D_k。
mathcalE_k'+nu mathcalD_k=-∫U H_k r²dA. (154.2)
这一新增凸临界接收者与源H_k函数完全匹配；不是将原153的3w_k²+4kw_k误认作H_k。它的质量、耗散与原超阈值临界量有显式双边比较。数学创新候选是阈值匹配及后续支付组合，不是一般凸链式法则本身。

## 3. 定理154B：固定低振幅临界耗散的物理支付

对k>0，取互补截断熵
B_k(F)=x²/2 (x<=k)，kx-k²/2 (x>k)，x=|F|.
凸C¹，0<=B_k<=F²/2，B_k''=1_(x<k)。关键精确恒等式：
D_(B_k)=∫[r² 1_(x<k)|grad F|²+B_k]dA=D_c-D_k.
因为F²/2-w_k²/2=B_k。压缩权2F B_k'-B_k在低区为3x²/2，高区为kx+k²/2，故0<=2F B_k'-B_k<=3kx/2。乘r²换到物理测度，绝对压缩功<= (3k/2)∫|Uf|dbar x。由||f||₂<=sqrt(2E0)、nu∫||U||₂²<=D和时间CS，
E_(B_k)(t)+P_c(a,t)-P_k(a,t)
<=E_(B_k)(a)+(3k/2)sqrt(2E0(t-a)D/nu).
E_(B_k)(a)<=N(a)/2；E_(B_k)(t)>=0，故
0<=P_c-P_k<=N(a)/2+(3k/2)sqrt(2E0(t-a)D/nu). (154.3)
同样对E_(B_k)(t)给上界。物理预算中的U平方是实际总场的角向几何导数，不把生成标签单独当物理梯度。对于固定k,a和有限T_*，右侧一致有限。于是首次奇异假设下 P_k/P_c→1。 (154.4)
这是低振幅临界耗散的独立支付，不需要152的高源variation条件；但不能将k随t无界增大仍称统一有界。差额不仅包括低区梯度，还包括高区线性剩余的质量耗散，绝非只是有界振幅点值控制。

还可从匹配熵与原全能量比较：0<=F²/3-β_k(F)<=C B_k(F)（低区显然，高区=(4/3)k^(3/2)sqrt(x)-k²<= (4/3)kx <= C B_k）。因此 |mathcalE_k(t)-N(t)/3| 有界。原全工作与匹配工作之差的密度为r min(F²,k²) <=k|f|，故该差值积分也由同一物理预算支付。对154.2及原全式相减，得到 nu∫mathcalD_k=(2/3)P_c+O_(a,k)(1)。仅作为固定阈值的有限余量等价，不认作新独立容量。

## 4. 定理154C：固定低源对所有二次接收者的独立累计控制

固定任意ell>0，真实同漂移分解Omega=Omega_old^(a)+Omega_{<=ell}+Omega_{>ell}（两个新标签零初值，源密度分别min(F²,ell²)、H_ell）；Hodge线性分解U。NS-152的物理L²估计及144 Hodge核/HLS（153C已经核对实际标签L² vorticity/Hodge适用域）给
sup_{a<=s<=t}(||U_old(s)||₆+||U_{<=ell}(s)||₆)
<= C (||Omega(a)||₂+ell sqrt(D)/nu).
区别于153.5，直接估计整个接收密度 r F²=|f||F|，||r F²||_(6/5)<=||f||₃||F||₂。
物理GN ||f||₃²<=C||f||₂||grad f||₂，时间CS给
∫_a^t||f||₃² ds <= C E0^(1/2)(t-a)^(1/2)(D/nu)^(1/2)，∫||F||₂²<=D/nu。
故
∫_a^t∫ (|U_old|+|U_{<=ell}|) rF² dbar x ds
<= C (||Omega(a)||₂+ell sqrt(D)/nu) E0^(1/4)(t-a)^(1/4)(D/nu)^(3/4). (154.4R)
对所有接收密度0<=J<=C0 F²、固定C0，右侧只乘C0；包含原153权3w_k²+4kw_k<=3F²。它是固定截点/源阈值的物理独立上界，不依赖接收阈值、临界P或supN。没有宣称随着移动截点a和无界ell自动小性。

定义匹配高源work mathcalW_(ell→k)(a,t)=-∫_a^t∫ U_{>ell} H_k r²dA ds。原完整总工作(-∫U F² r²)由原N余额等于(N(t)-N(a))/3+2P_c/3；匹配差值用§3的k∫|Uf|支付，旧/低源差用154.4R支付，得到
mathcalW_(ell→k)(a,t)=(N(t)-N(a))/3+(2/3)P_c(a,t)+O_(a,ell,k)(1), (154.5)
其中O在固定a,ell,k、有限T_*上绝对一致有界，显式上界为 k sqrt(2E0(T_*-a) E0/nu) + 154.4R用t-a<=T_*-a,D<=E0。对首次奇异假设，
mathcalW_(ell→k)→+∞，liminf mathcalW_(ell→k)/P_c>=2/3. (154.6)
允许任意固定ell>=k，特别ell=2k、ell/k任意大。故中间振幅源对同一接收者的贡献有限；任意固定高源阈值以上的实际响应独立承担发散净正功。此为有界误差等价于原总临界工作，不是由有限物理能量直接约束该高源work。对任意一对固定ell,k，若mathcalW_(ell→k)在全时间前缀上统一有上界，则154.5给P_c有限，接150.1续解。不是无条件新regularity theorem。

## 5. 定理154D：真正同阈值的瞬时抑制及实际历史

用NS-133的A5=-L5、真实源G_k=partial_z H_k、v_k=A5^-1 G_k（这里v_k为标量势，不是速度）。固定正规时间冻结实际H_k，只保留即时出生source对U的导数
dot U_birth=-partial_z v_k.
则
-∫dot U_birth H_k r²dA=-⟨v_k,G_k⟩_(r²)
=-∫[r²|grad v_k|²+v_k²/2]dA<=0. (154.7)
最后一式来自⟨v,A5 v⟩_(r²)的分部积分；对非零G_k严格负。H_k为实际F²的Lipschitz阈值截断，正规高阶/衰减下H_k、G_k适用Newton逆及加权积分（可用平滑截断极限，正阈值高区在固定正规区间空间有界；五维Newton尾足够），不要求阈值面经典光滑。此为冻结source/receiver的出生瞬时贡献，而不是实际d/dt的全部功，也没有给ell>k的交叉源证明同一符号。经典未截断H=F²已有NS-132/133及Shahmurov先例；此处为与§2能量精确匹配的H_k版本。

实际生成势 ψ=A5^-1 Omega_{>k}，ψ(a)=0，实际同b保留：
Omega_{>k,t}+b·grad Omega_{>k}+nu A5 Omega_{>k}=G_k.
令 B(v,w)=∫[r²grad v·grad w+vw/2]dA，K(v,w)=(1/2)∫r(w v_r-v w_r)dA，则⟨v,A5 w⟩_(r²)=B(v,w)+K(v,w)。于是mathcalW_(k→k)'=-⟨ψ,G_k⟩，真实完整历史的精确储能式
mathcalW_(k→k)'=-(1/2 B(ψ,ψ))'-K(ψ,ψ_t)-⟨ψ,b·grad Omega_{>k}⟩-nu⟨ψ,A5 Omega_{>k}⟩. (154.7R)
作用域及合法性同133（正规解标签由实际Leray/Hodge恢复，空间截断/光滑阈值逼近，固定正规时间内必要加权积分；若只保留弱时导数，按时间积分理解）。不将非自伴权下的最后一项错误地认作非负耗散；后面三项无已证统一符号。此式是133的阈值匹配版本，不把它当新的独立支付。即使154.7瞬时自源具有抑制性，仍与154.6的实际累计正功相容，必须保留历史及真实输运/扩散作用。

## 6. 定理154E：真正的短耗散年龄源可以吸收；长记忆必要

相比按任意物理时间窗口重切，更精确地在同一真实父解、固定a和k上以P_(k/2)(a,t)作累积耗散坐标。以下结果不依赖154.7R每个项的单独合法性/符号，只使用144的实际守恒传播及Hardy。
取固定ell>=k（可为k或2k等）。接收仍H_k，源H_ell。对x>ell>=k，有x<=2w_(k/2)，故实际截面源S_ell=r partial_z H_ell的variation满足
∫ |S_ell| dA <=4∫r w_(k/2)|(w_(k/2))_z|dA <=2sqrt(2) D_(k/2).
接收权有更精确代数不等式
H_k<= (4/3) w_(k/2)²,
因为x>k时 (4/3)(x-k/2)²-(x²-k²)=(x-2k)²/3，低区H_k=0。
令η_(ell;[s,t])为同一实际b下只保留出生时刻在[s,t]的标签于终端t的响应（由146传播子Duhamel定义；在s零生，不删除实际旧流）。
||η_(ell;[s,t])(t)||_(L¹(dA)) <= (2sqrt(2)/nu)(P_(k/2)(a,t)-P_(k/2)(a,s)).
用144.4/5对Hodge恢复及g_(k/2)=sqrt(r)w_(k/2)，
∫ |U_(ell;[s,t])| H_k r²dA <= 8||η_(ell;[s,t])(t)||_(L¹(dA)) D_(k/2)(t).
给定临界耗散年龄δ>0（与P同量纲），对每个接收时刻t将实际出生历史[a,t]划为近期和旧龄：
recent={s∈[a,t]:P_(k/2)(a,t)-P_(k/2)(a,s)<=δ}；
memory={s∈[a,t]:P_(k/2)(a,t)-P_(k/2)(a,s)>δ}。
P非减连续，近期为末端区间[s_δ(t),t]，其P增量<=δ。可取单调广义逆作可测选择；平台上D_(k/2)=0且S_ell=0 a.e.，边界选择不影响响应。定义U_rec(t),U_mem(t)为真实出生源限制到各集合后，经同一完整实际b的Duhamel和Hodge所得分量。每个t有U_{>ell}(t)=U_rec(t)+U_mem(t)。这是按接收时间查询的出生标签划分，不声称两分量各自满足一个无额外移动切点项的独立演化PDE。
∫ |U_rec(t)| H_k r²dA <= (16sqrt(2)δ/nu) D_(k/2)(t).
所有前缀的近期累计绝对功
|mathcalW_rec(a,t)| <= ∫_a^t∫ |U_rec| H_k r²dA ds <= (16sqrt(2)δ/nu²) P_(k/2)(a,t). (154.8)
由154.4、154.5和精确加法，首次奇异假设下
liminf_{t↑T_*} mathcalW_mem(a,t)/P_c(a,t) >= 2/3 - 16sqrt(2)δ/nu². (154.9)
例如选δ=nu²/(96sqrt(2))，得到长记忆真实signed work相对P_c的liminf>=1/2。此处“年龄”是实际累计阈值耗散，不是固定正物理时间；不能从154.9推出某个统一正时间滞后或空间输运距离。与133/134的不同初值或指定源反例相比，这是同一假设奇异真实父解的累积正功必要性，且由真正超阈值源(ell>=2k亦可)供给。没有给长龄work独立统一上界。不能将各接收时刻反复查询同一出生源当作不交源预算；时间记忆重复本身正是此项保留的实际动力学。

## 7. 同父新阈值事件的强化及量词

假设首次奇异，递归选a_j>t_(j-1)、a_j↑T_*；给定任意m_j>=2、ε_j↓0，先读实际F(a_j)，选k_j>||F(a_j)||∞，再选ell_j>=m_j k_j（两者在各窗口固定；初始高源H_ell_j和匹配能量均为0）。可令k_j↑∞及sqrt(M/k_j)趋零。用§3/4/6的固定参数误差，取t充分晚使P_c(a_j,t)大于任意预设正数，确保其与O(1)相比足够大。可以令旧/低及接收差值绝对累计误差<=ε_j P_c，并使P_c-P_k<=ε_j P_c。取δ=nu²/(96sqrt2)，由于P_(k/2)<=P_c，得到mathcalW_mem,ell_j→k_j(a_j,t)>= (1/2-ε_j)P_c(a_j,t)（若用N差则将固定N(a_j)/3也计入ε_jP_c误差）。进一步可指定一个足够小接收半径R_j使152.3以低源阈值ell_j时上界<=nu/72，并由150.2取同一t_j在上述足够晚的范围内、真实轴心球B_Rj有全新生L¹>nu/12，于是152.7的实际高源到达>5nu/72（该标签正是ell_j以上源）。因此可取严格不交的同父新阈值事件，真正高于接收阈值任意倍数的源既有真实终端到达，且其跨耗散年龄的实际功承担正输入。不能要求所有高源出生/所有长龄功集中于接收球；到达与全局matched work仍为两个消费者，不能给AH同一source/first-hit绑定；正功阈值由足够晚的P_c增长保证，不是固定R的统一小物理成本。源标签在a_j时未生成，但原F、b及旧流不重置。各窗P_c虽有限但可以很大；不能同时宣称153的所有预设尺度自由度或152的先给R后选a。

## 8. 证据、文献与下一项

本轮实际外部定向检索得到 Shahmurov, Critical Compression in Axisymmetric Swirl, arXiv:2604.21213 (https://academ.us/article/2604.21213/)，摘要明确未截断F²的instantaneous Hodge response负符号；其 Axisymmetric Navier--Stokes with Swirl: Regularity and Blow-Up Constraints, arXiv:2610.24142 (https://arxiv.org/abs/2610.24142)，摘要明确quartic实际post-cut signed work与causal identities、positive newborn source production；及 Critical Structure of Axisymmetric Navier--Stokes with Swirl, arXiv:2606.07869v2（检索到2026-09-10修订的摘要，旧v1全局正则声称未采用）。沿用150既有Serrin判据。只核查检索摘要及原133的已记文献范围，未逐篇独立复核或穷尽匹配熵/capped dissipation/age-splitting先例，不宣布原创。以上推导未调用未经复核的全局正则主张。

实际BRK state/contract/frontier仍同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，五根未单独认证，consumers/payments/verified_results空。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale及budget mapping未建立；旧周期分支delta/stagnation仅启发。未提交Lean、未更改生产契约/消费者、未结清债务，完整成本未知。当前冻结域规范化周期瞬时场，不覆盖本稿。静态128/129仍开放。
并发主轨已升为Ξ v0.13（[NS151-AH95/96 demand comparison no-go](../cross-record-xi/ns151-ah95-96-demand-comparison-no-go-20261129.md)，blob 48313d8b52fc6ec2f9092799b0d6dd084c91b878）：中性same-family scale adapter已停止，若AH固定阈值窗不交或有限重叠，则reciprocal-Ξ可和、不能统一支配NS151的逐事件正需求。保留主桥XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、当前XI-FIRST-SINGULAR-DISJOINT-GROWTH-01及新真正PDE义务XI-SOURCE-ARRIVAL-TO-FIRST-HIT-COERCIVITY-01。本稿不是AH consumer，不能通过改称memory/first-hit完成绑定；154.9没有支付物理1/r尺度损失或证明AH的M_n,B_n,L_n、固定gap或统一Hall。

缩放：F,k,ell scale lambda²；临界N,P_k,P_c,mathcalE_k,mathcalW,δ和阈值常数nu²不变，Dphys,R等scale lambda^-1；154.3/4R量纲一致（k sqrt(E D T/nu) scale invariant）。所有余项仅固定a,k,ell；§7按选点后取阈值、再取足够晚终端控制，非uniform moving-cut upper bound。
五维：Object同一实际父漂移和振幅匹配的source/receiver；Recovery固定低振幅的真实耗散/工作独立上界，超阈值的actual signed work及年龄剔除；Budget低源物理支付不消耗待证P，短龄使用临界P而非物理耗散，长龄未付，不能把同一源跨时间贡献认成独立容量；History条件同父不交事件及每个窗口的完整保留出生历史，未展示奇异解或first-hit record；Uniformity常数尺度一致但固定阈值误差非无界阈值统一，长龄必须保留。未结清NS、Ξ、Gate P或BRK。

NS-155建议：集中攻击154.9实际长耗散年龄源的signed反馈。先检查是否能以真实源标签的粘性衰减+源区环量/高阈值的自身耗散动态，给长年龄响应的独立遗忘预算（区分物理时间与P年龄，不能由Nash物理时间平滑直接推出P年龄衰减）；或构造严格真实有限NS的长龄正功障碍。只有能证明高阈值动力学真实coercivity、或actual first-hit绑定，才可继续跨AH主桥；不重新提高辅助占据指数或做中性尺度重命名。优先独立复核150/152/153/154的承重链。