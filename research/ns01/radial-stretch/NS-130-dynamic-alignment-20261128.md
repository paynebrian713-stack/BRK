# NS-130：伸展对齐的真实径向动力学与低耗散持续性障碍

2026-11-28（Asia/Shanghai）。本轮用户选择径向动力学，不继续扩大静态形式化。NS-130 为本轨研究步号，非 BRK 核心债务。NS-128—129 仍开放。基准 Git commit 2c5f5f47763b8a8a0e99689cb7211100dd5b4c3b。直接输入 [Freeze 1.0](FREEZE.md) §§1,2(R1,R6—R8),4.1—4.5,7 及 [R6 原件](historical_sources/extracted/source/NS_OVERLAP_EVOLUTION.md)。本轮目标：推导实际光滑轴对称 NS 解的归一化径向伸展对齐动力学，并检查仅以对齐持续性推出独立耗散支付的可能性。证据为自然语言解析证明、标准 Sobolev 局部适定性；无新 Lean 执行、数值轨道、独立同行验收或新颖性认证。

## 1. BRK 当前证据

research_id NS_INTERACTION_DEV_V01，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。周期瞬时场生产契约不等于本稿真实全空间轴对称解。五项根债务开放；budget mapping、real dynamics、consumer binding 未建立。无核心账本写入。

NS-127 实际回读 verified-lemma/current=true，原 task lean_be87643e2483405aa942262b831b4add，新 attempt attempt_c599bf20e31548b0ab3267f7aa787ca1；8阶段通过、11声明实际公理 Classical.choice, Quot.sound, propext。验收身份 df181d8b65724ec98dbf383aeb4f3e92657fc848874418c820fa541dbb49c929，源码 SHA-256 4c0acdca9bbb23a3f142b25f850fda0b698cf6df7a3d9ac1d25056c84745c6b2，当前指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b。成功验证墙钟161.219 s，用户CPU124.609375 s，计费墙钟161.375 s；原失败计费墙钟111.406 s，CPU95.765625 s，保留。详见[修复及回执](../../brk/ns127-frozen-references-20261128/README.md)。仅五项实际径向 L2 因子预算及辅助声明，不认证动力学、高斯组合、完整 P04-b 或 NS。旧政策独立回执不自动升级。

## 2. 130.1 真实因子演化（修订版）

无外力、轴对称、充分光滑且轴上正则的三维全空间 NS，nu>0。dmu=r dr dz，抑制共同角向因子2pi；全部二维范数/内积使用 dmu。D=partial_t+u^r partial_r+u^z partial_z，L5=partial_rr+3/r partial_r+partial_zz。f=u^theta，F=f/r，U=u^r/r，V=U_z，J=-F_z，K=2F+rF_r=omega^z，j=J_r，h=fV。原消费者 T=∫ f(J_z U_r-J_r V)dmu，径向项 T_z=-<j,h>。

D F=nu L5 F-2UF；D U=nu L5U-U²+F²-p_r/r；div=0 给出 u^z_z=-2U-rU_r。保留输运交换子得
D J=nu L5 J+rU_r J+KV；
D V=nu L5 V+Pcal，Pcal=partial_z(F²)-p_rz/r。
径向求导：
D j=nu L j-Uj+S_j，L=L5-3/r²，
S_j=(U_r+rU_rr)J-u^z_rJ_z+K_rV+KV_r。
另 D(FV)=nu L5(FV)-2nu grad F·grad V-2UFV+F Pcal，
L(rFV)=rL5(FV)+2partial_r(FV)，D r=rU，因此
D h=nu L h-Uh+S_h，
S_h=-2nu partial_r(FV)-2nu r grad F·grad V+f Pcal。
勘误：对话初写 (130.3) 少了 -2nu F V_r；此处 (130.3R) 为唯一采用版本。无压力、旋流源或交换子被删减或标成已支付。

## 3. 130.2 归一化对齐缺陷

