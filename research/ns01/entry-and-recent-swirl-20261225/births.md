# 入口以前的高幅源还能从哪些半径供给

接[生产纪录 (R5)](records.md)。这里的半径是**出生时的轴距**，与[主稿](proof.md)里以接收点为圆心的截断距离不同。结论可以同时用于同一入口、同一接收段上的多次读取。

## 1. 再用一次原时间选择

在[时间稿 §1](windows.md)的筛选中，同时要求每个保留起点的完整 \(J_i\) 内有一点 \(w\) 满足
\[
                \mathfrak M M(w)\le M_R/\rho .
\]
若失败，整个 \(J_i\) 上最大平均的平方积分至少为 \(c/\rho^2\)。用原计数，额外舍去的配对大小至多 \(C\rho^2 Z\)。该步在选高差配对之前做，包含在主稿的删除常数中。以下令 \(t\in V_{ij}\) 是读数时刻，\(q_N\le v\le s\)，记
\[
        d=(s-v)/R^2,\qquad
        R^{-1}\int_v^t M \le C_\rho(1+d)/\kappa .             \tag{B1}
\]
确实，用 \([v,\max(t,w)]\) 取平均即可，右端至多为 \(s+5l_R\)。这是对同一入口前全部时长的估计。

## 2. 结论与一个具体选择

