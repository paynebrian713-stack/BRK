# BL-01｜原定向 U(1) 浴在固定正强度下的可见删旧风险衰减

2026-12-06（Asia/Shanghai）。接手主线为 0d919285c4f5d911ad52342584cd66a29347c68c，提交基准为 08a1501ea12272253d90038961cc690557d06262。PR #290 对同一实际可见输出律，给出了有符号相位阈值下的全史风险上界，其中固定正激活率下仍有一个加性余量。本轮用跨时间切口的信息预算和原协议的共同驱动耦合，证明保留窗数增加时，删旧风险在普通启动的实际律上真正趋零。[原可见后验与阈值下风险](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md) · [原同浴静默耦合](https://github.com/paynebrian713-stack/BRK/blob/17622e8e9c99f927a343b4f80e990d0437d4f19f/research/bl01/u1-directional-entry-exit-risk-20261206.md#L169)

## 1. 固定强度、实际历史与主要结论

沿用零荷 \(U(1)\) 热态、\(\beta=2\pi,\nu=1/2,N=24\) 和原交错调和 Weyl 脉冲。去交错后，记共同标准化热谱为 \(W_i\)、可见读出为 \(Y_i=\pm1\)、未读激活为 \(Z_i\sim\operatorname{Bernoulli}(p)\)、载体为 \(L_i=Z_iY_i\)。固定 \(\alpha>0,\ 0<p<1\) 及有限物理截断 \(M\ge1\)。在普通启动的律 \(P^0\) 下，负窗载体取零。实际响应为

\[
 \mu_i=\psi(W_i+h_i),\qquad
 h_i=-\alpha\sum_{\ell=1}^{M}L_{i-\ell}/\ell,\qquad
 \Pr(Y_i=y\mid W,Y_{<i},Z_{<i})=(1+y\mu_i)/2 ,
\]

