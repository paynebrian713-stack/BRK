# NS-134：真实纯旋流初值的累计临界压缩符号反转

日期：2026-11-28（沿用研究日期）。基准 main acbc7ce47a4dd3316bbc9044c31ec4fe400de9d0。接续 [NS-133](NS-133-source-memory-skew-20261128.md)、[NS-132 复盘](NS-132-route-audit-20261128.md)。用户本轮选择径向动力学有界推进；不另行激活全局主任务。证据：本轮自给解析证明，使用标准热半群、Hardy 和强解局部理论；无新 Lean 执行、数值轨道或独立同行审查，未认证文献新颖性。

## 1. 目标与裁定

给定任意 nu>0，存在光滑紧支撑的三维轴对称纯旋流初值、一个有限 T>0 以及对应真实无外力 NS 强解，使 U(0)=Omega(0)=0，但临界二次归一化带符号压缩 S(T)>0；且 S(0)=S'(0)=0、S''(0)<0。初始速度可取任意小 H^m (固定整数 m≥5) 范数。本构造允许旋流变号。每个见证是一条真实局部解，不是首奇异同父历史或净能量增长反例。

记 f=u^theta，F=f/r，U=u^r/r，Omega=omega^theta/r，dmu=r dr dz，抑制角向常数；N(t)=∫F²r²drdz，P(t)=-∫UF²r²drdz，S(T)=∫_0^T P/N dt。以下 lifted 空间 R^5=(y,z), y∈R^4, r=|y|，A=-Delta_5，H_t=exp(-nu t A)，K=-partial_zz A^-1。对径向 y 对称函数使用 r³drdz 表示自然五维测度，临界接收者仍为 r²drdz；勿混淆。

实际文献查询：Shahmurov arXiv:2604.21213v3, https://arxiv.org/html/2604.21213v3 , Thm.6.1, (6.1)—(6.5) 证明冻结 F² 的瞬时源响应符号；arXiv:2610.24142v1, https://arxiv.org/html/2610.24142v1 , Prop.3.3, Appendix A.1 讨论四次旋流接收者的正 newborn slope。后者与本文二次临界接收者及从负到正的累计符号不同，不自动迁移。只做定向邻近文献核查，未完成穷尽检索或全稿证明核验。

实时 BRK 读取：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、五根义务开放、零 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add current=true，verifier 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；仅实际径向 L² 预算，不覆盖本稿。相关债务检索无匹配，不证明无关；旧 periodic-probe 软停滞信号不裁定本轨，history/budget mapping 未建立、consumer binding 未建立。无生产账本写入。

## 2. 热演化约束下的高低频分离

取非零实非负 a,b∈C_c^∞(R^5)，四维 y 旋转不变；可选共同径向支撑 1<r<2，轴向支撑彼此分离，充分远使对 X∈supp b,Y∈supp a 有 |y-y'|²<4(z-z')²。Newton 势核 c5|X-Y|^-3 (c5>0)，故离源支撑的 K 核为
3c5 (|y-y'|²-4(z-z')²)/|X-Y|^7。
因此 Ka² 严格负于 supp b。令 b_t=H_t b，
L(t)=∫(H_t Ka²)b_t² r² drdz / ∫b_t² r²drdz。
L(0)<0，且连续；H_t Ka² 在 L∞ 中连续（Fourier L¹，见下文），b_t 在 H¹ 中连续，r² 加权由 Hardy 保证。取固定 T>0 使 L(t)<0 于[0,T]。

对正整数 n，F0,n=a cos(nz)+n^-2 b，p_n(t)=H_t(a cos nz)，F1,n=p_n+n^-2 b_t。定义 Omega2,n(t)=∫_0^t H_(t-s)partial_z(F1,n(s)²)ds，U2,n=-partial_z A^-1 Omega2,n=∫_0^t H_(t-s)K(F1,n(s)²)ds。初值 Omega2,n=0。此处热旋流来自同一初值，不是任意指定时间源；仍不是完整 NS，实际恢复见§4。

