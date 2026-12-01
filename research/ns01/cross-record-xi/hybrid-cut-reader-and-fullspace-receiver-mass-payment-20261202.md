# 截点读数的自由末段接口与全空间接收物理支付

2026-12-02（Asia/Shanghai），NS-01。解析基准：f981527eb82c10d4a50512765b5d62e172b32c83；整合基准：281bbc0fe4fc6f1c633842668a2f8118638793c9。

本稿承接[截断时刻的联合读数](cut-time-reader-and-generated-label-energy-audit-20261202.md)，直接检验其尚欠的 \(\mathcal C_\tau\le P_c/96+C\)。本轮证明一类实际全空间时间对的截点读数可付到 \(P_c/192\)：条件由同一父解的接收档物理质量和真实出生滞后计算，不假定速度标签能量单调。补集的有符号读数仍待证明。整合前回读并保留并发 [Ξ v0.61](xi-v061-ultralong-actual-arrival-and-axial-slabs-20261202.md) 及其 v0.60 输入。

## 1. 原消费者和本轮验收对象

沿用前稿三维全空间、黏性一、无外力、有限能量、环量有界、严格轴对称强父解及每个正规前缀 \(0<a\le T<T_*<\infty\)。实际子午速度仍为 \(b\)，\(F=u^\theta/r\)，\(G_0=\partial_zF^2\)，物理测度为 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)。完整临界预算保持
\[
 D_c(s)=\int\bigl(r^2|\nabla F(s)|^2+F(s)^2/2\bigr)\,dr\,dz,
 \qquad P_c(a,T)=\int_a^TD_c(s)\,ds.
\tag{R.1}
\]
固定原 \(\ell\ge k>0\)、\(J\ge1\)，峰值保持 \(m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\}\)，\(M_j=2^jm(a)\)、\(\mathcal I_j=[t_j,t_{j+1})\cap[a,T_*)\)。未达到的端点按原约定取 \(T_*\)。终端 \(\phi_t=wH_k(t)\)，\(H_k=(F^2-k^2)_+\)，\(0\le w\le1\)，包括原全空间 \(w=1\)。定义 \(N(t)=\int r\phi_t\,d\bar x\)。

固定此前的 \(\sigma<T_*\)、\(\rho>0\) 和终点层参数 \(\varepsilon\)。\(\lambda_t(s)=\chi_t(s)\mathbf1_{s>\sigma}\) 保留原长滞后、幅值差、耗散龄和滚动峰值时间条件。前稿 (C.9) 的 \(\tau(t)=\max\{a,t-\bar\delta(t)\}\) 不变。原出生间隙保证每个所选 \(s\) 都早于 \(\tau(t)\)，且 \(t-\tau(t)\le(t-s)/2\)。

记 \(B_{\lambda,t}\) 为从 \(a\) 零初始、由实际平方力 \(\lambda_t(v)\mathbb P(rF(v)^2e_r)\) 生成、在全段实际 \(b\) 下传播的无散子午速度标签。前稿证明
\[
 \mathcal C_\tau(a,T)=-\int_a^T
       \langle e^{(t-\tau(t))\Delta_3}B_{\lambda,t}(\tau(t)),\phi_te_r\rangle_3\,dt,
 \qquad
 W_{\rm long}^{\ell,w}=\mathcal C_\tau+\mathcal R_{\rm end}+O_\sigma(1).
\tag{R.2}
\]
已有 \(|\mathcal R_{\rm end}|\le P_c/96\) 的固定参数选择保持。低源修正仍只支付原完整查询一次；本稿只在线性全平方源形式上拆分 \(\mathcal C_\tau\)。本轮不另对各拆分分量领取终点层费用。

## 2. 把自由末段并入同一个标量读取核