其中 \(\psi=\psi_{24}\)，\(|\psi|,|\psi'|\le1/2\)。旗标在读出后独立产生。两种预测信息为 \(\mathcal H_t^0=\sigma(Y^0_{0:t-1})\) 和 \(\mathcal W^0_{t,m}=\sigma(Y^0_{t-m:t-1})\)。记
\(\Delta_{t,m}^0=R_0^*(\mathcal W^0_{t,m})-R_0^*(\mathcal H_t^0)\)，其中 \(R_0^*\) 是同一实际 \(Y_t^0\) 的最优平方风险。全史和后缀都只含可见读出。[原概率时序与资源](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [原零荷热态](https://arxiv.org/html/1109.2064v3#S4.SS2)

所有对数为自然对数。置 \(\mathsf H_M=\sum_{\ell=1}^M1/\ell\)、\(h_{\rm bin}(p)=-p\log p-(1-p)\log(1-p)\)，并定义

\[
 C_W=\frac{2401}{819200},\quad
 C=C_W+\min\!\left\{M[h_{\rm bin}(p)+p\log 2],\
 \frac{\alpha^2}{3}\big[p(1-p)\mathsf H_M+p^2(2M-\mathsf H_M)\big]\right\},
 \qquad q_{\rm sil}=(1-p)^M .
\tag{1}
\]

**普通启动的逐窗结论。** 对任意 \(t\ge m\ge1\) 及任意整数 \(0\le n\le m\)，

\[
 \boxed{\displaystyle
 \Delta^0_{t,m}\le
 \frac{2C}{n+1}+8(1-q_{\rm sil})^{\lfloor(t-n)/M\rfloor}.}
\tag{2}
\]

空后缀 \(n=0\) 只用于数据比较。取 \(n=\lfloor m/2\rfloor\)，第一项至多 \(4C/(m+1)\)，第二项对 \(t\ge m\) 随 \(m\) 指数下降。对每个固定正 \(p\) 和有限 \(M\)，\(\sup_{t\ge m}\Delta_{t,m}^0\to0\)，并有显式 \(O_{\alpha,p,M}(m^{-1})\) 上界。这个固定截断的结论允许相位负载超过原恒定相位阈值。

记 \(P^\star\) 为同一驱动的双边平稳参考律，\(R_\star^\infty\) 为它用全部可见负窗预测 \(Y_0^\star\) 的最优平方风险。普通启动的全史风险也满足

\[
 \big|R_0^*(\mathcal H_t^0)-R_\star^\infty\big|
 \le\frac{2C}{n+1}+4(1-q_{\rm sil})^{\lfloor(t-n)/M\rfloor} ,
 \qquad 0\le n\le t .
\tag{3}
\]

第 4 节在带余量的绝对反馈预算下给出另一个 \(O(m^{-1/4})\) 上界，常数与实际截断统一。式 (2) 的 \(1/m\) 界则保留任意固定截断和正强度。

## 2. 跨一个时间切口的信息预算

在双边 \(W,U,Z\) 上同时实现普通启动和平稳序列。这里 \(U_i\) 为逐窗独立的读出均匀量，独立于热谱及旗标。平稳构造从过去已经结束的任一个 \(M\) 窗静默段继续。段末的载体缓冲全为零，任取更早的静默段在经过这一段后给出相同状态。独立旗标使负轴上几乎必然有这样的段。原递推平移协变，因此 \(P^\star\) 平稳，且 \(Y_j^\star,L_j^\star\) 都由截至 \(j\) 的驱动决定。记整个切口前的驱动为 \(D_{<a}=(W_i,U_i,Z_i)_{i<a}\)。它是证明中的增强信息。

**热谱的跨切口预算。** 对一对有限左右谱块，记交叉协方差矩阵 \(F\)。原协方差下界为 \((5/6)I\)，右块给定左块后的 Schur 补 \(S\) 也满足此下界。若 \(\Sigma_-\) 为左块协方差，则

\[
 I(W_-;W_+)
 =\tfrac12\log\det(I+S^{-1/2}F^{\mathsf T}\Sigma_-^{-1}F S^{-1/2})
 \le\tfrac12(6/5)^2\|F\|_{\rm HS}^2 .
\]

因为滞后 \(\ell\) 的跨切口项至多有 \(\ell\) 个，且其协方差绝对值至多 \((1/16)7^{-(\ell-1)}\)，右侧至多 \(C_W\)。由有限块递增，给全部过去谱仍有同一上界。左右辅助量为新供给，因此 \(I_\star(D_{<0};W_{0:b})=I_\star(W_{<0};W_{0:b})\le C_W\)。[原热谱协方差界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L34)

**有限缓冲的预算。** 给定切口处的 \(M\) 个载体及未来谱块，整个未来可见块由独立新辅助量生成。由数据处理，过去驱动对任意有限未来可见块的互信息至多 \(C_W\) 加切口缓冲的熵。每个载体的零质量为 \(1-p\)，其余两种符号的总质量为 \(p\)，故熵上界为 \(M[h_{\rm bin}(p)+p\log2]\)。

**用实际旧相位另付同一个切口。** 令

\[
 B_i=-\alpha\sum_{i<\ell\le M}L^\star_{i-\ell}/\ell
 \qquad (i\ge0)
\]

为切口前载体在第 \(i\) 窗的实际相移。给定 \(D_{<0}\) 和未来谱块，以从零载体开始的原核为比较律，把未来可见词和未来旗标一同写出。对同一个已经给定的未来词前缀，两种律的输入差恰为 \(B_i\)。旗标概率相同，单窗读出的 KL 由二值的 \(\chi^2\) 上界控制为

\[
 \frac{(\mu_i^\star-\mu_i^0)^2}{1-(\mu_i^0)^2}\le B_i^2/3 .
\]

对有限未来词用相对熵链式法则，先对未来求期望再对切口求期望，得到 \(\frac13\sum_{i=0}^{M-1}\mathbb E_\star B_i^2\) 的上界。条件互信息是在所有只依赖未来谱块的输出参考律中，平均 KL 的下确界。指定上述零载体参考律、并将未来旗标投影掉，便得到

\[
 I_\star(D_{<0};Y^\star_{0:b})
 \le C_W+\tfrac13\sum_{i=0}^{M-1}\mathbb E_\star B_i^2 .
\tag{4}
\]

在任意 \(\alpha,p,M\) 下，以独立旗标支配 \(|B_i|\) 即得
\(\mathbb E_\star B_i^2\le\alpha^2[p(1-p)\sum_{\ell>i}\ell^{-2}+p^2(\sum_{\ell>i}\ell^{-1})^2]\)，两和的上限均为 \(M\)。把 \(i\) 从 0 求和到 \(M-1\)，前项合成 \(\mathsf H_M\)。后项因双重求和的计数为 \(\min(\ell,k)\)，合成 \(\sum_{\ell,k\le M}1/\max(\ell,k)=2M-\mathsf H_M\)。因此 (4) 与缓冲预算取小，恰为 (1)。

## 3. 从切口预算到普通启动的评分风险

在平稳律中令

\[
 J_n=I_\star(D_{<0};Y_n^\star\mid Y_{0:n-1}^\star),\qquad n\ge0 .
\]

平移到第零窗后，\(J_n\) 是两个条件熵之差。第一项用最近 \(n\) 个可见读出，随 \(n\) 增加而下降。第二项用
\(\sigma(D_{<-n})\vee\sigma(Y_{-n:-1}^\star)\)。这个信息集随 \(n\) 增加而缩小，因为新加进可见串的 \(Y_{-n-1}^\star\) 本来就由前一信息集中的驱动给出。因此第二项上升，\(J_n\) 非负且单调下降。链式法则及 (1) 给 \(\sum_{j=0}^n J_j\le C\)，所以 \(J_n\le C/(n+1)\)。

平方风险的条件正交分解和二值 Pinsker 不等式给

\[
 R_\star^*(\sigma(Y_{0:n-1}^\star))-
 R_\star^*(\sigma(D_{<0},Y_{0:n-1}^\star))
 \le 2J_n .
\tag{5}
\]

左侧的评分量为 \(Y_n^\star\)。推导中二值报告均值之差是概率差的两倍，而条件 KL 至少为概率差平方的两倍。特别地，平稳可见全史的删旧损失也受同一个界约束。对单个固定参数，\(J_n\) 单调且可和还给 \(nJ_n\to0\)。[过去—未来互信息与预测熵的背景](https://arxiv.org/abs/1604.05453)

回到普通启动。取 \(a=t-n\)，在证明中定义短后缀 \(W_{a,t}^0=Y^0_{a:t-1}\) 及增强记录 \((D_{<a},W^0_{a,t})\)。实际最近 \(m\) 位包含短后缀，而实际全史包含于增强记录的信息，因为早窗输出由切口前驱动生成。因此原实际删旧风险至多短后缀风险与增强风险之差。现在比较两个**联合律**

\[
 (D_{<a},Y^0_{a:t})\qquad\text{与}\qquad(D_{<a},Y^\star_{a:t}) .
\]

两边的切口前驱动由同一批实际变量给出。只要在 \(a\) 前已经过一个完整的 \(M\) 窗静默段，两边的整个评分块便逐窗相同。在从 0 开始的不交叠块上，未出现静默的概率至多 \((1-q_{\rm sil})^{\lfloor a/M\rfloor}\)。这给出两个联合律的 TV 上界，对增强记录也适用。平方损失裁剪后在 \([0,4]\)，同一报告信息类的最优风险各至多改变这个 TV 的四倍。再用 (5)，即得 (2)。旧旗标进入的是证明中的增强记录，最终比较使用第 1 节规定的两种可见信息。

同一理由给普通启动全史风险的夹逼。它介于增强风险与短后缀风险之间。平稳的无限可见史风险也处在平稳增强风险与平稳短后缀风险之间，因为平稳更早的可见史由 \(D_{<a}\) 给出。两个平稳端点至多相差 \(2J_n\)，每个实际端点的迁移费用至多四倍 TV，得到 (3)。

## 4. 绝对反馈预算内对截断统一的衰减

令 \(\lambda=2/5\)、\(\tau=\lambda\alpha p\mathsf H_M\) 并设

\[
 \vartheta=\lambda\alpha p(\mathsf H_M+4)<1,\qquad
 \Gamma=\frac{\sqrt p+2p/25}{1-\tau},\qquad
 D_0=\frac{\sqrt2\,\lambda\alpha\Gamma}{1-\vartheta}.
\tag{6}
\]

原热谱创新估计给载体任意确定权重和的二阶范数至多 \(\Gamma\|w\|_2\)。该估计从普通启动可转到平稳律。先固定有限权重块，后移该块直到两个共同驱动的过程几乎必然在它之前经历静默，再用有界的载体和通过 \(L^2\) 极限。对 \(B_i\) 得

\[
 \|B_i\|_2^2\le\alpha^2\Gamma^2\sum_{i<\ell\le M}\ell^{-2},
 \qquad
 \|B_i\|_2\le\frac{\sqrt2\,\alpha\Gamma}{\sqrt{i+1}} .
\]

因而用 (4) 可将 (2)–(3) 里的 \(C\) 取成 \(C\) 与 \(C_W+\alpha^2\Gamma^2\mathsf H_M/3\) 的较小值。[热谱创新与原确定权重二阶界](https://github.com/paynebrian713-stack/BRK/blob/18ca2a3065a1cd3a8d319ecb9fff02a845caedda/research/bl01/u1-directional-drift-thermal-innovations-20261206.md#L26)

还可直接控制普通与平稳读出何时接近。记 \(d_i=\mathbb E|Y_i^0-Y_i^\star|\)。共同使用热谱创新和读出均匀量。每窗已发生的部分决定两边相移，新高斯分量对 \(\psi\) 的绝对斜率平均至多 \(\lambda\)。未来同窗旗标是在读出后产生的独立量，故两条载体的期待绝对差为 \(p d_i\)。当前相移差等于 \(B_i\) 加上非负窗的载体差，给出

\[
 d_i\le \lambda\|B_i\|_2
       +\lambda\alpha p\sum_{\ell=1}^{\min(i,M)}\frac{d_{i-\ell}}{\ell}.
\]

加权核满足

\[
 \sqrt{i+1}\sum_{\ell=1}^{\min(i,M)}
        \frac{1}{\ell\sqrt{i-\ell+1}}\le \mathsf H_M+4 .
\]

为核对该常数，对比每项与 \(1/\ell\)。当 \(\ell\le(i+1)/2\) 时，
\((1-\ell/(i+1))^{-1/2}-1\le2\ell/(i+1)\)，总额外量至多 1。另一段用 \(1/\ell\le2/(i+1)\) 和 \(\sum_{r\le R}r^{-1/2}\le2\sqrt R\)，总额外量小于 3。对有限前缀取 \(\max_{i}\sqrt{i+1}d_i\) 并用 (6) 吸收，得 \(d_i\le D_0/\sqrt{i+1}\)。[原共同新创新的平均斜率](https://github.com/paynebrian713-stack/BRK/blob/18ca2a3065a1cd3a8d319ecb9fff02a845caedda/research/bl01/u1-directional-drift-thermal-innovations-20261206.md#L53)

评分块的两个联合律的 TV 因此还至多 \(\sum_{i=a}^t d_i/2\le D_0(n+1)/(2\sqrt{t-n+1})\)。将此放入第 3 节给出

\[
 \Delta^0_{t,m}\le
 \frac{2\min\{C,C_W+\alpha^2\Gamma^2\mathsf H_M/3\}}{n+1}
 +\min\!\left\{8(1-q_{\rm sil})^{\lfloor(t-n)/M\rfloor},
          \frac{4D_0(n+1)}{\sqrt{t-n+1}}\right\} .
\tag{7}
\]

若 \(\vartheta\le\vartheta_0<1\)，则 \(\Gamma^2\mathsf H_M\le(27/25)^2\vartheta_0/[\lambda\alpha(1-\vartheta_0)^2]\)，且 \(D_0\) 有与 \(M\) 无关的上界。取 \(n=\lfloor m^{1/4}\rfloor,\ m\ge2\)，得到统一的 \(O_{\alpha,\vartheta_0}(m^{-1/4})\) 界。它在固定 \(p>0\) 时给出一个常数不随实际物理截断扩大的估计。允许更大负载的固定截断，则可使用 (2) 的静默概率预算。

## 5. 消费者、资源及证据

这里的渐近对象是同一实际评分窗上，最近 \(m\) 个可见读出相对全部已测可见史的最优平方风险。式 (3) 同时把普通启动的逐窗全史最优风险接到原平稳风险。固定两位表的阈值下预算继续由 PR #290 支付。原协议的测量先报告再擦写，两位滚动装置每窗的读出积分范数至多 \(\pi/12\)，另外供给一只激活辅助位及积分生成元范数至多 \(\arcsin\sqrt p\) 的定向控制。物理支撑按原给定的 \(M\) 窗计。证明中的平稳比较、旧驱动与缓冲标签由同一联合律构造。

有限复算以二态 Markov 谱 \(W_i=\pm1/4\)、同号转移概率 \(3/4\)、响应 \(x/[2(1+|x|)]\) 和三组 \((M,\alpha,p)=(1,1/3,1/5),(2,2/3,1/4),(2,1,1/7)\) 为诊断。在这些实际顺序的有限代理中，精确求解并核对 42 个平稳状态方程，对数区间用正项级数和有理外包核对 15 个条件熵步骤。另验证了 147 个普通启动的同驱动风险比较、3 个旧相位切口预算和 160 个加权调和行界。原高斯热谱和真实 \(N=24\) 的任意轮保证来自上述解析证明。

BRK 接口未开放 BL-01 契约和前沿，独立形式验收与物理实测待完成。定理给出固定有限截断的真正衰减。在绝对预算外，其显式常数仍依赖 \(M\)。下一项可用有符号反馈支付平稳切口的旧相位平方和，检验能否在阈值下取得不随截断增大的速率常数。原稿 §5.4 义务保留。