Wiener 范数 ||v||W=(2π)^-5∫|hat v| (使用非单位化 Fourier 变换)，控制 L∞，乘积代数界；H_t,K 收缩（K 乘子 xi_z²/|xi|²，原点取0）。对任意 k>0，由 a 的 Schwartz Fourier 衰减、分别对±n移频后分割 |xi_z∓n|≤n/2 及其补集，
||p_n(s)||W ≤ C exp(-nu n²s/4)+C_k n^-k, s∈[0,T]。
于是 ∫||p_n||W ds=O(n^-2)，∫||p_n||W² ds=O(n^-2)，取 k 足够大。
n²∫ H K [2n^-2 p_n b_t+n^-4 b_t²] ds→0 于 W，且 sup_(t∈[0,T],n) n²||U2,n(t)||W<∞。

高频平方项令 s=tau/n²。固定 tau≥0，在移频 Fourier 积分中由支配收敛，
||p_n(tau/n²)-exp(-nu tau)a cos(nz)||W→0，
故平方的 W 差也趋0。固定 t>0 时，H_(t-tau/n²)K 对 a² 的 2n 振荡项趋零于 W；非振荡包络由半群强连续性趋 H_t K a²。因此对固定 tau，积分核趋 (1/2)exp(-2nu tau)H_tKa²。尾部 tau≥R 到 n²t 由上面的 Wiener 估计控制：∫_R^(n²t)(C exp(-nu tau/4)+C_k n^-k)² d tau ≤ C' exp(-nu R/2)+O(n^(2-2k))，取 k>1。先固定 R 再令 R→∞，结合 Bochner/DCT，
n² U2,n(t)→ (1/(4nu)) H_t Ka² 于 W、故 L∞。(134.2)
且 n²||U2,n||∞ 在[0,T] 一致有界。(134.3)
非振荡 a² 是低频包络，不是要求 Fourier 支撑只在 xi_z=0。

## 3. 归一化热作用量严格为正

固定 t>0，热乘子和 a 的 Schwartz Fourier 尾给 n² p_n(t)→0 于 H¹(R^5)：近移频部分指数衰减，补集用任意多项式阶尾界（含 H¹ 权重）。所以 n²F1,n→b_t 于 H¹。四维 Hardy (对 y) ∫|v|²/r² dX≤∫|grad_y v|²dX，加权 Cauchy 给 ∫|v|²/r dX≤||v||_2||grad_y v||_2。因 r²drdz 与 r^-1 dX 只差四维球面积，得临界接收者 L²(r²drdz) 收敛。热半群注入性保证每个非零初值在每时刻 N1,n>0。

S_n^heat(T)=-∫_0^T[∫ U2,n F1,n² r²/∫F1,n²r²]dt。
固定 t>0 由响应 L∞ 和接收者归一化加权 L¹ 收敛，n²P/N→-L(t)/(4nu)。整区间以 n²||U2,n||∞ 一致支配，不需统一分母正下界（每个 n 的分母正）。于是
n² S_n^heat(T)→ -(1/(4nu))∫_0^T L(t)dt>0。(134.4)
固定足够大有限 n 获得严格正例。早期负源响应没有被删掉；全时间区间已参与积分。

## 4. 从热约束恢复同一真实纯旋流 NS 解

固定上述 n，v0=r F0,n e_theta∈C_c^∞(R³)，轴正则、散度零，u^rho(0)=rho v0。任意给定 m≥5，固定 T，小 rho 下标准 Sobolev mild contraction：B(u,v)=-∫exp(nu(t-s)Delta_3) P_Leray div(u⊗v)ds；C_t H^m 上 ||B(u,v)||≤C_(m,nu,T)||u||||v||，来自 H^m 乘积与 (t-s)^-1/2 热梯度界。由 u^rho=rho exp(nu tDelta_3)v0+B(u^rho,u^rho) 得 ||u^rho||=O(rho)，u^rho=rho u1+rho²u2+O(rho³) 于 C_t H^m，u1=exp(nu tDelta_3)v0,u2=B(u1,u1)。该区间真实强解，轴对称由唯一性保持；光滑初值与高阶正规性。无需全局正则性。

u1 为纯旋流，f1=r F1,n，正则提升使 F1,n 由五维热方程给出。u1 的非线性对流只有 -f1²/r e_r，Leray 投影与热保持子午类型，故 u2 为子午场。curl 作用在二阶强迫 f1²/r e_r，theta 分量为 partial_z(f1²/r)，除 r 得 lifted Omega2,n,t+nu A Omega2,n=partial_z(F1,n²)，零初值。Hodge 恢复 L5 U2=partial_z Omega2,n，故 U2=u2^r/r=-partial_z A^-1 Omega2,n=U2,n。这里 U2 和 Omega2 在自然 lifted L² 中分别对应三维 u2^r 和 omega2^theta 的物理 L²；轴上光滑偶延拓；差的调和 L² 解为零，固定衰减分支。压力已由 Leray/Hodge 计入，不另指定。

