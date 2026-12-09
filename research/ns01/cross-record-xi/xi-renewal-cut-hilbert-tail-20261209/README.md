# 记录截点的 Hilbert 核与未付尾项

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 main d2431f89721c116f3923bbea39d0f7b72fbd6424。接 [#370 的实际记录分摊](../xi-peak-renewal-signed-allocation-20261209/README.md)、[#359 的完整核与真实传播](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md) 和 [#364 的负自能接口](../xi-source-defect-sign-audit-20261209/README.md)。本轮检验一个有限问题：原 \(1/N(s,t)\) 分摊能否仅凭跨档差给晚记录净作用一个趋小的统一系数？

**结果。** 在同一真实父解的固定记录截点，可以精确写出出生场与未来接收协向量的配对。\(1/N\) 对应 Hilbert 矩阵；其带原最小档差 \(J\) 的范数仍为 \(\pi\)。将辅助矩参数分成 \([0,c]\) 与 \((c,1)\)，前段有明确的 \(\pi c^J\) 范数上界，后段仍有完整的范数 \(\pi\)。所以，仅靠每对的 \(1/N\le1/J\) 小性，不能在这个只保留切片范数的放松中获得随 \(J\) 趋零的总算子系数。

这是一个有效上界方法的锐性审查，**不是原 NS 历史或原门的反例**。真正的三项联合源、原门约束和相位关系可能使实际尾项更小；本轮没有证明它们能支付尾项，也没有否定这种可能。经典 Hilbert 常数并非本项目的原创结论，文献对照见 §7。

## 1. 固定原消费者和一个真实记录截点

保留全空间、无外力、黏性一、有限能量、环量有界的严格轴对称光滑强父解，全部正规前缀 \(a\le T<T_*<\infty\)。记
\[
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 G_k=\partial_z(F^2-k^2)_+,\quad A=-\Delta_5,\quad
 d\mu=r\,dr\,dz,\quad dm_5=r^3dr\,dz.
\]
所有原固定参数 \(J\ge1,\ell\ge k>0\)、\(B,\eta_t(s),P_c,Q_n,B_n\) 保持原定义。特别不把下面的新切片范数重命名为原 \(B_n\) 或原预算。

沿用 #370 的
\[
 m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\},\quad
 M_j=2^jm(a),\quad
 \tau_\nu=\inf\{t\ge a:m(t)\ge M_\nu\},\quad
 n(t)=\lfloor\log_2(m(t)/m(a))\rfloor .
\]
固定一个已达到的晚记录 \(\tau=\tau_\nu>b_0\)。\(W_T=[b_0,T]\)，
\[
 w_t(s)=\mathbf1_B(t)\eta_t(s)\theta(s,t),\qquad0\le\theta\le1
\]
只选时间对。在原支撑上 \(m(s)\le2^{-J}m(t)\)，所以
\[
 N(s,t)=n(t)-n(s)\ge J .
\]
这一行的实际完整读数是
\[
 \mathcal V_\nu(W_T;\theta)
 =-\int_{\tau\le t\le T}\int_{b_0\le s<\tau}
 \frac{w_t(s)}{N(s,t)}
 \langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu\,ds\,dt,
 \quad \mathscr P h=r^2A^{-1}(h/r). \tag{1}
\]
原门外的零权对不作除法。时间端点遵守 \(s<\tau_\nu\le t\)；平台只在首次达到时生成记录。式 (1) 是 #370 的原 \(\mathcal V_\nu\)，没有先把每对取正部。

## 2. 实际截点上的两种测度与协向量

令
\[
 Z_s=S_b(\tau,s)G_0(s),\qquad
 h_t=A^{-1}(G_k(t)/r),\qquad
 Y_t=S_b(t,\tau)^{\dagger_5}h_t. \tag{2}
\]
\(\dagger_5\) 指 \(L^2(dm_5)\) 的真实 Hilbert 伴随。它不同于原物理测度下的 \(T=S_b^*\)。精确关系是
\[
 Y_t=r^{-2}T_{\tau,t}(r^2h_t)
     =r^{-2}T_{\tau,t}\mathscr P G_k(t). \tag{3}
\]
因此由实际传播的组合律，
\[
 \boxed{\langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu
       =\langle Z_s,Y_t\rangle_{5}.} \tag{4}
\]
这保留同一个父解、原核及完整的未来传播，不把截点后的动力学改为热流。