在 a=||j||>0,b=||h||>0 且内积符号固定的时间区间，取固定 s∈{±1}，x=j/a，y=s h/b，c=<x,y>≥0，d=1-c=||x-y||²/2。充分空间衰减、时间可微和各积分合法；j,h=O(r) 于轴。全径向半轴，无外边界余项；有限 R 必须另外保留通量。
B_t(v,w)=nu<grad v,grad w>+3nu<v/r,w/r>+<Uv,w>；
P=S_j/a，Q=s S_h/b（不是旧 Q_R）。
输运对称内积由 div=0 消去；2/r partial_r 的对称部分是 ∫partial_r(vw)dr dz，边界为零。因此
<v,(nu L-U)w>+<w,(nu L-U)v>=-2B_t(v,w)。
a'/a=-B_t(x,x)+<x,P>，b'/b=-B_t(y,y)+<y,Q>。
c'=-2B_t(x,y)+c(B_t(x,x)+B_t(y,y))+<y-cx,P>+<x-cy,Q>，
即
d'=-B_t(x-y,x-y)+d[B_t(x,x)+B_t(y,y)]-<y-cx,P>-<x-cy,Q>. (130.4)
共同黏性在缺陷能量中非正；归一化反馈、U项及源项符号不定，不能推出共同平滑必然破坏危险对齐，也不能推出对齐单调加强。源项可由 sqrt(1-c²)(||P||+||Q||) 上界，非正支付下界。

## 4. 130.3 完全对齐点二阶恒等式

若某时 t0 有 x=y，且 H=L²(dmu) 中时间 C²，则 d(t0)=d'(t0)=0；共同算子、输运与势相消，(x-y)'(t0)=Pi_{x^perp}(P-Q)(t0)，Pi_{x^perp}v=v-<x,v>x。
故 d''(t0)=||Pi_{x^perp}(P-Q)(t0)||²。C¹ 也足以给出二阶展开 d(t0+t)=t²||Pi(P-Q)||²/2+o(t²)。未证明非平凡真实 NS 完全对齐点存在，不将其升级为近饱和场统一破裂率。横向源失配是诊断量，不更换研究消费者。

## 5. 130.4 固定能量、低耗散的真实局部解对齐持续性

定理：给定非零光滑轴对称无散度 Schwartz 初值 u_*，j_*,h_* 均非零。对任意 E,T,eta>0，有固定初始动能 E 的真实光滑无外力 NS 解族 u_L（L充分大），定义于[0,T]，使
inf_{0≤t≤T} a_align(u_L(t))≥a_align(u_*)-eta，且 ∫_0^T nu||grad u_L||²dt→0，
其中 a_align=|<j,h>|/(||j||||h||)。非零内积初值的符号亦可保持。动能统一 dmu 归一化（真实三维范数差固定2pi）。

证明：正幅度归一化 u_* 至 ||u_*||²/2=E，归一化内积不变。w_L(0)=u_*，满足
partial_tau w_L+L^{-1/2}(w_L·grad)w_L=-grad pi_L+nu Delta w_L，div w_L=0。
L≥1 时系数≤1，标准 H^7 局部适定性与能量估计（Sobolev乘积/交换子、Leray投影；H^7平方范数导数≤C||w||_{H^7}³，黏性非正）给出统一时间 tau0>0、统一 H^7 界，方程给出 H^5 时间导数统一有界。因此 ||w_L(tau)-u_*||_{H^5}≤C tau。唯一性保持轴对称。取
u_L(t,X)=L^{-3/2}w_L(t/L²,X/L)，p_L=L^{-5/2}pi_L(t/L²,X/L)。
代入得到同一 nu、原系数1的 NS。L足够大使 T/L²≤tau0，不要求全局正则性。F,J,j 分别按 L^{-5/2},L^{-7/2},L^{-9/2} 缩放，h 按 L^{-5} 缩放；dmu 缩放 L³。归一化内积不变。

连续性：轴上 f(0,z)=u^r(0,z)=0，partial_r(f/r)=∫_0^1 theta f_rr(theta r,z)dtheta；Minkowski 和 L²(rdr) 伸缩因子 theta^{-1} 给出 ||J_r||≤||f_rrz||，由真实三阶笛卡尔方向导数控制。V=∫_0^1 (u^r)_{rz}(theta r,z)dtheta 由 H^5 嵌入连续入 L∞，f∈L²，故 h 对 H^5 连续入 L²。初始分母非零；统一邻域内对齐一致接近初值。能量初始固定，||grad u_L||²=L^{-2}||grad w_L||²，耗散≤C nu T/L²→0。

### 5.1 简化近饱和见证（不要求原论文径向分离）