在轴对称向量场的 H^m 中，u↦u^r/r 由轴上积分公式 ∫_0^1(partial_r u^r)(sr,z)ds 和 Sobolev 嵌入连续入 L∞；u↦f=u^theta 连续入 L²(dr dz)：∫f² drdz≤(∫f² r drdz)^(1/2)(∫f²/r drdz)^(1/2)，第二项由三维梯度的角向几何导数控制。故 U^rho=rho² U2,n+O(rho³) 一致于 L∞，f^rho=rho f1+O(rho²) 一致于 L²(dr dz)。固定 n 时 N1,n(t)=∫ f1² drdz 的紧时间最小值正；因此真实分母 N^rho/rho² 亦有正下界。展开真实归一化积分，
S^rho(T)=rho² S_n^heat(T)+O(rho³)>0。(134.6)
所有误差常数可依赖 n,a,b,T,nu,m；不声称 n→∞ 同时固定 rho 或一致高频扰动。先选 a,b,T，再固定有限 n，最后令 rho 足够小。初始 H^m 可任意小。

初始 U=Omega=0。实际 Omega_t(0)=partial_z(F(0)²)，Hodge U_t(0)=-partial_z phi0，phi0=A^-1 partial_z F(0)²。轴正则/衰减合法，积分分部：
∫ U_t(0)F(0)² r²drdz=∫(r²|grad phi0|²+phi0²/2)drdz>0（非零紧支撑 F 的 F² 不可能独立于 z）。故 S(0)=S'(0)=0,S''(0)<0。与 S(T)>0 在同一真实轨道上成立。无任意指定源、外力或非零初始子午涡量。本稿证明的是 normalized cumulative q=2 符号反转，不是未归一化累计功的反例或临界能量增长定理。

## 5. 真正余下的债务：净生产，而非正压缩的存在性

精确真实临界旋流余额 N'+2nu D_c=3P，D_c=∫(|grad f|²+f²/(2r²))drdz。故
log(N(T)/N(0)) = 3 S(T)-2nu∫_0^T D_c/N dt。
本见证有强烈的质量损失：热模型固定 T>0 时 n^4 N1,n(T)→∫b_T²r²，初始 N1,n(0)→(1/2)∫a²r²（振荡平均）。所以 log(N1,n(T)/N1,n(0))=-4log n+O(1)，而 S_n^heat(T)=O(n^-2)。对选定 n 令 rho→0，真实质量比趋热质量比，S^rho=O(rho²)。因此本文不显示净增长，甚至选 n 充分大、rho 充分小可保证 N(T)<N(0)。正归一化压缩是有限、可很小的。未证明任意大累计作用量、同号旋流、反复临界事件、无界净生产，亦不否定基于真实历史的其他有限上界。

NS-135 候选下一步：停止扩大正符号见证。针对同一真实解的 post-cut 源记忆，研究正累计归一化压缩是否存在不依赖待证 N 上界的净收益限制；明确与 D_c/N 的实际 debit 比较。先检验生成者与接收者质量失配造成的增益，能否获得随频率和接收者质量一致的支付/反例；区分 S>0、3S-2nu∫D_c/N>0、以及 sup S=∞。优先证明尺度一致、有明确受控前件的估计，或精确否定候选；不能把对小数据有效的 O(rho²) 当成大数据预算。此前 NS-128—129 仍开放。

跨轨五维：Object=真实全空间轴对称纯旋流局部解，非一般 first-singular；Recovery=跨时段生成/接收者关系实际存在，但尚无 AH canonical source atom/record 绑定；Budget=没有独立临界预算，不重复支付 D_c 或基本耗散；History=每个固定 n,rho 是同一真实轨道的有限区间，族之间不同初值，无同父趋奇异重复；Uniformity=固定 T,n 的小幅度恢复与 n→∞ 的热极限须按顺序，非无限时/尺度一致真 NS。不能结清 NS、Gate P、Xi 或 Hall margin。模型和人工成本未知。