可以直接核对协向量的生成元。原 \(T\) 的反向生成元是
\(L_{-1}+b\cdot\nabla\)，其中 \(L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}\)。有
\[
 r^{-2}L_{-1}(r^2\phi)=\Delta_5\phi,\qquad
 r^{-2}b\cdot\nabla(r^2\phi)=b\cdot\nabla\phi+2U\phi,\quad U=b^r/r.
\]
故五维反向生成元为 \(\Delta_5+b\cdot\nabla+2U\)，与
\(\operatorname{div}_5b=2U\) 一致。漏掉 \(2U\)，或直接以普通转置替代两种测度的伴随，都会改变 (4)。

这些对象在每个固定正规前缀的 \(L^2(dm_5)\) 中有定义：#359 已核对
\(G_0,G_k,G_k/r\in L^1\cap L^2(dm_5)\)。五维 Fourier 低频
\(|\xi|^{-4}\) 可积、高频由 \(L^2\) 控制，故 \(h_t\in L^2(dm_5)\)。
输入 \(G_k/r\) 在轴处可以有 \(1/r\) 型行为，不能强加它轴上为零；其五维 \(L^2\) 体积仍可积。用相应范数的截断逼近解释等式，不要求这个输入逐点轴正则。

实际齐次传播满足
\[
 \tfrac12\partial_t\|Z\|_{2,5}^2
 =-\|\nabla Z\|_{2,5}^2+\int UZ^2dm_5,\qquad
 \|S_b(t,s)\|_{2,5\to2,5}
 \le\exp\!\left(\int_s^t\|U(v)\|_\infty dv\right). \tag{5}
\]
伴随有同一算子范数界。这里只保证每个正规前缀有限；**未取得统一于晚记录或首次奇异终点的界**，也没有把五维传播当成收缩。

## 3. 原接收依赖保留在精确矩表示中

记 \(\gamma(s,t)=\eta_t(s)\theta(s,t)\)。当 \(s<\tau_\nu\le t\) 时，
\[
 j=n(s)\le\nu-1,\qquad n=n(t)\ge\nu,\qquad
 i=\nu-1-j\ge0,\quad h=n-\nu\ge0,\quad N=i+h+1.
\]
于是
\[
 \frac1{N(s,t)}=\int_0^1x^{\nu-1-n(s)}x^{n(t)-\nu}\,dx. \tag{6}
\]
对固定接收 \(t\)，在实际截点定义
\[
 \mathcal Z_{\nu,t}(x)=
 \int_{b_0}^{\tau_\nu}
 x^{\nu-1-n(s)}\gamma(s,t)Z_s\,ds .
\]
由 (1)、(4)、(6)，得到原符号的精确表示
\[
 \boxed{\mathcal V_\nu=
 -\int_{\tau_\nu}^{T}\mathbf1_B(t)
       \int_0^1x^{n(t)-\nu}
       \langle\mathcal Z_{\nu,t}(x),Y_t\rangle_5\,dx\,dt.} \tag{7}
\]
在正规前缀上只有有限档，且 (5) 与原源／势范数保证绝对可积，故 Fubini 合法。之后才研究 \(T\) 的统一性。

这里 \(\mathcal Z_{\nu,t}\) 通常仍带 \(t\) 标签：原 \(\eta_t(s)\) 的出生区间依赖实际接收档和前缀质量，\(\theta\) 也可以依赖两端。不能把它未经证明换成一个固定 \(\mathcal Z_\nu(x)\)。若只因固定了截点便合并出一份终端无关标签，会丢掉原门。下述范数上界并不要求这种假分解。

## 4. 有效的截点范数上界及其损失