取 psi=e^{-r²-z²}，u^r=-r psi_z，u^z=2psi+r psi_r，V=e^{-r²}H，H=(2-4z²)e^{-z²}，B=-2ze^{-z²}，B'=-H。|V-H|≤r²|H|，|V|≤|H|。固定偶 C∞ 截断 chi=1 于[0,1/4]、0 于[1/2,∞)，满足 NS-127 Hyp，C0,C1固定。0<delta≤1/4，f_delta=chi/(r²+delta²)，g_delta=-chi log(r²+delta²)/2，e_delta=g_delta'+r f_delta；A_ell(z)=e^{-z²/ell²}，ell=delta^{-4}。取 u^theta=rF_delta，F_delta=f_delta A_ell+g_delta B。每固定 delta 是光滑轴正则无散度 Schwartz 场。

实际 j+h=-f_delta'A_ell'+e_delta H+r f_delta A_ell(V-H)+r f_delta(A_ell-1)H+r g_delta B V。
NS-127五项径向预算；||A_ell'||²=delta⁴||A'||²，|A_ell|≤1，|A_ell-1|≤z²delta^8；H,z²H,BH均L²。分离乘积积分和三角不等式得 ||j+h||≤C，C与delta无关。j=-f_delta'A_ell'+g_delta'H，奇偶正交，
||j||²≥||H||²∫_0^{1/4} r³/(r²+delta²)² dr→∞，
可直接在[delta,1/4] 以1/(4r)下界。||h||≥||j||-C>0，||j/||j||+h/||h||||≤2C/||j||→0。因此 -<j,h>/(||j||||h||)→1。
固定足够小 delta，再用5节正幅度归一化和大尺度扩张。任意 E,T>0、eta∈(0,1)，存在真实解族全程 -<j,h>/(||j||||h||)≥1-eta，且总耗散趋零。无须等待精确高斯矩或完整 P04-b。此见证不满足原论文子午涡量径向分离，不能替换原论文定理。新推导仍非 Lean 证书。

## 6. 适用边界与下一步

排除：不限制物理集中尺度和实际伸展强度时，仅固定动能、近饱和阈值及有限物理持续时间，不存在正统一总耗散下界；R1 亦给出 ∫ B_R dt→0（即使 R 随 L 选择）。每个成员是一条真实解，不是同一趋奇异父轨道上的无限记录。该族扩张而非集中，实际危险伸展趋零，未否定临界集中或尺度归一化时间内的正支付，也不是 Gate P/Ξ 或全 NS 反例。

D_J=||grad J||²+∫|J(0,z)|² dz（真实 J 耗散项）。T_z=-<j,h>。缩放给出 D_J(u_L)=L^{-6}D_J(w_L)，T_z(u_L)=L^{-13/2}T_z(w_L)，在初值 D_J>0 的邻域，(T_z)_+/(nu D_J)=O(L^{-1/2})→0。另定义候选诊断内在时钟 d tau_align=nu[(||grad j||²+3||j/r||²)/||j||²+(||grad h||²+3||h/r||²)/||h||²]dt；该族在有限物理时间的积分 O(L^{-2})。两个诊断不代替原消费者。

下一径向步 NS-131（候选编号）：在明确实际径向危险条件 (T_z)_+≥kappa nu D_J、近饱和及尺度归一化持续时间的真实解域内，研究横向源失配能否受独立预算控制或迫使对齐失效。必须保留压力、旋流源及交换子，有限R保留通量；禁止从角度本身推支付。停止判据：尺度一致估计或明确反例；若依赖未支付高阶范数则原样列出。这里只诊断径向子项；完整 T、Omega 联合消费者仍开放。NS-128—129 继续开放。

跨轨五维：Object=全空间轴对称真实解与 AH first-singular record 不同；Recovery=需从实际 pair-provenance 恢复 j,h、符号、分母与强度阈值；Budget=无新正支付，禁止重复耗散支出；History=无同一趋奇异父历史/source ownership/共同见证；Uniformity=仅排除无尺度或强度限制下界，不排除指定临界尺度。AH51—192 待另一主轨冻结；不结清 Gate P/SFKE/LIFE-1/Xi 或 Clay landing。用户本轮径向有界推进完成；原 AH 前沿保留、不同时自动激活。STATUS 有并发 AH PR #11，暂不覆盖其状态行，以该 PR 协调引用。

参考（标准方程与背景，非新颖性审查）：https://users.cms.caltech.edu/~hou/papers/NSEaxis_sym_model_final.pdf ，https://arxiv.org/abs/2610.29012 。未降低5/4判据指数。完整模型/人工成本未知。