沿用 [v0.49](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md) 和 [v0.51](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 的终端势
\[
 q[\phi](x)=r\bigl[-\partial_z(-\Delta_3)^{-1}(\phi e_\theta)\bigr]^\theta(x),
 \qquad L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}.
\tag{R.3}
\]
对有限能量无散子午速度 \(B\)，写 \(\Omega_B=(\operatorname{curl}B)^\theta/r\)。同一个三维 curl 配对和轴端零迹给
\[
 -\langle B,\phi e_r\rangle_3=\langle\Omega_B,q[\phi]\rangle_3,
 \quad
 -\langle e^{h\Delta_3}B,\phi e_r\rangle_3
 =\langle\Omega_B,e^{hL_{-1}}q[\phi]\rangle_3.
\tag{R.4}
\]
第二式由 \((\operatorname{curl}e^{h\Delta_3}B)^\theta/r=e^{hL_5}\Omega_B\) 及物理测度下的对偶 \(L_5^*=L_{-1}\) 得到。这里没有把 \(q\) 换成一个新阈值终端，也未声明标签有独立 NS 能量。光滑离轴截断先证明，之后按 v0.49–0.51 的势范数与物理能量近似传到原 \(0\le\phi_t\le H_k\)。

固定接收时刻 \(t\)，定义仅用于该查询的系数
\[
 \widetilde b_t(v,x)=\mathbf1_{v<\tau(t)}b(v,x).
\tag{R.5}
\]
它不是新 NS 父解；它准确表示“实际生成到截点，再作自由热读取”。对每个固定 \(t\)，空间无散度、轴正则和物理能量上界仍由原父场给出。令 \(\widetilde T^t_{s,t}\) 为生成元 \(L_{-1}+\widetilde b_t(v)\cdot\nabla\) 对应的截轴杀死转移极限，置
\[
 p_t^{\rm cut}(s)=\widetilde T^t_{s,t}q[\phi_t]
       =S_b(\tau(t),s)^*e^{(t-\tau(t))L_{-1}}q[\phi_t],\qquad s<\tau(t).
\tag{R.6}
\]
这里 \(S_b\) 仍是原 \(\Omega\) 齐次传播，星号指物理测度对偶。由 (R.4) 和真实源生成式，
\[
 \boxed{\mathcal C_\tau(a,T)=\int_a^T\int_a^t
      \lambda_t(s)\langle G_0(s),p_t^{\rm cut}(s)\rangle_3\,ds\,dt.}
\tag{R.7}
\]
符号是正源导数配对，因为 \(-\int F^2\partial_zp\,d\bar x=\int G_0p\,d\bar x\)。固定 \(t\) 后 \(\tau(t)\) 是常数；时间拼接不产生 \(\tau'\)，空间微分也不作用于它。\(s\ge\tau(t)\) 时原 \(\lambda_t(s)=0\)。各正规前缀的势配对可积，先在这些前缀上作 Fubini，再讨论统一上界。

这给本支一个可合法拆分时间对的共同查询核。原实际伴随路径在 \(\tau(t)\) 后通常与此核不同，因此不能把 v0.60 的路径事件读数直接称为 (R.7) 的相同分量。

## 3. 自由末段接口仍保留统一 Nash 读数

对固定截轴 \(r>\eta>0\)，令转移及其物理对偶取 Dirichlet 零迹。两侧生成元分别为 \(L_{-1}+\widetilde b_t\cdot\nabla\)、\(L_5-\widetilde b_t\cdot\nabla\)。\(L^2_3\) 能量测试给 \(-\|\nabla h\|_2^2\)；径向额外积分在零迹处消失。最大值原理及对偶给两侧 \(L^1,L^\infty\) 收缩。对三维轴对称零延拓使用 Nash 不等式并在中点对偶，可得
\[
 \|\widetilde T^{t,\eta}_{s,v}\|_{1\to\infty}\le C(v-s)^{-3/2}.
\tag{R.8}
\]
常数独立于 \(b,\eta,t,\tau(t)\)。在 \(\tau(t)\) 的系数跳跃两侧分别作同一能量测试并以共同时间迹拼接；无需对跳跃系数求导。这是 v0.51 §2 的证明在 (R.5) 上的直接复算，不要求 (R.5) 满足 NS。

原角核给 \(q\) 的弱 \(L^{3/2}_3\) 分布界
\[
 |\{|q[\phi_t]|>\alpha\}|_3\le C(N(t)/\alpha)^{3/2}.
\tag{R.9}
\]
转移次概率质量至多一，结合 (R.8)，每个离轴起点满足
\[
 \mathbb P\{|q[\phi_t](X_t)|>\alpha,\ \kappa_\eta>t\}
 \le\min\{1,C(t-s)^{-3/2}(N(t)/\alpha)^{3/2}\}.
\]
对 \(\alpha\) 分层积分，在 \(\alpha\asymp N(t)/(t-s)\) 分开两段，得到
\[
 \boxed{|p_t^{\rm cut}(s,x)|\le C_N\frac{N(t)}{t-s}.}
\tag{R.10}
\]
截轴极限、原终端近似按 v0.51 的共同路径与势范数处理；同一个界也控制期望内绝对值。\(N(t)=0\) 时终端和读数为零。没有使用失败的加权热速度强 \(L^1\) 端点，此处是标量势的弱 \(L^{3/2}\) 与次概率核。

另一方面，直接以 \(dr\,dz\) 作 Cauchy–Schwarz 和 Young，
\[
 \|G_0(s)\|_{L^1_3}=2\int r|F\partial_zF|\,dr\,dz
 \le2\sqrt{2AB}\le\sqrt2(A+B)=\sqrt2D_c(s),
\quad A=\int r^2|\nabla F|^2,\ B=\tfrac12\int F^2.
\tag{R.11}
\]
第一步若含径向梯度，是不等式而非等号。取某个通用 \(C_*\) 吸收 (R.10)–(R.11)，得到全空间实际时间对界
\[
 \int |G_0(s,x)|\,|p_t^{\rm cut}(s,x)|\,d\bar x
 \le C_*\frac{D_c(s)N(t)}{t-s}.
\tag{R.12}
\]
这里既未裁剪接收半径，也未删掉源的真实轴向导数身份。

## 4. 用实际接收档质量支付一类全空间时间对

定义每个原接收档的实际物理质量和前缀
\[
 B_n=\int_{\mathcal I_n}N(t)\,dt,\qquad
 Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)\,dv,\qquad
 V_n(t)=\sqrt{B_nQ_n(t)}.
\tag{R.13}
\]
由原物理能量及旋流角向耗散，
\[
 \sum_nB_n=\int_a^{T_*}N(t)dt
 \le\sqrt{2E_0(T_*-a)D(a,T_*)}<\infty,
 \qquad E_0=\|u_0\|_2^2/2.
\tag{R.14}
\]
例如逐时刻用 \(N(t)\le\|u^\theta(t)\|_2\|F(t)\|_2\)，再用 \(\int\|F\|_2^2\le D\)。\(B_n\) 沿同一父历史固定到 \(T_*\)，不随当前验收前缀 \(T\) 改变；它可使用接收档未来数据，不是因果交接证书。