定义仅作估计的新量
\[
 X_{\nu,j}=\int_{\mathcal I_j\cap[b_0,\tau_\nu)}
                 \|S_b(\tau_\nu,s)G_0(s)\|_{2,5}\,ds,
\]
\[
 Y_{\nu,n}(T)=\int_{\mathcal I_n\cap[\tau_\nu,T]}
          \mathbf1_B(t)\|S_b(t,\tau_\nu)^{\dagger_5}
                                  A^{-1}(G_k(t)/r)\|_{2,5}\,dt,
\]
\[
 \mathcal N_\nu(T)=
 \left(\sum_{j<\nu}X_{\nu,j}^2\right)^{1/2}
 \left(\sum_{n\ge\nu}Y_{\nu,n}(T)^2\right)^{1/2}. \tag{8}
\]
这些量没有替换原预算。先用 (4) 的 Cauchy–Schwarz，再仅在**绝对上界**中用 \(0\le\gamma\le1\)，有
\[
 |\mathcal V_\nu|
 \le\sum_{\substack{j<\nu\le n\\n-j\ge J}}
               \frac{X_{\nu,j}Y_{\nu,n}(T)}{n-j}
 \le\pi\mathcal N_\nu(T). \tag{9}
\]
这一步丢弃了实际出生—接收相关与正负抵消，不能把 (9) 的放松极值当成 NS 可实现的极值。

式 (9) 的纯记录核是
\[
 H^J_{ih}=\frac{\mathbf1_{i+h+1\ge J}}{i+h+1},\qquad i,h\ge0. \tag{10}
\]
下面给自包含复核：
\[
 \boxed{\|H^J\|_{\ell^2\to\ell^2}=\pi\quad\text{对每个固定整数 }J\ge1.} \tag{11}
\]
所以 (9) 没有来自 \(J\) 的统一趋小系数。

**上界。** 对完整 Hilbert 矩阵 \(H=H^1\)，取 Schur 权
\(p_i=(i+1/2)^{-1/2}\)。固定 \(u=i+1/2>0\)，函数
\(f(y)=((u+y)\sqrt y)^{-1}\) 严格凸，因为
\[
 f''(y)=\frac{3u^2+10uy+15y^2}{4y^{5/2}(u+y)^3}>0.
\]
在每个单位区间用中点凸性，得到
\[
 \sum_{h\ge0}\frac{p_h}{i+h+1}
 \le\int_0^\infty\frac{dy}{(u+y)\sqrt y}
 =\pi p_i.
\]
Schur 检验给 \(\|H\|\le\pi\)。由于 \(H^J\) 的各项非负且逐项不超过 \(H\)，对任意实／复序列有
\(|H^Jv|\le H|v|\)，故也有上界 \(\pi\)。这不要求 \(H^J\) 半正定。

**下界与非紧性。** 对固定 \(L>0\)，在指标区间 \(R\le i<Re^L\) 上取
\(v_i=(i+1/2)^{-1/2}\)，其余为零，最后按 \(\ell^2\) 范数归一化。
先令整数 \(R\to\infty\)。此时整个块满足原 \(i+h+1\ge J\)，Riemann 和给 Rayleigh 商极限
\[
 Q_L=\frac1L\int_0^L\int_0^L
       \frac{du\,dv}{2\cosh((u-v)/2)}
 =\int_{-L}^{L}\left(1-\frac{|z|}{L}\right)
                 \frac{dz}{2\cosh(z/2)}.
\]
核在全直线的积分是 \(\pi\)，且
\[
 0\le\pi-Q_L\le\frac1L
       \int_{\mathbb R}\frac{|z|}{2\cosh(z/2)}dz
 \le\frac8L. \tag{12}
\]
再令 \(L\to\infty\)，得到 (11)。归一化向量的支撑可远离任意有限指标集，因而弱趋零；这也证明其本质范数为 \(\pi\)。

固定一个真实截点只有有限个出生档，不能在该单行中凭空加入无限旧档。(11) 描述的是所有晚截点与未来正规前缀的统一常数：若记录无穷增加，足够晚的截点允许上述任意给定有限块。它并未证明这些块上的任意切片场能由一个 NS 父解共同生成。

## 5. 能衰减的部分和不能免费删去的尾项

