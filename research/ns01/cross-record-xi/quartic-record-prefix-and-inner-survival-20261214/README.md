# 四次旋流的纪录前缀与内侧源扩散支付

2026-12-14（Asia/Shanghai），NS-01。推导基准 06cfaf99f70994882563609414ecfe8494e5a4e9，整合基准 945240bbd21a9e9bf925944bf85982c8c333e6a8。接 [#405](../quartic-weighted-high-cap-20261214/README.md) 的原固定截点、同一无力全空间轴对称强解、真实联合接收和连续高幅余层。黏性取一。候选首次奇异时刻记 \(T_*\)，保留原接收时间分块和原有符号功。[Shahmurov v1 的四次衡算及真实源传播](https://arxiv.org/html/2610.24142v1#S6)

并行 [动能入口遗忘](../quartic-energy-memory-window-20261214/README.md) 给出有限窗入口校准。本稿使用同一配对涡量与四次恒等式，证明完整报告权与接收费用的关系，入口涡量无须重置。

## 1. 用完整纪录前缀检验同一接收

令 \(x=\tau(s)=\log((T_*-a)/(T_*-s))\)、\(h_s=T_*-s\)、\(A(x)=\sqrt{h_s}V_4(s)\)、\(H(x)=C_4\int_a^s V_4^2dt\)、\(p=H-3x/2\)、\(E=e^{-2p}\)、\(\Phi=\log(A/A_*)\)、\(A_*=\sqrt{3/(2C_4)}\)。沿用原四次净功 \(\mathcal N=\tfrac14\log(V_4(s)/V_4(a))\) 与 #405 的 \(N_{\rm joint}\)，写 \(\mathcal N=N_{\rm joint}+R_*\)，\(R_*\) 有有限极限。\(j_\theta,j_z\) 分别为原角向、轴向归一化四次耗散的对数时间密度。所有累计从同一原 \(a\) 起。

在候选首次奇异下，由 [#403](../quartic-sparse-prefix-continuation-20261209/README.md) 及 [#404](../quartic-physical-entrance-dissipation-20261214/README.md) 得 \(p\to+\infty\)、\(\int E<\infty\)、\(E\Phi\to0\)、\(\int E(j_\theta+j_z)<\infty\)、\(\int E p'\Phi<\infty\)、\(\int E|d\mathcal N|<\infty\)。对任意报告位置 \(q>0\) 定义
\[
 P(x)=\max_{0\le v\le x}p(v),\qquad
 W_q(x)=e^{-2P(\max(q,x))},\qquad c_q=W_q(0),\qquad M_q=\int_0^\infty W_q(x)\,dx.
\]
\(W_q\) 非增、正且 \(W_q\le E\)，同时 \(M_q\ge q c_q\)。它在 \([0,q]\) 恒为 \(c_q\)，此后只在 \(p\) 刷新历史高值且 \(p'>0\) 处下降。运行最大值局部绝对连续，导数在离开接触集时为零，在接触集几乎处处与 \(p'\) 一致。故在 \(W_q'<0\) 处 \(W_q=E\) 且 \(\Phi>0\)。

由 \(\Phi'=-1/2+4\mathcal N'\)、\(W_q\Phi\to0\) 得精确全史式
\[
 4\int_0^\infty W_q\,d\mathcal N
    =\tfrac12 M_q-c_q\Phi(0)+\int_0^\infty(-W_q')\Phi\,dx .
 \tag{1}
\]
最后一项非负且有限，由 \((-W_q')|\Phi|\le2E p'\Phi\) 于其支撑。旧校准只花
\(\left|\int W_q\,dR_*\right|\le 2c_q\sup|R_*-R_*(\infty)|\)，由分部积分和单调总变差。冻结 #405 已给 \(L^2\) 接收密度的加厚低层 \(C_{\rm lo}\)。它保留整个旧出生范围，且
\[
 \left|\int W_q\,dC_{\rm lo}\right|
 \le \|c_{\rm lo}\|_2\sqrt{c_q M_q}
 \le M_q\,\|c_{\rm lo}\|_2/\sqrt q .
 \tag{2}
\]


这里 \(q\) 只指定新报告权，未将任何原出生截断在 \(q\)，也未改动真实伴随或原接收。没有 \(A(q)\) 小或 \(\liminf A\) 有限的入口条件。

## 2. 外侧高幅的全部旧出生

对所有出生 \((s,v)\)，沿用 #405 的实际未付连续帽 \(Q_{s,v}\) 与固定余量标记。令 \(Q^{\rm hi}\) 为扣除以上低层后的超额。选择与 \(z\) 无关的份额
\[
 \vartheta_r(s,r)=\min(1,r/[K\sqrt{h_s A(x)}])
\]
支付外侧高幅（\(A=0\) 时整片源为零）。真实出生读数满足
\(h_s^{5/4}\|\vartheta_r Q^{\rm hi}_{s,v}(s)\|_{2,\mu}\le K^{-1}\sqrt{j_\theta(x)}\)，由 \(\|rF^2\|_2^2=V_4J_\theta\)。原零端点、真实符号和原幅度分账照旧。

#404 物理伴随的对数年龄壳列界在短壳为 \(C\delta^{-1/4}\)，远壳为 \(C4^{-k}\)。乘权时
\(W_q(y)=\sqrt{W_q(x)}\sqrt{W_q(y)}\sqrt{W_q(y)/W_q(x)}\)，最后比值至多一。对每个短壳取接收端的 \(L^2\) 范数，再用 Fubini 付 \(C\delta^{1/4}\)；远壳付 \(C4^{-k}\)，中间固定带可付。于是，取实际合计 \(C_{\rm rad}\)（所有出生都参与），有
\[
 \int W_q\,|dC_{\rm rad}|
 \le (C/K)\sqrt{\int W_q j_\theta}\sqrt{M_q}
 \le \epsilon_\theta\int W_q j_\theta+
            \frac{C^2}{4\epsilon_\theta K^2}M_q .
 \tag{3}
\]
估计亦控制逐对取绝对值所得的积分。它使用一份同权的原角向耗散，不需下一块物理价格或年龄增长因子。随 \(q\) 改变时读的是同一个 \(C_{\rm rad}\)。

在临界平均分支 \(p(x)=o(x)\)，实际余层半径可接近抛物尺度 \(r<\ell_s e^{o(x)}\)，\(\ell_s=\sqrt{h_s}\)。由 #403 的配对涡量 Hodge 不等式记 \(Q_*,w_*\) 为其真实加权能量与耗散，则 \((\log A)'\le-1/2+C e^{p/2}(Q_*w_*)^{1/4}\)，\(\int Q_*w_*<\infty\)。在 \([x-e^{-2P(x)/3},x]\) 积分，任一点到 \(x\) 的旋流对数增幅至多统一常数。故 \(H(x)\gtrsim A(x)^2e^{-2P(x)/3}\)，从 \(P=o(x)\)、\(H=O(x)\) 得 \(\log_+ A(x)=o(x)\)。代入 \(r<K\sqrt{h_s A}\) 即得。这一径向结论保留实际轴向分布。

## 3. 用局部扩散和足迹再支付一层内侧高幅

本节只处理上一层已分出去之后的真实内侧连续帽 \(Q^{\rm in}=(1-\vartheta_r)Q^{\rm hi}\)，并保留未进入这次分部积分的原分支。对实际对 \(s<v\) 设 \(d=v-s,\ m=(s+v)/2\)。每对可取一个固定比较半径 \(R>0\)。记
\[
 M_R(t)=\|(u^r/r)_+\,\mathbf1_{r<R}\|_\infty,\quad
 B_R=\int_s^m M_R(t)\,dt,\quad
 \alpha^R_{s,m}=\int_s^m\exp[-2\int_s^\sigma M_R]\,d\sigma,\quad
 \alpha_{\rm eff}^{-1}=(4\alpha^R_{s,m})^{-1}+e^{2B_R}/R^2 .
\]
该量取实际漂移，可取 \(R=\sqrt d\) 作一个固定选择。按 [#385 的物理伴随比较](../quartic-old-source-axis-survival-20261209/README.md)，在 \(0<r<R\) 采用 \(M_R\) 的原扩散超解 \(1-e^{-r^2/(4\alpha^R)}\)，再加上 \(e^{2\int_s^m M_R}r^2/R^2\)。后者对 \(L_{-1}+b\cdot\nabla\) 的反向比较算子给 \(2(U-M_R)\) 乘该函数，在 \(r=R\) 大于等于一，在轴端为零，补足真实过程出筒的边界。真实轴端存活于全场本来也至多一。因此在所有 \(r\) 上可用存活因子 \(\min(1,r^2/\alpha_{\rm eff})\)。剩余半段继承 #385 的物理 Nash 和 Hodge，得对任何实际带标记的 \(g\)
\[
 \|H_{\rm sp}S_b(v,s)g\|_\infty
 \le C d^{-1}\int |g|\,\min(1,r^2/\alpha_{\rm eff})\,d\mu ,
\]
其中 \(H_{\rm sp}\) 是原径向速度 Hodge 算子，和累计 \(H\) 区分。

对 \(Q^{\rm in}\) 的实际导数，\(|\partial_z Q^{\rm in}|\le 2|ff_z|\mathbf1_{\mathcal A_{s,v}}/r^2\)，\(f=u^\theta\)。这里 \(\mathcal A_{s,v}\) 是该份额的真实幅度和空间门留下的导数支持，可使用包含该支持的实际高幅集合。\(b_{s,v}=\mu(\mathcal A_{s,v})/h_s^{3/2}\) 为无量纲足迹。当前高门由正阈值截出，故每个正规出生切片足迹有限。相应对数时间双变量配对绝对值至多
\[
 C e^{-\lambda}(1-e^{-\lambda})^{-2}
       T(s,v)\sqrt{j_z(x)},\qquad
 T(s,v)=\frac d{\alpha_{\rm eff}}\sqrt{A(x)b_{s,v}},\qquad \lambda=y-x .
 \tag{4}
\]
使用 \(\|ff_z\|_2^2=V_4j_z/(3h_s)\)，以及 \(h_s h_v/d^2=e^{-\lambda}(1-e^{-\lambda})^{-2}\)。源每对用真实帽导数及原终端概率接收。

固定 \(\lambda_0>0,\gamma>0\)，对 \(\lambda\ge\lambda_0\) 取 \(q_z=\min(1,\gamma/T(s,v))\)，\(T=0\) 时取一，近龄取零。它只依时间对及实际截面量，因此仍保持原轴向帽导数的分账。记已选的原有符号贡献为 \(C_{\rm ax}\)。单调权与 (4) 的截断年龄卷积给
\[
 \int W_q\,|dC_{\rm ax}|
 \le C_{\lambda_0}\gamma\sqrt{\int W_q j_z}\sqrt{M_q}
 \le\epsilon_z\int W_q j_z+\frac{C_{\lambda_0}^2\gamma^2}{4\epsilon_z}M_q .
 \tag{5}
\]
这里借用的是和 (3) 不同的原轴向耗散额度。未付长龄内侧须有 \(T>\gamma\)；近龄和未进入这次原分部积分的分支仍进入原净功。尚未由原能量证明实际 \(T\) 一致小。

## 4. 回到原来未加权的纪录前缀

固定上述选择与耗散比例 \(0<\epsilon_\theta,\epsilon_z<1\)，令
\[
 \mathcal R(S)=N_{\rm joint}(S)-C_{\rm lo}(S)-C_{\rm rad}(S)-C_{\rm ax}(S)
                       +\epsilon_\theta\int_0^S j_\theta+\epsilon_z\int_0^S j_z .
\]
这是完整前缀的实际留存净额。两项加回的额度等价于只从留存净额扣除原耗散的剩余比例。三类源分账按序从原余量中取，仍保留剩余相位和其他原交叉。

令 \(d\nu_q=-dW_q/c_q\)。它是支撑在 \(S\ge q\) 的实际 \(p\) 创纪录时刻上的概率测度，\(\int S\,d\nu_q=M_q/c_q\ge q\)。由单调性和 \(\int W_q<\infty\)，尾端有 \(S W_q(S)\to0\)。对每个具有 \(\int W_q|dG|<\infty\) 的源功或耗散，用 Fubini 得 \(\int W_q\,dG=\int(-W_q')(G-G(0))\)。\(R_*\) 有限极限时用分部积分。因而 (1)–(5) 给
\[
 \int\!\left[\mathcal R(S)-\Phi(S)/4\right]d\nu_q(S)
 \ge (1/8-\Delta-Cq^{-1/2}-Cq^{-1})\int S\,d\nu_q(S),
 \qquad
 \Delta=\frac{C^2}{4\epsilon_\theta K^2}
                   +\frac{C_{\lambda_0}^2\gamma^2}{4\epsilon_z}.
 \tag{6}
\]
保留 \(\Phi(S)/4\) 是精确端点贡献。当首次奇异时，任意晚都有实际纪录前缀，使其留存净额达到
\((1/8-\Delta-o(1))S+\Phi(S)/4\)。选固定 \(K\) 大、固定 \(\gamma\) 小，可预先让 \(\Delta\) 任意小。该论证是把加权验证还原为真实报告时刻，不把不同报告权下的支付相加。

**实质进展与证据。** 取消了 #405 对已选外侧份额的跨入口欠项以及下一入口价格因子。局部存活和真实足迹把可付范围延伸到一部分内侧实际源，仍有短龄内侧、高扩散代价长龄及原未迁移分支。手工连续推导经会话内逐式复核，待外部独立复核。在线 BRK 三个读取均返回 429，本轮无新 Lean。下一项在 (6) 的真实纪录前缀上估计未付内侧的有符号强度和原负相位。原 Ξ \(P_c/256+C\)、续解桥与同族 Hall 各自开放。