若 \(B_n>0\)，绝对连续性及平方根换元给任意 \(T<T_*\)
\[
 \int_{\mathcal I_n\cap[a,T],\ Q_n>0}\frac{N(t)}{V_n(t)}dt
 =2\sqrt{\frac{Q_n(T)}{B_n}}\le2.
\tag{R.15}
\]
零平台的 \(N(t)dt\) 质量为零。若 \(B_n=0\)，该接收档读数几乎处处为零。这里用的是 \(\sqrt{B_nQ_n}\)，不能无费用改成 \(Q_n\)：后者在质量起点有对数发散。

取在终端极限以前固定的新无量纲分割参数 \(A_{\rm rec}>0\)。对原所选时间对 \(s\in\mathcal I_j,t\in\mathcal I_n,g=n-j\ge J\)，定义
\[
 \mathcal E_{\rm paid}=\{t-s\ge A_{\rm rec}2^gV_n(t)\},\qquad
 \mathcal E_{\rm rem}=\{t-s<A_{\rm rec}2^gV_n(t)\}.
\tag{R.16}
\]
在零质量处按零读数处理。这只切分 (R.7) 的原查询；未将 (R.16) 新增为原定理的准入假设。源档、接收档和 \(g\) 都是同一父解的原峰值档。

**支付定理。** 对所有原正规前缀，\(\mathcal E_{\rm paid}\) 上的双重绝对读数满足
\[
 \boxed{
 \int_a^T\!\int_a^t\lambda_t(s)\mathbf1_{\mathcal E_{\rm paid}}
       \int |G_0(s,x)|\,|p_t^{\rm cut}(s,x)|\,d\bar x\,ds\,dt
 \le\frac{4C_*}{A_{\rm rec}}2^{-J}P_c(a,T).
 }
\tag{R.17}
\]
证明先固定实际 \(s\in\mathcal I_j\)。对每个未来接收档 \(n\ge j+J\)，由 (R.12)、(R.16)、\(0\le\lambda\le1\) 及 (R.15)，费用至多
\[
 \frac{C_*}{A_{\rm rec}}2^{-(n-j)}D_c(s)
       \int_{\mathcal I_n\cap[s,T]}\frac{N(t)}{V_n(t)}dt
 \le\frac{2C_*}{A_{\rm rec}}2^{-(n-j)}D_c(s).
\]
按接收档求几何和 \(\sum_{g\ge J}2^{-g}=2^{1-J}\)，再积实际 \(s\)，即 (R.17)。互斥出生档各只计一次；同一耗散元面对所有未来接收档的读取总权已包含在该几何和，未给每档独立复制 \(P_c\) 容量。非负积分用 Tonelli，故本证明不预先假定所求总量有限。