固定辅助参数 \(0\le c<1\)。精确拆分
\[
 \frac1N=\frac{c^N}{N}+\frac{1-c^N}{N}
        =\int_0^c x^{N-1}dx+\int_c^1x^{N-1}dx.
\]
据此将 (1) 分为
\(\mathcal V_\nu^{[0,c]}+\mathcal V_\nu^{(c,1)}\)，仍用原符号和原门。对应矩阵是
\[
 C^{J,c}_{ih}=\frac{\mathbf1_{i+h+1\ge J}c^{i+h+1}}{i+h+1},\quad
 R^{J,c}_{ih}=\frac{\mathbf1_{i+h+1\ge J}(1-c^{i+h+1})}{i+h+1}.
\]
有明确的不同结论：
\[
 \boxed{\|C^{J,c}\|\le\pi c^J,\qquad
        \|R^{J,c}\|=\|R^{J,c}\|_{\rm ess}=\pi.} \tag{13}
\]
第一条由逐项 \(C^{J,c}\le c^JH\) 得到。因此对实际父解，
\[
 |\mathcal V_\nu^{[0,c]}|\le\pi c^J\mathcal N_\nu(T),\qquad
 |\mathcal V_\nu^{(c,1)}|\le\pi\mathcal N_\nu(T). \tag{14}
\]
未证明 \(\mathcal N_\nu(T)\) 对晚记录及正规终点一致有界，更没有证明它趋零。

为证明第二条并定位缺口，先考虑未硬截档差的
\[
 C^{1,c}=\int_0^c v(x)\otimes v(x)\,dx,\quad
 v(x)=(1,x,x^2,\ldots),\quad
 \operatorname{tr}C^{1,c}=\int_0^c\frac{dx}{1-x^2}
 =\tfrac12\log\frac{1+c}{1-c}<\infty .
\]
所以这一部分是紧算子。加回 \(J\) 只删除有限个矩阵项，仍紧。
在 §4 的远端支撑测试向量上，紧项的 Rayleigh 商趋零，剩余 \(R^{J,c}\) 的商仍可任意接近 \(\pi\)；逐项上界又不超过 \(H\)，故得到 (13)。不需要调用完整谱分解。

对任何原有效对 \(N\ge J\)，被保留的小段只占原份额的 \(c^N\le c^J\)，而被丢弃的尾段占 \(1-c^N\ge1-c^J\)。因此“小段有增益”不能用来宣布整项已付；在长记录距离上，尾段反而保留了大部分原份额。

还可完全避开极限作精确有限核验。取 \(R\ge J\)，在 \(i,h\in\{R,\ldots,2R-1\}\) 上取常向量，归一化后的 Rayleigh 商满足
\[
 \frac1R\sum_{i,h=R}^{2R-1}\frac1{i+h+1}
 \ge\frac{R}{4R-1}>\frac14. \tag{15}
\]
若再取 \(c^{2R+1}\le1/2\)，则尾矩阵在同一块上的商 \(>1/8\)。这说明块内每个小项可在许多尺度上合成固定量级。它是矩阵放松的锐性证据，不是把有限表宣布为实际 NS 失败历史。

## 6. 分拆仍保留原负自能及一次分账

上述两个子权分别为
\(w_t(s)\alpha_\nu(s,t)c^{N(s,t)}\) 和
\(w_t(s)\alpha_\nu(s,t)(1-c^{N(s,t)})\)，均只选时间，且和为原
\(w_t(s)\alpha_\nu(s,t)\)。给两个子权各定义实际出生质量与势
\(a_{\nu,t}^{\rm core},p_{\nu,t}^{\rm core}\)、
\(a_{\nu,t}^{\rm tail},p_{\nu,t}^{\rm tail}\)，则它们的加权出生场之和是原行。

在每个非空子权上，以**同一实际接收**
\[
 q_t=A^{-1}G_k(t),\quad z_t=A^{-1}G_0(t)-q_t,\quad
 d=q_t+z_t-p
\]
仍有 #364 的精确身份
\[
 -a\mathfrak B(p,q_t)
 =a[-\|q_t\|_{\mathscr H}^2+
             \mathfrak B(d,q_t)-\mathfrak B(z_t,q_t)].
\]
两个质量相加就是原 \(a_{\nu,t}\)，负自能、固定阈值项和真实联合源累计权也各只合计一次。没有先把每对或每行取正部；范数上界 (9)、(14) 才是明确丢失符号的可选放松。

