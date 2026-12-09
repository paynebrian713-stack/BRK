# 四次旋流判据的低幅源支付与高幅出生再生

2026-12-09（Asia/Shanghai），NS-01。推导基准 main 20f22dfc281fcfb54d63eadbf7c7a83f293bc480；整合基准 da2b92460b225f71e0268bb3e5fe723a429bc91a。接 [#382 的近轴出生约化](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md)、[#383 的接收演化审查](../xi-receiver-threshold-evolution-20261209/README.md)，定向回读 [Shahmurov v1，定理1.1与命题6.5–6.7](https://arxiv.org/html/2610.24142v1)。整合前回读并保留 [#385 的实际扩散旧源支付](../quartic-old-source-axis-survival-20261209/README.md)、[#388 的近期源吸收](../quartic-recent-axial-absorption-20261209/README.md)和 BRK #386 的本地恢复。

**本轮的实际推进。** 将 #382 的“只留下近轴出生源”加强为“只留下高幅超额出生源”。其余完整源历史的接收读数绝对可积，因而对所有正规前缀只改变一个收敛的有限常数。剩余源自动位于原近轴区，每个固定出生点还有由其实际幅度决定的读取截止。它可与并发 #385 的实际扩散筛选交叉，仍有同消费者的等价判据和精确平方身份，原四次耗散只计一次。固定早期历史最终退出的性质也已见 #385；本稿不将它重新计为独立进度。

没有证明全前缀 \(1/8\) 严格斜率缺口，也没有证明无条件续解。这里支付的是四次消费者的一个实际互补项，不结算原 \(\Xi\) 的 \(P_c/256+C\)。

## 1. 同一父解与同一个四次消费者

保留全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解。在外部预印本定理1.1使用的强 Sobolev 类中，固定正规 \(0<a<T_*<\infty\)，取非零旋流分支。记
\[
 f=u^\theta,\quad F=f/r,\quad \Gamma=rf=r^2F,\quad
 \Gamma_*\ge\sup_{a\le t<T_*}\|\Gamma(t)\|_\infty>0,\quad
 D_b=\partial_t+b\cdot\nabla-\Delta_5,\quad A=-\Delta_5,
\]
\[
 d\mu=r\,dr\,dz,\quad dm_5=r^3dr\,dz,\quad
 V_4=\int f^4d\mu>0,\quad \pi_4=f^4d\mu/V_4,
\]
\[
 D_4=3\int f^2|\nabla f|^2d\mu+\int f^4/r^2d\mu,\qquad
 D_\angle=\int_a^{T_*}\int F^2d\mu\,ds<\infty .
 \tag{1}
\]
令 \(D_bG_{\rm src}=\partial_zF^2,\ G_{\rm src}(a)=0\)，
\(U_{\rm src}=-\partial_zA^{-1}G_{\rm src}\)，始终使用全段真实 \(b\)。原四次净额为
\[
 N_a(t)=\int_a^t
       \left[-\langle U_{\rm src}(v),\pi_4(v)\rangle
                                  -D_4(v)/V_4(v)\right]dv .
 \tag{2}
\]
固定 \(L=\sqrt{T_*-a}\)、\(t_n=T_*-L^24^{-n}\)、
\(I_n=[t_n,t_{n+1})\)，以及
\[
 R_n=L2^{-3n/4}c_n,\quad
 K_n=\Gamma_*R_n^{-2}
     =\Gamma_*L^{-2}2^{3n/2}c_n^{-2}.
 \tag{3}
\]
要求 \(c_n\ge1\)、\(R_n\) 严格减至零且 \(\sum_nc_n^{-4}<\infty\)。
例如 \(c_n=(1+n)^\gamma,\ 1/4<\gamma<3/4\)。于是 \(K_n\) 严格增至无穷。
可以直接固定 \(c_n=\sqrt{1+n}\)，此时
\(K_n^2=\Gamma_*^2L^{-4}8^n/(1+n)^2\) 且 \(\sum_nc_n^{-4}<2\)。

这里的 \(K_n\) 是新的出生幅度分层参数，不改写 \(\Xi\) 的固定阈值 \(k,\ell\)、质量门或峰值。四次消费者与原 \(\Xi\) 消费者分别验收；不将二者视为同一预算。无旋流分支不用 \(\pi_4\) 除法，仍按原无旋流理论处理。

## 2. 连续幅度层：既分掉全部源，也避免人为界面源

在同一真实出生点 \((s,r,z)\) 上定义
\[
 Q=F^2,\quad q_0=\min(Q,K_0^2),\quad
 q_m=\min(Q,K_m^2)-\min(Q,K_{m-1}^2)\quad(m\ge1).
 \tag{4}
\]
每一层都非负，且
\[
 \sum_{m\ge0}q_m=Q,\quad
 0\le q_m\le K_m^2,\quad q_m^2\le K_m^2q_m,\quad
 E_m:=\int_a^{T_*}\int q_m\,d\mu\,ds,\quad
 \sum_mE_m=D_\angle.
 \tag{5}
\]
各层的空间支持可以重叠，但**分到的质量**精确相加为 \(Q\)，故 (5) 没有重复领取物理耗散。

固定每一层的标签
\[
 D_bg_m=\partial_zq_m,\quad g_m(a)=0,\qquad
 U_m=-\partial_zA^{-1}g_m .
 \tag{6}
\]
所有层都从原 \(a\) 开始、沿同一 \(b\) 传播。对固定正规前缀，实际 \(F\) 有界，只有有限个层有非零出生；因此按 (5) 相加就是原 \(G_{\rm src}\)。

在接收 \(v\in I_n\) 上置
\[
 G_{\rm low}(v)=\sum_{m\le n}g_m(v),\qquad
 G_{\rm hi}(v)=\sum_{m>n}g_m(v),\qquad
 U_{\rm low}=-\partial_zA^{-1}G_{\rm low},\qquad
 U_{\rm hi}=-\partial_zA^{-1}G_{\rm hi}.
 \tag{7}
\]
固定这个接收块时，高幅出生源是
\[
 q_{\rm hi}^{(n)}(s)=(F(s)^2-K_n^2)_+,\qquad
 \partial_zq_{\rm hi}^{(n)}
   =\mathbf1_{\{|F(s)|>K_n\}}\partial_zF(s)^2
 \quad\text{a.e.}
 \tag{8}
\]
这是连续截断的一阶弱导数，没有额外水平面 Dirac 项。若改用不连续的
\(F^2\mathbf1_{\{|F|>K_n\}}\)，就会多出源端界面导数，不能省略。
#383 的接收 Laplacian 产生界面测度与此并不矛盾：那里求的是二阶空间导数。
各层也有
\(\partial_zq_0=\mathbf1_{\{|F|<K_0\}}G_0\)、
\(\partial_zq_m=\mathbf1_{\{K_{m-1}<|F|<K_m\}}G_0\) a.e.；
水平集合上的取值不影响弱导数。因而固定正规前缀上这些源受实际 \(G_0\) 支配，和原规范传播定义相容。

由环量界，
\[
 q_{\rm hi}^{(n)}(s,r,z)>0
       \quad\Longrightarrow\quad |F(s,r,z)|>K_n,\quad r<R_n .
 \tag{9}
\]
因此本轮剩余量比 #382 的整个近轴平方源更小：连高幅点上的 \(K_n^2\) 帽底也进入了已支付的低幅层。这里说的是产生源的位置，后续实际路径及接收位置不受额外限制。

## 3. 低幅全部历史的绝对累计可由原物理能量支付

对光滑近似的 (6)，物理无散使漂移能量项消失，而
\[
 \int g\Delta_5g\,d\mu
  =-\int|\nabla g|^2d\mu-\int |g(0,z)|^2dz .
 \tag{10}
\]
对源作轴向分部积分，再用 Young，得到
\[
 \sup_{a\le v<T_*}\|g_m(v)\|_{2,\mu}^2+
 \int_a^{T_*}\|\nabla g_m(v)\|_{2,\mu}^2dv
 \le C K_m^2E_m.
 \tag{11}
\]
连续帽的 Lipschitz 近似保留轴正则和 (5) 的支配。先在固定正规前缀以
\(\partial_zq_m\in L^2_tH^{-1}_\mu\) 的能量稳定性取极限，再单调扩展能量上界；无需对幅度界面假设横截性。轴端项是有利项，未以“轴无体积”删掉。

沿用 #382 已说明的物理 Hodge 插值
\[
 \|-\partial_zA^{-1}g\|_\infty
       \le C\|g\|_{2,\mu}^{1/2}\|\nabla g\|_{2,\mu}^{1/2}.
 \tag{12}
\]
它来自同一 Newton 核与三维 Sobolev，不假设标签停止出生后能量单调增加或减小。由 \(\pi_4\) 是质量一的实际接收，对任意 \(J\subset I_n\)，
\[
 \int_J|\langle U_m(v),\pi_4(v)\rangle|dv
       \le C|J|^{3/4}K_m\sqrt{E_m}.
 \tag{13}
\]
代入 \(|I_n|=3L^24^{-n}/4\)，先对一个出生层的全部未来接收求和：
\[
 \begin{split}
 \int_a^{T_*}|\langle U_{\rm low}(v),\pi_4(v)\rangle|dv
 &\le C\Gamma_*L^{-1/2}
       \sum_{n\ge0}\sum_{m\le n}
       2^{-3(n-m)/2}c_m^{-2}\sqrt{E_m}\\
 &\le C\Gamma_*L^{-1/2}
       \sqrt{D_\angle}\left(\sum_mc_m^{-4}\right)^{1/2}
       =:C_{\rm low}<\infty .
 \end{split} \tag{14}
\]
部分接收块仍用 (13)，所以 (14) 统一于全部正规前缀，绝非只在 \(t_n\) 成立。每份 \(E_m\) 在几何系数先合计后只使用一次。证明方法继承 #382 的能量与时间指数；增量是连续幅度层、全部低幅源的支付和更小的真实剩余源，不重报 Hodge 不等式为新定理。

## 4. 同消费者的精确等价，以及旧出生怎样真正退出

定义保留全部原耗散的净额
\[
 N_{\rm hi}(t)=\int_a^t
       [-\langle U_{\rm hi}(v),\pi_4(v)\rangle-D_4(v)/V_4(v)]dv.
 \tag{15}
\]
由 (14)，差额
\[
 E(t):=N_a(t)-N_{\rm hi}(t)
       =-\int_a^t\langle U_{\rm low}(v),\pi_4(v)\rangle dv
 \tag{16}
\]
不仅一致有界，而且有有限极限 \(E_*\)。置
\(\tau=\log((T_*-a)/(T_*-t))\)，则
\[
 \frac{\exp(8N_a(t(\tau))-\tau)}
      {\exp(8N_{\rm hi}(t(\tau))-\tau)}
       \longrightarrow e^{8E_*}\in(0,\infty).
 \tag{17}
\]
故两个正被积函数的零 Cesàro 平均完全等价；由外部定理1.1，在其明确强解类中，
\[
 \boxed{\text{续解}\quad\Longleftrightarrow\quad
 \lim_{S\to\infty}\frac1S
       \int_0^S e^{8N_{\rm hi}(t(\sigma))-\sigma}d\sigma=0.}
 \tag{18}
\]
续解方向依赖该预印本定理，本轮没有独立认证其完整证明。(14)–(17) 是本稿同父约化。严格斜率
\(N_{\rm hi}\le(1/8-\delta)\tau+C\) 仍是一个尚未证明的充分条件，不是 (14) 的结论。

这次剩余源还具备具体的出生更新性质。固定任意 \(b<T_*\)，真实正规前缀给
\[
 M_F(b)=\sup_{a\le s\le b}\|F(s)\|_\infty<\infty .
 \tag{19}
\]
取 \(n_b\) 使 \(K_{n_b}>M_F(b)\)。所有 \(n\ge n_b\) 的高幅源在 \(s\le b\) 上恒为零。因此晚接收中实际保留的源全部出生于 \(s>b\)，仍须满足 (9) 的高幅和近轴条件。这不是把旧标签事后声明为零；是同一真实 \(F(s)\) 与不断增加的固定分层阈值相比较。

换接收块仍不重置源。由固定层标签得，在 \(t_n\) 的读数跳跃为
\[
 G_{\rm hi}(t_n+)-G_{\rm hi}(t_n-)=-g_n(t_n),\qquad n\ge1 .
 \tag{20}
\]
块内保留从 \(a\) 出生的全部超阈历史；跨块仅将一个完整层转入低幅读数。若把这个分段读数当作一个时间方程，(20) 的读数跳跃也必须保留。它不改变真实 NS 物理动力学。令每块高幅标签从零开始，则会漏掉传播的继承项
\(S_b(v,t_n)G_{\rm hi}(t_n+)\)，不是本稿的对象。

没有给出 \(n_b\) 的先验在线上界、抛物量级的出生时间间隙或所有新生源的可和性。分析仍使用候选 \(T_*\) 和完整父历史，不能声称得到在线选择算法。

## 5. 真正的接收伴随与仍未支付的有符号平方

角常数一律在径向测度中省略。写
\[
 \rho_v=\frac{f(v)^4}{r^2V_4(v)}
       =\frac{r^2F(v)^4}{V_4(v)},\qquad
 \int\rho_v\,dm_5=1,\qquad
 \mathcal H=-\partial_zA^{-1},
\]
\[
 p_v(s)=S_b(v,s)^{\dagger_5}\mathcal H^{\dagger_5}\rho_v,\qquad
 \mathcal H^{\dagger_5}=+\partial_zA^{-1}.
 \tag{21}
\]
伴随传播仍含 \(2U\)，不是自由热核；(21) 的归一化不能再乘外部全文献五维球面常数。以 \(w=f\partial_z f\)，定义实际高幅接收
\[
 \Pi_{{\rm hi},t}(s,r,z)=
 \int_s^t\mathbf1_{\{|F(s,r,z)|>K_{n(v)}\}}
                         p_v(s,r,z)\,dv .
 \tag{22}
\]
阈值使用产生源时的 \(F(s,r,z)\)，接收仍是同一 \(v\) 的 \(\pi_4(v)\)。不能把指标移到 \(F(v)\)，不能将它穿过实际传播。

由于 \(K_n\) 单调，每个固定出生点有一个明确的剩余读数截止块。令
\[
 j(s,r,z)=\min\{m\ge0:|F(s,r,z)|\le K_m\},\qquad
 d(s,r,z)=t_{j(s,r,z)} .
 \tag{23}
\]
在不改变 \(p_v(s)\) 的前提下，(22) 正是从 \(s\) 积到
\(\min\{t,d(s,r,z)\}\) 的积分；若上端不超过 \(s\)，取零。截止之后同一源的物理影响没有消失，而是进入 (14) 已支付的低幅读数。这只说明每个固定幅度出生在剩余表示中有有限接收截止，不说明所有接续费用都已支付。

先合计同一实际接收，再交换出生与接收积分；由 (8) 及
\(F F_z\,dm_5=f f_z\,d\mu\)，得
\[
 -\int_a^t\langle U_{\rm hi}(v),\pi_4(v)\rangle dv
       =-2\int_a^t\int w(s)\Pi_{{\rm hi},t}(s)d\mu\,ds .
 \tag{24}
\]
这是文献命题6.5的实际伴随在本出生掩码上的应用，不另设源或接收者。
将原四次耗散恰分成
\[
 D_{4,z}=3\int w^2d\mu,\qquad
 D_{4,\perp}=3\int f^2f_r^2d\mu+\int f^4/r^2d\mu ,
\]
原 \(N_{\rm hi}\) 有精确身份
\[
 \boxed{\begin{split}
 N_{\rm hi}(t)
 ={}&\int_a^t\frac{V_4(s)}3
                 \|\Pi_{{\rm hi},t}(s)\|_{2,\mu}^2ds\\
 &-\int_a^t\frac3{V_4(s)}
       \left\|w(s)+\frac{V_4(s)}3\Pi_{{\rm hi},t}(s)\right\|_{2,\mu}^2ds\\
 &-\int_a^t D_{4,\perp}(s)/V_4(s)\,ds .
 \end{split}} \tag{25}
\]
平方里是**全空间的真实 \(w\)**，没有再乘一个高幅指标。若 \(\Pi=0\)，该区域仍须支付原轴向耗散。三个项不各领取一整份四次黏性费用；不得只把第一项当作净生产。

**固定正规前缀的合法性。** 对 \(a\le s\le v\le t<T_*\)，原强解的正时间平滑给 \(f,F,b,U\) 及所需有限阶导数有界，\(V_4\) 在该紧时间段有正下界。明确地
\[
 \|\rho_v\|_{1,5}=1,\qquad
 \|\rho_v\|_{2,5}^2
 \le \frac{\|f(v)\|_\infty^4\|F(v)\|_\infty^2}
            {V_4(v)^2}\|f(v)\|_{2,\mu}^2<\infty .
 \tag{26}
\]
五维 Fourier 低频的 \(|\xi|^{-2}\) 可积与 Riesz \(L^2\) 界给
\(\mathcal H^\dagger\rho_v\in H^1(dm_5)\)。实际五维伴随在该固定前缀保持 \(H^1\)；四维径向 Hardy
\(\|h\|_{2,\mu}^2\le\|\partial_rh\|_{2,5}^2\)
给 \(\sup_{s,v}\|p_v(s)\|_{2,\mu}<\infty\)。因 (22) 的指标至多一，
\(\int_a^t V_4(s)\|\Pi_{{\rm hi},t}(s)\|_{2,\mu}^2ds<\infty\)。
故这里支付了文献平方身份所需的**每个正规前缀**可积性，没有将它新增为未证的原前件。常数可能随 \(t\uparrow T_*\) 发散，不能把这个合法性核对升级为统一预算。

如果原解不能续解，(18) 意味着存在常数 \(C\) 及同父 \(t_i\uparrow T_*\)，使
\[
 N_{\rm hi}(t_i)\ge\tau(t_i)/8-C.
 \tag{27}
\]
否则指数被积函数趋零就会给零 Cesàro 平均。结合 (19)，在每个固定晚接收起点之后可只用更晚出生的真实高幅源解释这项必要净额，有限早接收部分吸收到常数。它要求 (25) 中实际伴随幅度、相位平方和原径向／轴端耗散的**合计**足够大；不是只要求出现若干高幅点。

## 6. 与并发实际扩散支付作互斥组合

沿用 #385 的原标记，不在幅度切分后重算漂移、外伸或耗散尾量。其
\[
 \alpha_{s,(s+v)/2}
 =\int_s^{(s+v)/2}
       \exp\!\left(-2\int_s^\sigma\|(U(q))_+\|_\infty dq\right)d\sigma,
\]
\[
 \omega_{s,v}(r)=\frac{1-e^{-r^2/(4\alpha)}}r,\quad
 \Theta(s,v)=\varkappa(s)
       \min\!\left(1,\sqrt{\frac{2(v-s)}{T_*-s}}\right)
 \tag{28}
\]
及删除标记
\[
 B_{\rm diff}(s,v,r)
 =\mathbf1_{\{r<R_{n(v)},\ L\omega_{s,v}(r)\le\Theta(s,v)\}},
 \qquad
 \mathcal M=\mathbf1_{\{r<R_{n(v)}\}}-B_{\rm diff}
 \tag{29}
\]
都与 \(z\) 无关。这里的 \(\varkappa(s)\) 是 #385 的权，区别于幅度 \(K_n\)，要求
\[
 e(s)=\int r|G_0(s)|d\mu,\qquad
 \int_a^{T_*}\varkappa(s)e(s)ds<\infty .
 \tag{30}
\]
可直接用其固定正权版本；尾量权版本也保留其原事后范围。

令 \(\chi_{\rm amp}(s,v)=\mathbf1_{\{|F(s)|>K_{n(v)}\}}\)。
由 (9)，原源在每个实际出生—接收对上有**互不重叠的导数分账**
\[
 G_0
 =(1-\chi_{\rm amp})G_0
  +B_{\rm diff}\chi_{\rm amp}G_0
  +\mathcal M\chi_{\rm amp}G_0 .
 \tag{31}
\]
第一份是 (14) 已付的连续帽源。第二份也确实可以沿用 #385：
\[
 B_{\rm diff}\chi_{\rm amp}G_0
   =\partial_z[B_{\rm diff}(F^2-K_{n(v)}^2)_+] .
 \tag{32}
\]
没有把依赖 \(z\) 的幅度指标直接从源导数中拉出。式 (32) 的成立依赖连续超额平方和 \(B_{\rm diff}\) 的 \(z\) 独立性。#385 的实际核绝对界对该源只减小被积函数
\(B_{\rm diff}|\chi_{\rm amp}G_0|\le B_{\rm diff}|G_0|\)，所以该份的绝对累计仍至多为
\[
 C_{\rm diff}
 =\frac{C(2+\log2)}L
                  \int_a^{T_*}\varkappa(s)e(s)ds<\infty .
 \tag{33}
\]
这是对其已说明的实际扩散界的复用，不另把整份旧源加入后再重复领取负耗散。

余下真实标记
\(\mathcal J(s,v,r,z)=\mathcal M(s,v,r)\chi_{\rm amp}(s,v,r,z)\)。
用它定义 \(N_{\rm joint}\)，完整 \(D_4/V_4\) 仍减一次，则
\[
 \sup_{t<T_*}|N_a(t)-N_{\rm joint}(t)|
             \le C_{\rm low}+C_{\rm diff},
 \tag{34}
\]
且差额仍有有限极限。因此 (18) 对 \(N_{\rm joint}\) 完全等价。其实际接收为
\[
 \Pi_{{\rm joint},t}(s)=
       \int_s^t\mathcal M(s,v,r)\chi_{\rm amp}(s,v,r,z)p_v(s)\,dv ,
 \tag{35}
\]
上端仍可按 (23) 的幅度截止缩短。将 (25) 中的 \(\Pi_{\rm hi}\) 全部换成同一个 \(\Pi_{\rm joint}\)，得到 \(N_{\rm joint}\) 的精确平方。近期、旧源和全部真实接收先在这个 \(\Pi\) 中合计，交叉项不丢。
若不能续解，同样有同父正规序列满足 \(N_{\rm joint}(t_i)\ge\tau(t_i)/8-C\)；这仍是子列必要条件，不是全前缀上界。

留存出生必须同时满足
\[
 |F(s,r,z)|>K_{n(v)},\qquad
 \frac{4\alpha_{s,(s+v)/2}\Theta(s,v)}L<r<
             \min\{R_{n(v)},L/\Theta(s,v)\}
 \tag{36}
\]
于 \(\Theta>0\) 处。幅度大、实际扩散存活及源龄几何是联合必要条件，不是任取三个边缘数据即可实现同父净功。本轮没有证明这块剩余集合为空，或其净作用小于原 \(1/8\) 斜率。

## 7. 已有近期吸收怎样接入本联合标记

保持 #388 的真实接收系数、近期时间三角形和时间子集 \(\mathcal Q\) 原样；不在幅度筛选后重算 \(V_4,Z,J,B_\pm\)。
其
\[
 X(s)=\sqrt{3/V_4(s)}\,w(s),\qquad
 Y_{\mathcal Q,t}^{\rm joint}(s)
 =\sqrt{V_4(s)/3}\int_s^t
          \mathbf1_{\mathcal Q}(s,v)\mathcal M(s,v,r)
                 \chi_{\rm amp}(s,v,r,z)p_v(s)\,dv
 \tag{37}
\]
仍满足该文的时间 Schur 界。正确理由是每一对上的
\[
 \|\mathcal M(s,v)\chi_{\rm amp}(s,v)p_v(s)\|_{2,\mu}
                 \le\|p_v(s)\|_{2,\mu},
 \tag{38}
\]
再从其原正时间核作 Minkowski 与 Schur。**不能**从已知的合计
\(\|\int\mathcal M p_v\,dv\|\) 直接推出删源后的合计范数更小；删源可能破坏抵消。

所以 #388 (5) 的行列截断仍给
\(\|Y_{\mathcal Q,t}^{\rm joint}\|\le C\varepsilon\|X\|\)，
其 (6) 的扩展时间测试仍给
\[
 \|Y_{\mathcal Q,t}^{\rm joint}\|^2
       \le C\eta^2[\mathcal D_z(t)+\tau(t)],\qquad
 \mathcal D_z(t)=\int_a^t 3\|w(s)\|_{2,\mu}^2/V_4(s)\,ds .
 \tag{39}
\]
这些是既有近期费用在新标记下的合法保留，不是第二次领取原轴向耗散。

将本联合接收分成同一个 \(Y_o+Y_h+Y_q\)，其中 \(Y_o\) 为旧源、
\(Y_h\) 为未由时间测试支付的近期源，\(Y_q\) 取 (37)，则完整净额仍为
\[
 N_{\rm joint}
 =\underbrace{\|Y_o+Y_h\|^2+
       2\langle Y_o+Y_h,Y_q\rangle
       -\|X+Y_o+Y_h+Y_q\|^2-\mathcal D_\perp}_{\mathcal B_{\rm joint}}
       +\|Y_q\|^2 .
 \tag{40}
\]
近期与旧源的交叉项、原负相位平方和全部径向／角向耗散保持。使用 (39) 上界最后一项时，不能又把另一种压缩吸收费用追加一遍。

## 8. 自审、证据和下一项

| 风险 | 本轮核对与边界 |
| --- | --- |
| 分层质量重复 | 连续帽层并非不交支持；使用的是 \(\sum q_m=F^2\)、\(\sum E_m=D_\angle\)，不是把同一点完整的 \(F^2\) 分别记给多层。 |
| 幅度阈值源 | 不连续硬切会新增一阶界面源；(8) 的连续超额平方只有有界弱导数指标。不能将 #383 的二阶接收界面直接搬到这里。 |
| 同一历史 | 所有 \(g_m\) 都由同一个真实 \(F,b\) 自原 \(a\) 生成；换接收块仅转移读数，不改变 NS、初值或源动力学。 |
| 前缀与旧源 | (13) 处理半个接收块；(20) 保留完整旧状态。固定早期出生在晚接收中退出是阈值超过实际早期幅度的结果，不是先验删史。 |
| 接收与归一化 | (21) 对应同一个 \(\pi_4\)，指标始终放在产生源的位置。物理与五维测度及伴随 \(2U\) 保持；实际平方先合计后展开。 |
| 黏性与相位 | (25) 保留全 \(w\) 及原 \(D_{4,\perp}\) 一次；未将高幅源任意指定符号，也未从大伴随幅度推出净生产。 |
| 尺度与量词 | \(K_n\) 按逆长度平方、\(D_\angle\) 按长度缩放；\(C_{\rm low}\)、\(N\) 和判据无量纲。有限前缀可积不提供统一 \(1/8\) 缺口；不把子列必要条件当成全前缀上界。 |

定向文献核对限于 Shahmurov v1 的定理1.1、源记忆与命题6.5–6.7。外部判据、固定截点和完成平方不是本轮原创主张。Hodge／分块能量继承 #382，扩散存活和旧源费用继承 #385。新增范围是连续幅度层的常数支付、较小的高幅超额源、幅度决定的接收截止及 (31)–(36) 的合法组合；不重报早期出生退出和已有平方身份。没有确认此组合的文献首创性，也没有独立同行评议。#382 的径向互补项与本轮低幅互补项不可当作两个互不相交的新预算；本稿用幅度约化覆盖原径向外区。

[脚本](check.py)与[复算输出](check.json)完成30项命名辅助检查，含148组分层前缀、9组连续／不连续源的弱导数、91组能量前缀、735组幅度截止和120组联合标记，并检验“删源后合计范数未必下降”的反例。有限有理算例只验证代数、分账及读数换代，不是 NS 历史；连续能量／Hodge、伴随与密度论证分别注明范围。没有 NS 数值模拟或新增 Lean 验收。

BRK 初读429；并发 #386 恢复后，并发初始化又出现409。随后顺序回读 state、contract、frontier 成功，三者同头
945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，契约
4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5。
其范围为本地恢复的历史快照与归一化周期瞬时场，五项根义务未单独认证，消费者／payments／verified results 为空；历史验收不自动继承当前有效性，完整原史仍未恢复。相关搜索无文本命中，delta／stagnation 只回读旧步骤的软提示，不能据此评价新四次命题、证明等价或排除路线。本数学任务没有执行恢复操作或新建形式任务。

下一有限任务接 #388，针对 (35)–(36) 内仍有高系数的近期源 \(Y_h\) 与旧源 \(Y_o\)，在共享出生时刻上估计其实际有符号交叉项及合计负相位；按 (40) 检验全前缀 \(1/8\) 缺口或原零 Cesàro 条件。已有近期小系数区域不重做。高幅出生本身不足以产生净压缩；不能又用未付的第一项包络替代原净额。若得到的仍只是高幅点存在或更大的未付范数，应保留这个范围并重新评估路线。

原 \(\Xi\) 中频净额、\(P_c/256+C\)、晚行 \(\le\kappa\)、原对角／相邻项、续解桥与同族 Hall 继续开放。静态三类 minimax、NS-127 形式证书、Gaussian 历史修复及未完成形式组合维持原范围。