若删掉门中的 \(2^g\)，此逐源证明只给每个未来接收档一个常数，不能再求统一有限和。若以“\(B_n\to0\)”替代 (R.15)，也没有这条一次支付。这两个细节纳入程序负对照。

## 5. 剩余消费者与原预算的组合

用 (R.7)、(R.16) 定义两份有符号读数，精确有
\[
 \mathcal C_\tau=\mathcal C_{\rm paid}+\mathcal C_{\rm rem}.
\tag{R.18}
\]
取一次固定
\(A_{\rm rec}\ge\max\{4,768C_*2^{-J}\}\)，(R.17) 给 \(|\mathcal C_{\rm paid}|\le P_c/192\)。因此本支下一验收式为
\[
 \boxed{\mathcal C_{\rm rem}(a,T)\le P_c(a,T)/192+C,\qquad T<T_*.}
\tag{R.19}
\]
它是足以完成此前 \(P_c/96\) 剩余目标的条件，本稿未证明；也未声称它是原总目标的必要条件。保持原短出生滞后的 \(P_c/48\) 和已付终点层 \(P_c/96\)，预算关系为
\[
 \frac1{48}+\frac1{96}+\frac1{192}+\frac1{192}=\frac1{24}.
\tag{R.20}
\]
第三项本轮已支付，第四项仍欠。原低源与固定早期源仍只进一次 \(O_\sigma(1)\)。

原幅值间隙还给 \(t-s\ge c_bM_j^{-2}\)，其中 \(c_b=c_0/4>0\)，由原 \(m(s)<2M_j\) 得到。故每个非零剩余时间对必须满足
\[
 \frac{c_b4^g}{M_n^2}\le t-s
 <A_{\rm rec}2^gV_n(t)\le A_{\rm rec}2^gB_n,
 \qquad
 2^g<\frac{A_{\rm rec}}{c_b}M_n^2B_n.
\tag{R.21}
\]
特别地，若某实际接收档 \(M_n^2B_n\le(c_b/A_{\rm rec})2^J\)，它的全部原所选读数都在本轮支付范围。剩余只发生在峰值单位接收质量较大的实际档，并且对趋晚接收档有 \((t-s)/2^g\le A_{\rm rec}B_n\to0\)。不能据此在任意变化的 \(g\) 上声称 \(t-s\to0\) 或源档必然趋晚；这里严格保留 \(2^g\)。

## 6. 质量可和性不能直接清空补集

作为仅检验所列标量条件的算例，取 \(a=1/2,T_*=1\)、\(m(t)=(1-t)^{-1}\)、\(N(t)=1\)。此时 \(M_n=2^{n+1}\)、\(\mathcal I_n=[1-M_n^{-1},1-(2M_n)^{-1})\)，
\[
 B_n=(2M_n)^{-1},\qquad \sum_nB_n<\infty,\qquad M_n^2B_n=M_n/2\longrightarrow\infty.
\tag{R.22}
\]
对固定 \(g\ge J\)，取源和接收档的中点 \(s=1-3/(4M_j),t=1-3/(4M_n)\)，\(j=n-g\)。有
\[
 V_n(t)=\frac1{2\sqrt2M_n},\quad
 \frac{t-s}{2^gV_n(t)}=\frac{3\sqrt2}{2}(1-2^{-g})<4,
 \qquad m(s)/m(t)=2^{-g}.
\tag{R.23}
\]
因已取 \(A_{\rm rec}\ge4\)，这些对及其小邻域仍在补集；同时 \(M_j^2(t-s)\to\infty\)，所以对每个固定 \(g,K\) 最终超过所列固定长滞后门槛。此算例只检验有限接收质量、峰值比、出生间隙与长滞后的代数相容性；它没有构造空间场、耗散龄和滚动峰值门、真实 NS 生成或首次奇异历史。不能把它当作 (R.19) 的反例。它说明 (R.14) 单独不能证明 (R.21) 的剩余集合为空。