实际的演化源始终为
\[
 \Sigma=-2\partial_z|\nabla F|^2
        -4\partial_z((b^r/r)F^2)-(\partial_zb)\cdot\nabla F^2.
\]
若从原 \(\mathcal R_0\) 使用 #359 的核恢复误差，应先对原完整时间组支付一次；不能给每个记录或每个矩参数区间重复添加
\(\epsilon P_c+C_{\epsilon,b_0}\)。选择晚 \(b_0\) 的顺序继续遵守 #370 修正后的量词。

## 7. 文献对照、自审与下一有限任务

经典 Hilbert 范数 \(\pi\) 和非紧性已有成熟文献，不能宣称本稿发现了新算子定理。定向核对了 [Silbermann 2021，定理 1.1、1.4](https://link.springer.com/content/pdf/10.1007/s00020-021-02637-5.pdf#page=2) 及 [Štovíček 的 Hilbert 矩阵谱分析，§1–2](https://kmlinux.fjfi.cvut.cz/~stovipav/seminar_www/hilbertmat.pdf)。本稿补写 Schur／Riemann 和证明，是为审查原记录权的适用性，而不是首创性主张。带有限档差和紧小段后的结论由上述直接比较与紧扰动即可推出；没有做整项 NS 构造的新颖性调查。

| 审查对象 | 结论和界限 |
| --- | --- |
| 真实父解及截点 | (2)–(4) 保留同一实际传播及两种测度；没有设 \(b=0\)、漏掉 \(2U\) 或移换接收时刻。 |
| 轴端 | \(G_k/r\) 的五维可积性支持弱意义配对，不强加虚假的零轴迹。 |
| 原门依赖 | (7) 保留 \(\gamma(s,t)\)。只在 (9)、(14) 的绝对上界中丢弃它；没有免费生成一份终端无关证书。 |
| 矩阵正性 | 非负矩阵项不等于半正定。\(J=2\) 的左上二阶行列式为 \(-1/4\)；(11)、(13) 用逐项支配和范数检验，不依赖错误的正算子断言。 |
| 有限与无穷 | 每个真实正规前缀只用有限档。最优统一范数通过任意大的有限块取极限；不把一个固定记录的过去改成无限长。 |
| 物理尺度 | \(Z_s\) 的五维范数按 \(\lambda^{5/2}\) 缩放，\(h_t\) 按四次幂；积分后的 \(X_{\nu,j}\) 按 \(\lambda^{1/2}\)，\(Y_{\nu,n}\) 按 \(\lambda^{-1/2}\)。\(\mathcal N_\nu,\mathcal V_\nu,P_c\) 都尺度不变，量纲相容不等于已得预算支配。 |
| 真正证明与失败信息 | 新增实际截点上的有效界 (9)、(14)，并证明这类范数放松没有来自 \(1/N\) 的自动趋小常数。没有证明原晚行不衰减、NS 实现任意矩阵块或原 \(P_c/256+C\) 失效。 |

下一项应使用 (7) 保留的**实际相关与联合源**，控制 \((c,1)\) 的有符号尾作用，或为 \(\mathcal N_\nu(T)\) 建立有独立依据的原预算界。先验证哪种动力学信息能排除 §4 的放松集中机制；不能再以矩阵逐项趋零、有限秩截断、删去门或总物理耗散有限直接推出晚行小于 #370 的 \(\kappa\)。

原消费者及未结义务保持：全部正规前缀上的 \(\mathcal R_0\le P_c/256+C\)、对角／相邻项、统一余额、续解、首次奇异排除与同族 Hall 均未结清。此处仍不是原门正功见证或真实 occurrence family 的形式证书。

[辅助脚本](check.py)与[精确输出](check.json)完成 29 项命名检查：两种测度的伴随、含 \(2U\) 的共轭、Schur 凸性和积分、对数核、196 组矩区间身份、带两端耦合权的有符号拆分、负自能分账，以及 7 组完整核和 16 组尾核的有理有限块证据。只将精确有理下界作为有限块证据；展示小数不作区间证书。没有 NS 数值模拟或用有限特征值猜测无穷范数。

本轮为内部解析推导和自审；没有独立同行评议、原创性确认或新增 Lean 验收。BRK state／contract／frontier 均会话终止，无法刷新；未恢复节点或新建形式任务。既有静态三个 minimax 消费者、NS-127、Gaussian 历史修复及未完成形式组合保持原范围。