取任意固定 \(\alpha>1/12\) 和 \(0<\eta<1\)。把 (R5) 中的 \(Q_N\) 在 \([q_N,s]\) 内切为
\[
       Q_{\rm out}=\mathbf1_{r'\ge\eta R(1+d)^\alpha}Q_N,\qquad
       Q_{\rm ax}=Q_N-Q_{\rm out}.
\]
记从这两份源生成、演化至 \(t\) 的场为 \(H_{\rm out},H_{\rm ax}\)。分界不依赖 \(z'\)，源仍为 \(\partial_z Q\)。两份都使用全程同一真实漂移。下文证明
\[
 \boxed{\quad
   |\mathcal T H_{\rm out}(t)|
   \le C_{\rho,\alpha}\sqrt{\kappa\mathcal L}\,\eta^{-3}\,M_R/R .
       \quad}                                                   \tag{B2}
\]
取 \(\eta=\kappa^{1/8},\ \alpha=1/8\)，相对上界为 \(C_\rho\kappa^{1/8}\sqrt{\mathcal L}=o(1)\)。故在 (R5) 同一批点
\[
  \boxed{\quad
  \mathcal T H_{\rm ax}(t)\ge c M_R/R,\qquad
  r'<R\big(\kappa(1+(s-v)/R^2)\big)^{1/8}
       \ \text{为留下的出生条件}.
       \quad}                                                   \tag{B3}
\]
例如 \(s-v\le R^2\) 时仅保留 \(r'<(2\kappa)^{1/8}R\)。若 \(r'\ge R/2\) 仍被保留，则 \(s-v>(2^{-8}/\kappa-1)R^2\)。这给出明确的年龄与出生半径限制。尚未证明两个范围中哪一个单独占有固定份额。限制仅针对在本检验中可留下的有符号供给，未对单条扩散路径或逐次绝对贡献作断言。

## 3. 用随时间变宽的轴向权估计源的贡献

以 \(R,R^2\) 作单位，令 \(\tau=(v-s)/R^2,\ \sigma=(t-s)/R^2\le5\rho\kappa\)，空间为 \(x=r'/R,\ y=(z'-z_c)/R\)，\(dm=x\,dx\,dy\)。设 \(b=R u_m\)，记 \(S(\tau_2,\tau_1)\) 为缩放后的无源传播。将 \(H_{\rm out}\) 的出生分为 \(-\tau\in[0,1)\) 和 \(-\tau\in[D,2D)\)，\(D=1,2,4,\ldots\)，全部与真实区间相交。对其中一层令 \(p\) 为 \(R^3\) 倍的场，零入口，按[局部稿 (L1)](local.md) 的方程在整个半平面传播。其 \(J\) 为本层的 \(R^4Q_{\rm out}\)，层外为零。

由[环量上界 (4)](../ns01-maintenance-review-20261225/proof.md)，\(|rf|\le C(1+r)\)。固定 \(R_0>0\) 以外的 \((f/r)^2\) 有界，充分晚时 \(L_N\to\infty\)，因而 \(Q_N\) 在该处为零。在其余区域 \(|J|\le C x^{-4}\)，逐个 \(y,\tau\) 有
\[
         \int_0^\infty J^2 x\,dx
                    \le C\eta^{-6}(1+|\tau|)^{-6\alpha} .
            \tag{B4}
\]
这一步使用了出生时远离轴的截断，积分从 \(\eta(1+|\tau|)^\alpha\) 开始。

令 \(K\) 为充分大的绝对常数，取
\[
 L(\tau)=1+\int_\tau^\sigma\|b(v)\|_\infty dv+K(\sigma-\tau),
 \qquad \psi(\tau,y)=\exp(-(|y|-L(\tau))_+).
\]
此处 \(v\) 是无量纲时间积分变量。由 (B1)，在各出生时刻
\(\int\psi\,dy=2L+2\le C_\rho(1+|\tau|)/\kappa\)。
在 \(|y|>L\) 上 \((\partial_\tau+b\cdot\nabla)\psi\le-K\psi\)，内部导数为零，且 \(|\psi_y|\le\psi\mathbf1_{|y|>L}\)。按 \(dm\) 用 \(p\psi\) 乘方程，真实漂移满足加权无散。扩散交叉项 \(-\int p p_y\psi_y dm\) 和源项 \(-\int J(p_y\psi+p\psi_y)dm\) 用 Young 控制，尾部的 \(p^2\psi\) 由前式吸收。轴迹额外耗散非负。故
\[
       \frac{d}{d\tau}\int\psi p^2dm
              +c\int\psi|\nabla p|^2dm\le C\int\psi J^2dm .
\]
只需 Lipschitz 截断，可取光滑近似。在任一正规前缀，所有分层均为有限个，零入口和源能量有限。由 (B4)，在短层的最终时刻、长层的出生截止时刻分别有
\[
 \int\psi(\sigma)p_{\rm short}(\sigma)^2dm\le C_\rho\eta^{-6}\kappa^{-1},
 \qquad
 \int\psi(-D)p_D(-D)^2dm\le C_\rho\eta^{-6}\kappa^{-1}D^{2-6\alpha}.
 \tag{B5}
\]

## 4. 远期层传播到接收时的进一步衰减

对无源传播，在 \(dm\) 下有
\[
       \|S(\sigma,\tau)h\|_\infty
             \le C(\sigma-\tau)^{-3/2}\|h\|_1 .                \tag{B6}
\]
给出证明以说明常数不依赖漂移。先取非负光滑紧支撑数据。由正性及径向分部积分，质量导数为 \(-2\int h(0,y)dy\le0\)，此处 \(h\) 表示演化中的场。对 \(p\ge2\)
\[
  (\|h\|_p^p)' +4(p-1)p^{-1}\|\nabla h^{p/2}\|_2^2
                      +2\int h(0,y)^pdy=0 .
\]
可在大球截断后取极限，每一正规前缀上漂移有界，紧支撑初值的无源传播有高斯尾。后一点也可在五维用常数倍的
\((1+\theta)^{-5/2}\exp(-|X|^2/(8(1+\theta))+C\theta)\)
比较，\(\theta\) 为经过时间，\(C\) 取决于该前缀的漂移上界，只为保证可积性。

将轴对称函数 \(a\) 视作三维函数，按频率 \(K_1\) 切开 Plancherel 积分有
\(\|a\|_2^2\le C K_1^3\|a\|_1^2+K_1^{-2}\|\nabla a\|_2^2\)，优化得
\(\|a\|_2^{10/3}\le C\|a\|_1^{4/3}\|\nabla a\|_2^2\)。
取 \(a=h^{p/2},\ p=2^j,\ j\ge1\)，在时长 \(\Delta\) 内起点的 \(p/2\) 范数为 \(A\)，以后不增。故 \(Y=\|h\|_p^p\) 满足
\(Y'\le-cY^{5/3}/A^{2p/3}\)，终点 \(p\) 范数至多为
\((C\Delta^{-3/2})^{1/p}A\)。依次用 \(\Delta=2^{-j}(\sigma-\tau)\)，各次所得 \(p\) 范数界也保持至最终时刻。由 \(\sum 2^{-j}=1,\ \sum j2^{-j}<\infty\) 得 (B6)，再由正性和逼近延拓。

在任一接收点所需的 \(|y|\le1\) 内，还有
\[
             S(\sigma,\tau)(1/\psi(\tau))\le3 .
\]
因为 \(1/\psi(\tau,y)\le1+e^{y-L(\tau)}+e^{-y-L(\tau)}\)，右侧作为时变函数是无源方程的上解，\(K\ge1\) 即可。用截断数据并比较后取极限。由正线性算子的 Cauchy–Schwarz 不等式
\[
 |S(\sigma,\tau)h|^2
 \le S(\sigma,\tau)(\psi(\tau)h^2)\, S(\sigma,\tau)(1/\psi(\tau))
 \le C(\sigma-\tau)^{-3/2}\int\psi(\tau) h^2dm .
\]
对长层取 \(\tau=-D,\ h=p_D(-D)\)，由 (B5)
\[
        |p_D(\sigma)|\le C_\rho\eta^{-3}\kappa^{-1/2}D^{1/4-3\alpha}
             \qquad(|y|\le1).
\]
当 \(\alpha>1/12\) 时二进求和收敛。接收差核在缩放后的支撑内 \(x\asymp1,\ |y|\le1\)，一范数有界，二范数至多 \(C\sqrt{\mathcal L}\)。对长层用一范数，短层用 (B5) 和二范数，恢复物理单位乘 \(R^{-2}\)，即得 (B2)。

同一读数还给出
\[
          \int_{q_N}^s\|Q_{\rm ax}\|_{2,\mu}^2 dv\ge c\mathcal Y_R .
\]
用 (B3) 和差核二范数先得到接收时刻的场平方积分下界，再用零入口能量和无源收缩。它缩小了 (R6) 的积分区域，不能与 (R6) 叠加。多个入口仍可能由同一批出生支持。

## 5. 回到整批配对的原取小规则

(B3) 还可用于比高差配对更大的集合。对原保留族 \(\mathcal P_\rho\) 的每个半径档按[纪录稿 (R4)](records.md) 选 \(N\)。若 \(q_N\ge s\)，约定两份出生场均为零。无论先后，由 (R1) 和物理平方收缩，
\[
 \|\mathcal S(t,s)G(s)-H_{\rm ax}(t)-H_{\rm out}(t)\|_{2,\mu}^2
       \le C\varepsilon_N \mathcal Y_R .
\]
这里 \(R\le R_0\)，故 \(\inf_R N(R)\to\infty\)。对差核配对，误差至多为 \(C\sqrt{\varepsilon_N}M_R/R\)。取 (B3) 的指数，再用 (B2)，有
\[
 \left|\mathcal T G^o-\mathcal T H_{\rm ax}\right|
   \le C_\rho\left(\sqrt{\varepsilon_N}
          +\kappa^{1/8}\sqrt{\mathcal L}\right) M_R/R .
\]
每对 \(M_R/R\) 的积分读数至多为 \(C\kappa m_P\)。与[主稿 (7)](proof.md) 及正部的 Lipschitz 界合并，对任意保留子族 \(\mathcal D\subset\mathcal P_\rho\) 一致地有
\[
 \boxed{\quad
  \left|\mathcal I_{\mathcal D}(F-F_{\delta r})-
        \mathcal I_{\mathcal D}\big(\Pi_t(\mathcal T H_{\rm ax})_+\big)\right|=o(B).
       \quad}                                                   \tag{B7}
\]
这条式子仍以原接收点、时间和四次概率读取。正部取在各出生时间、空间与符号合并以后。若回到普通圈平均差，另计 (2) 的曲率误差。若回到未筛选前的整族，另计被删格的原损失。没有从必要的中间环带贡献直接推出总净功下界。