## 7. 严格自审与文献对照

- **查询身份。** (R.6) 从同一个原速度读数导出，实际生成在截点前不变，自由末段正是原截点读数已有的热传播。新核不叫新 NS 历史；只按接收终端固定系数，不能跨终端当作同一自治半群。
- **轴与末段接口。** 使用真实轴正则和物理测度对偶；系数只有时间跳跃，按共同时间迹拼接，无空间交换子或移动截点导数。能量测试只针对标量转移，未使用已被前稿否定的速度标签能量单调性。
- **符号与求和。** 原 \(G_0=\partial_zF^2\) 的正配对保留到 (R.7)；只对新已付分量作双重绝对估计，补集仍保留原符号。平方根前缀、零平台和跨档 \(2^{-g}\) 均在求和前核对。
- **尺度。** 原 NS 缩放使 \(N\) 不变、\(B_n,Q_n,V_n,t-s\) 同乘 \(\lambda^{-2}\)，\(M_n^2B_n\)、门 (R.16) 和支付系数不变。\(D_c\) 乘 \(\lambda^2\)，\(P_c\) 及 (R.17) 不变；\(w,k,\ell\) 按原规则运输。
- **原量词与费用。** \(J,\sigma,\rho,\varepsilon,A_{\rm rec}\) 都在终点极限前固定；\(B_n\) 使用同父完整档质量，明确属于离线解析。零档、空原门、截点落在 \(a\) 的平凡情形均给零读数。没有额外假设 \(M_n^2B_n\) 有界，(R.16) 是查询的精确拆分而非换掉原目标。
- **并发 v0.60–0.61。** 该轨在原同阶壳上对真实路径余项作双端物理支付，并在实际到达与共同轴向带中保留源加权到达比例。本稿处理原截点读数、保留全径向空间，并只用接收档 \(N\) 质量作一次支付。两者的读取核和已付集合不同；需新的共同查询相减恒等式后才可组合，不能直接叠加两个份额。

外部原始文献只核 [Carlen–Kusuoka–Stroock，Upper Bounds for symmetric Markov transition functions](https://www.numdam.org/item/AIHPB_1987__23_S2_245_0/) 的 Nash 核方法背景。该文标题中的对称情形不自动覆盖本稿时变漂移；(R.8) 由本稿两侧能量、收缩与对偶直接证明。角核与真实全空间势的具体输入回读仓库 v0.49、v0.51 和 [NS-152](../radial-stretch/NS-152-high-amplitude-source-20261129.md)，不把引用本身当成验收。

证据为内部解析、[精确代数与有限诊断](hybrid-reader-physical-mass-20261202/exact-hybrid-reader-mass-checks.json)，可由[程序](hybrid-reader-physical-mass-20261202/exact-hybrid-reader-mass-checks.py)复算。有限模型只检查混合传播、源配对拆分、质量换元和跨档总权，不认证真实 PDE 或原门的实现。来源与边界见[证据绑定](hybrid-reader-physical-mass-20261202/evidence-binding.json)和[复核说明](hybrid-reader-physical-mass-20261202/review-verification.json)。本轮未新增 Lean、独立同行评审或首创性确认。

## 8. 下一有限项

直接检验 (R.19)，保留 (R.21) 的实际质量与原出生门。在 (R.7) 的同一个核上保留 \(\partial_zF^2\) 的符号，核对同源档合并后轴向导数与真实应变的累计费用。若把源导数转到 \(p_t^{\rm cut}\)，必须保留由 \(\partial_zb\) 引起的传播交换项。不能仅用接收档质量趋零、关源后的自由热收缩或未绑定的正核代理宣称补集已付。

三类静态 minimax、全部原量词、非统一能量范围、NS-127 旧形式政策、Gaussian 失败及后续接受历史、并发 Ξ 与 BL/BRK 成果保持。NS_INTERACTION_DEV_V01 的 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9、契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5 仍限规范化周期光滑瞬时场，未导入本稿全空间历史。五根义务、首次奇异共同载体、完整全空间累计和生产消费者绑定仍开放。
