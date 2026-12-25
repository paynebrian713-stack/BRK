# 低相对速率的原四次功，扣完同格反向流还剩多少

2026-12-25，NS-01。基准 [a375b6c](https://github.com/paynebrian713-stack/BRK/commit/a375b6c490f78f44168b760dee1ab81656bfa321)。[判断](README.md) · [时间传递](duration.md) · [光滑数据检验](example.md) · [有限复算](check.py)。解析候选，含对未独立复核的前稿的依赖。

## 1. 原量和问题

全空间、黏性一、无外力，取三维光滑有限能量轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设 \(T_*\) 是有限首次奇异时刻，固定 \(0<a<T_*\)，取非零旋流分支。记
\[
 \begin{gathered}
 f=u^\theta,\quad d\mu=r\,dr\,dz,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\qquad d\pi_t=W^2d\mu,\qquad X(t)=\|\nabla W\|_{2,\mu},\\
 S=\log\frac{T_*-a}{T_*-T},\quad
 \mathcal N(T)=\tfrac14\log(V(T)/V(a)),\quad
 \mathcal G(T)=\int_a^T X^2dt,\qquad B_T=S+\mathcal G(T),\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad
 Z_T=1+\int_a^T M^2dt,\qquad \kappa=B_T/(B_T+Z_T).
 \end{gathered}
\]
沿用[前稿 §1](../joint-compression-action-20261225/proof.md)的同一列必要报告 \(\mathcal N(T)\ge(1/8-o(1))S\)。原四次恒等式参见 [Shahmurov v1 §3](https://arxiv.org/html/2610.24142v1#S3)。在每个晚块 \(I_n=[T_*-h_n,T_*-h_n/4),\ h_n=(T_*-a)4^{-n}\)，按 [#414 §1–3](../paired-production-review-20261214/renewal.md) 读取同一真实子午漂移下从纪录 \(q_n\) 零入口、由高源 \(\partial_z((f/r)^2-L_n)_+\) 生成的 \(g_n^+\)。由 \(U_g=-\partial_z(-\Delta_5)^{-1}g_n^+\)，定义
\[
 v_1=-u^r,\quad v_2=-rU_g,\quad v=\min(v_1,v_2),\qquad
 p=[v-1/r]_+,\quad q=p/r,\quad
 \mathfrak W(E)=\int_a^T\int_{E(t)}q\,d\pi_tdt .
\]
标签在 \(q_n\) 前取零，固定早块按原稿。\(q\) 只取正部。全文中 \(v/r-1/r^2\) 保留负号，不能用 \(q\) 代换。

沿用[时间分段和引理 A、B、C](../joint-compression-action-20261225/variation.md)。在每个子段 \(J\) 上简写 \(M_i=M_{i(J)}\)，\(w=M_i^2(t-b_J)\in(0,c_0]\)，\(b_J\) 是子段左端。固定 \(0<\eta<1/16\)，有
\[
 \#\{J\}+\sum_J M_i^2 |J|\le C_\eta Z_T,\qquad
 \|u(t)\|_\infty\le2M_i,\quad
 R=R_J=(M_i\sqrt\kappa)^{-1},\qquad
 \int_a^T R^{-2}dt\le C_\eta B_T.
 \tag{1}
\]
此处 \(R\) 是随子段改变的物理长度，区别于空间稿固定的近轴柱半径。

取[前稿 (19)–(30)](../joint-compression-action-20261225/pair.md)中经过 (29) 两个条件的原保留集 \(E\)。在其上
\[
 q\ge b/R^2,\quad p\ge b/R,\quad
 \mathfrak a_\eta^{\rm pair}\ge c_\eta\kappa^{3/2}.
\]
常数 \(b>0\) 固定。实际积分 \(\mathfrak a_\eta^{\rm pair}\) 是向过去在同块同标签下，两场点位速度、同一对端点的线积分、旋流及归一化因子均逐时通过前稿 (5)、(19) 的窗口上 \(\int q\,ds\) 的上确界。预先固定 \(K\ge1,\ K>b\)，本稿只拆这一次
\[
 E_{\rm hi}=E\cap\{q>K/R^2\},\qquad
 E_{\rm lo}=E\cap\{q\le K/R^2\}.
\]
在低层令 \(e_r=r/(M_iR^2)=\kappa rM_i\)，则
\[
 r/R\ge b/K,\qquad b e_r\le p/M_i\le K e_r,\qquad e_r\le2/b .
 \tag{2}
\]

## 2. 结论

可以在每个 \(t,r\) 上选互不重叠的轴向区间 \(I\)，各区间都在下述同一个轴向格内。对其中一批保留区间定义实际有符号余额 \(\Delta_I>0\)，公式见 (7)。记 \(\mathfrak D_{\rm lo}=\int_a^T\int_0^\infty\sum_{I\ {\rm 保留}}\Delta_I\,r\,dr\,dt\)。沿上述充分晚的报告有
\[
 \boxed{\quad
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ \ge\ \tfrac7{64}S+\tfrac13\mathcal G(T)+\mathcal L_0(T),
 \qquad 0\le\mathfrak D_{\rm lo}\le\mathfrak W(E_{\rm lo}).
 \quad} \tag{3}
\]
\(\mathcal L_0\) 保留原四向检验及额外径向梯度，定义同前稿 (20)。对每个保留区间还得到以下限制，隐含常数可依固定参数、数据和 \(K\)，不依报告。

* 该区间内必须有固定比例的轴长实际落在低层合格位置。该格内可用于抵消低层的余量若充分大，则此格不能入选，见 (9)–(11)。
* 在其低层合格位置上有更精细的 \(\mathfrak a_\eta^{\rm pair}\ge c_{\eta,K}\kappa^{3/2}r/R\)。特别是 \(r\) 达到 \(1/(\kappa M_i)\) 的固定正比例时，下界为 \(c\kappa\) 量级。
* 若 \(r\ge C_{\eta,K}R\)，同一区间里的原四次权对 \(v/r-1/r^2\) 的读数在一段更早时间上平均至少有 \(c\Delta_I\)。区间和时间权重均有明确规定，见[时间传递 (16)–(19)](duration.md)。若只有 \(r\gtrsim R\)，须保留下述半份角向缺额的区别。

(3) 按选择的分账给出一个上界所必需的低层余额。它不把全部正功都视为净功，也不声称低层一定占有固定比例。不同 \(K\) 的结论不能相加。

## 3. 重新按半径选取轴向格

对固定 \(t,r\)，写 \(\xi=z/r\)。用[空间稿 (6a)–(6b)](../joint-quartic-reception-20261225/proof.md)的四向接触集 \(\mathcal C_0\)、高旋流门 \(\mathcal H\)，记
\[
 B_{\rm ang}=\mathbf1_{\mathcal H}(rv)_+,\quad
 h_0=\mathbf1_{\mathcal C_0}(B_{\rm ang}-1)_+,\quad
 n=\tfrac12(1-B_{\rm ang})_++(rv)_-,\quad g=h_0-n,\qquad
 \alpha=\beta=c=1/4 .
\]
特别有 \(h_0/r^2=\mathbf1_{\mathcal C_0}q\) 以及 \(g\le rv-1/2\)。反向流全部留在 \(n\) 中。由 (6a) 和 \(d\nu=dr\,dz/r\) 得
\[
 \mathcal N(T)+\tfrac38\mathcal G+\mathcal L_0
 =\int_a^T\int\left(gW^2/r^2-\alpha|\partial_z W|^2\right)d\mu\,dt+o(S).
 \tag{4}
\]
原轴向 \(L_2\) 没有再扣。

前稿取 \(\lambda=c_\eta\kappa^{3/2},\ L_0=\lambda^{-1/3}w^{1/4}/M_i\)。本次改用下列物理格长，\(D_0\) 为固定大常数
\[
 L(t,r)=\min\{L_0(t),D_0 R^2/r\}.
 \tag{5}
\]
在此半径用长度 \(L\) 的整套格子，平移一个格长的 \(\theta\) 比例，\(0\le\theta<1\)。只沿轴积分，无 \(r,t\) 方向的分部积分。轴向格记 \(j\)。

在每格内按前稿 (22) 对 \(P'=g+\beta\) 取左右最大增量 \(A_-,A_+\)。令 \(K_j=\{A_-\ge c,\ A_+\ge c\}\)，\(c_*=\min(c,(A_-+A_+)/2)\)，\(y=\min(A_-,c_*)-\min(A_+,c_*)\)。从原式逐格得到
\[
 y=0\text{ 于 }K_j,\quad |y|\le c,\quad
 \partial_\xi y\ge\mathbf1_{K_j^c}(g+\beta),\quad
 C_j=K_j\cap\mathcal C_0\subset\mathcal C_{L_0}.
\]
特别是 \(C_j\) 上[前稿 (19)](../joint-compression-action-20261225/pair.md)的原首达端点都在本格，没有重新选择更远的端点。定义物理单位的两个非负余项
\[
 n_j^*=\frac{\partial_\xi y-g+\mathbf1_{C_j}h_0-y^2/\alpha}{r^2},\qquad
 D_j W=\partial_z W+\frac y{\alpha r}W.
\]
在 \(K_j\) 上 \(n_j^*=n/r^2\) 几乎处处，在其余部分由 \(c^2=\alpha\beta\) 得非负。直接展开，对格内每个区间 \(U\) 有恒等式
\[
 \int_U(g W^2/r^2-\alpha|\partial_z W|^2)dz
 =\int_{U\cap C_j} qW^2dz
 -\int_U(n_j^*W^2+\alpha|D_j W|^2)dz
 +[yW^2/r]_{\partial U}.
 \tag{6}
\]
记方括号为右端减左端。\(D_j W\) 本身是带修正的导数，其平方才是非负余项。

在整个格上，边界项绝对值用两端 \(cW^2/r\) 的和控制。按 \(\theta\) 平均，全部格、半径和时间合计至多
\[
 2c\int_a^T\int (rL)^{-1}d\pi_tdt
 \le 4c\int_a^T X/L_0\,dt
      +2c D_0^{-1}\int_a^T R^{-2}dt .
\]
用了 \(\int r^{-1}d\pi_t\le2X\)。可取一个报告内共用的平移使代价不超过平均上界。第一项就是前稿已有费用。新增第二项按 (1) 可取 \(D_0\) 足够大控制。后文删点的上界均与平移无关。

## 4. 同一小格的真实有符号余额

在 \(E_{\rm lo}\) 内先取
\[
 F=E_{\rm lo}\cap\{ w\ge w_0,\quad l_f\ge\tau_r\},\qquad
 \tau_r=\gamma e_r/M_i^2 .
\]
\(l_f\) 为前稿 (12) 的整窗旋流时长。小常数 \(w_0,\gamma>0\) 的代价见[时间稿 §1](duration.md)，保证 \(\tau_r\le(t-b_J)/2\)。只有 \(F\) 非空的半径才需考虑 \(\tau_r\)。

把每格 \(j\) 等分为 \(\lceil L/(\rho R)\rceil\) 个小格 \(U\)，记 \(\ell=|U|\)，其中 \(0<\rho<1\) 固定。于是 \(\tfrac12\min(L,\rho R)\le\ell\le\rho R\)。只取 \(F\cap C_j\cap U\) 有正轴长的格，以该集合的本质下、上确界为端点，构成 \(I\subset\overline U\)。因 \(K_j\) 在闭格上为闭集，两端均有 \(y=0\)。令
\[
 H_j=C_j\setminus F,\qquad
 m_U=\ell\,\sup_U W(t,r,\cdot)^2,\qquad
 P_I=\int_{I\cap F\cap C_j} q\,dz .
\]
\(H_j\) 包含高层以及未通过低层条件的点。由 (6) 得
\[
 \boxed{\begin{aligned}
 \Delta_I
 &=\int_I\left[(g/r^2-\mathbf1_{H_j}q)W^2-\alpha|\partial_zW|^2\right]dz\\
 &=\int_{I\cap F\cap C_j}qW^2dz
       -\int_I(n_j^*W^2+\alpha|D_j W|^2)dz .
 \end{aligned}}\tag{7}
\]
这一步把已在别处单列的正功从同一区间拿掉。\(K_j^c\) 上的正负部分仍按原有符号合并，有些反向流已与未通过端点检验的正功相抵。不能将 \(n_j^*\) 再换成整格的 \(n/r^2\) 追加扣除。也不宣称从历史上关掉低源以后真实速度会怎样改变。

在格上用 (6)，把各 \(I\) 内的余项精确收进 (7)，其余余项只用非负性。故该格用于 (4) 的上界至多为
\[
 \int_{H_j} qW^2dz+\sum_{I\subset j}[\Delta_I]_+
                  +[yW^2/r]_{\partial j}.
 \tag{8}
\]
每个正负项最多使用一次。这也说明 \(\mathfrak D_{\rm lo}\le\mathfrak W(E_{\rm lo})\)。区间和上确界可用积分测试及连续代表构造，按可数格取和，端点重合只在零测集上产生重复。

只保留
\[
 \Delta_I\ge \sigma m_U/R^2,\qquad m_U>0
 \tag{9}
\]
及[时间稿 §2](duration.md)的读数条件。小常数 \(\sigma>0\) 与报告无关。的确每个 \(U\) 有 \(m_U\le\int_U W^2dz+2\ell\int_U |W\partial_z W|dz\)。故
\[
 \int_a^T\int_0^\infty R^{-2}\sum_U m_U\,r\,drdt
 \le\int_a^T(R^{-2}+2\rho X/R)dt\le C_\eta B_T.
\]
不满足 (9) 的正余额合计至多 \(C_\eta\sigma B_T\)。这是一份小量估计，不能逐点认定这些格的净功非正。

## 5. 同格反向贡献的可检验阈值

令 \(N_I=\int_I n_j^*dz\)。对 \(z,s\in I\)，一阶积分因子及 \(|y|/\alpha\le1\) 给
\[
 |W(z)|\le e^{\ell/r}\left(|W(s)|+\sqrt\ell\,\|D_j W\|_{2,I}\right).
\]
用 \(n_j^*/N_I\) 对 \(s\) 作均方平均，再用带权 Cauchy。所得下界在 \(N_I=0\) 时也成立。代入 (7)，得
\[
 \Delta_I\le
 \left(P_I-\frac{e^{-2\ell/r}N_I}{1+4\ell N_I}\right)
                  \sup_I W^2 .
 \tag{10}
\]
当括号非正，该格不能给 (3) 提供正余额。这里的分母容许密度在负流处变小，同时计入造成这种变化的梯度代价。

对通过 (9) 的格有 \(\sup_I W^2>0\)，于是 \(P_I\ge\sigma\ell/R^2\)，从而
\(|F\cap C_j\cap U|\ge(\sigma/K)\ell\)。更强地，设
\(d_*=\exp(-2\rho K/b)-4K\rho^2\)。因 \(P_I\le K\ell/R^2\)，(2)、(9)、(10) 给
\[
 N_I\le(P_I-\sigma\ell/R^2)/d_* .
\]
在固定 \(\sigma\) 后可取 \(\rho\) 充分小，令 \(d_*\ge1-\sigma/(2K)>0\)。因此
\[
 \boxed{\quad P_I-N_I\ge\tfrac{\sigma}{2}\ell/R^2.\quad} \tag{11}
\]
例如只看常规接收点上的反向流，\(\int_{I\cap K_j}(rv)_-/r^2\,dz\le N_I\)，也必须通过这个限制。由 \(y\) 在 \(I\) 两端为零，\(g\le rv-1/2\) 及 \(y^2/\alpha\le1/4\)，还有
\[
 \int_I\left(v/r-\frac1{4r^2}-\mathbf1_{H_j}q\right)dz
 \ge P_I-N_I .
 \tag{12}
\]
(12) 是未加接收权的辅助条件。加权条件更直接，(7) 第一行给
\[
 \int_I\left(v/r-\frac1{2r^2}\right)W^2dz
 \ge\Delta_I+\int_{I\cap H_j}qW^2dz+\alpha\int_I|\partial_zW|^2dz .
 \tag{13}
\]
若 \(r\ge 2R/\sqrt\sigma\)，再扣半份角向黏性只需 \(m_U/(2r^2)\le\Delta_I/8\)。故在这种半径，即便扣除完整角向黏性，仍有至少 \(7\Delta_I/8\) 及 (13) 的后两项。半径只满足 (2) 时不能这样推。主式 (4) 全程用原四次净功，另一半角向缺额已经进入四向分账。

## 6. 全前缀与代价

从前稿 (24)–(29) 的证明取未取整系数。确切地，原格边界 \(4c\int X/L_0\) 与 \(\mathcal C_{L_0}\setminus E\) 的费用合计至多
\[
 (53S+49\mathcal G)/4096+(\mathcal G+2B_T)/1024+o(B_T).
\]
其中第一项用原两式相减，旧 \(L_2\) 已消去。第二项包括原边界、三种时间失效和 (29) 的删点。因 \(C_j\subset\mathcal C_{L_0}\)，可以直接用这笔上界控制 (8) 中未入 \(E\) 的点及原边界，不把 \(E\) 内被新格排除的点再作损失。新格本身重新证明了 (6)。

依次选常数，让下列各份新增费用各不超过 \(2^{-16}B_T\)，另容许 \(o(B_T)\)。
1. 取 \(D_0\) 大，控制 (5) 新增的边界项。
2. 取 \(w_0\) 小，控制低层段首。
3. 取 \(\sigma\in(0,1)\) 小，控制 (9) 删除的正余额。再取 \(\rho\) 小使 (11) 成立。
4. 取[时间稿](duration.md)的密度误差常数小，再取 \(\gamma\) 小，同时控制 \(l_f<\tau_r\) 及较早密度误差，二者各付一份。
5. 标签的时间平均例外只付 \(o(S)\)。

合计五份 \(2^{-16} B_T\) 小于 \(B_T/4096\)。由 (4)、(8)，沿同一列报告有
\[
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ge (450S+1474\mathcal G)/4096+\mathcal L_0-o(B_T).
\]
两个系数均有严格余量，得 (3)。没有先假设 \(Z_T/B_T\) 有界。所有时空选择都可使用整个报告，没给在线判别规则。

若 \(\mathfrak D_{\rm lo}\ge c_* B_T\)，则由 \(q\le K\kappa M_i^2\) 必有
\[
 \int_a^T M_i^2\pi_t(F(t))dt\ge c_*(B_T+Z_T)/K .
 \tag{14}
\]
每个子段左侧的贡献至多 \(c_0\)，故至少需要常数乘 \(Z_T\) 个不同子段。有同样的计数适用于承担该份额的保留格内低层点。用的是原段内不重叠的时间长度，未证明源或结构已经更换。若 \(\mathfrak D_{\rm lo}=o(B_T)\)，则 (3) 把所需正功转给高层。不能仅凭几何分层断言后一种情形必然发生。
