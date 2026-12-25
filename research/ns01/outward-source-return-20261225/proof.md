# 极小接收环上近轴出生的时间、半径和合计作用

2026-12-25 · NS-01 · [基准 4f3eab5](https://github.com/paynebrian713-stack/BRK/commit/4f3eab5355d01f0d43d28dabeecc7a82e8e15da8) · [概要](README.md) · [截断历史](history.md) · [合并与输运](transfer.md) · [按半径检验](radius.md) · [复算](check.py)

本稿为 AI 探索性解析候选，连同上游引理待独立复核。目标是合并同一批出生的接收，检验其有符号贡献能否用原四次耗散控制。下文 \(v\) 是出生时刻，\(s\) 是上稿的共同入口，\(t\) 是实际接收时刻。

## 1. 同一批极小半径上的接收

取全空间、黏性一、无外力、有限能量、轴对称有旋流的光滑不可压 NS 强解，初值无散属 \(H^k,\ k\ge3\)。假定有有限首次奇异时刻 \(T_*\)，取 \(0<a<T<T_*\)。沿[上稿 §1](../entry-and-recent-swirl-20261225/proof.md) 同一报告列，记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad U=u^r/r,\quad
 G=\omega^\theta/r,\quad f=u^\theta,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad\Pi_t=W^2,\qquad
 S=\log\frac{T_*-a}{T_*-T},\\
 \mathcal N=\tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\qquad
 G_z^W=\int_a^T\|\partial_z W\|_2^2dt,\quad
 B=S+\int_a^T\|\nabla W\|_2^2dt,\quad G_z^W\le B,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad Z=1+\int_a^T M^2 dt,\qquad
 \kappa=B/(B+Z)\to0,\quad \mathcal L=\log(e/\kappa).
 \end{gathered}
\]
上稿的两个额外要求仍在。固定外带 \(a_1\le\kappa rM_i\le a_2\) 单独承担至少 \(d_0B\) 的低层余额。移去 \(\delta r\) 内的当下高源标签导致至少 \(\beta B\) 的原损失，\(\beta>0\) 固定，\(\delta\) 充分小。未证明首次奇异能推出这些要求。

取[上稿 (3)–(9)](../entry-and-recent-swirl-20261225/proof.md) 通过全部筛选、满足
\(r<r_b=C_\beta R_0 e_T\mathcal L/Z\) 的配对，记作 \(\mathcal P_*\)，其中 \(R_0\) 固定、\(e_T\to0\)。对任一子族 \(\mathcal D\subset\mathcal P_*\) 沿用原权
\[
 \mathcal I_{\mathcal D}(H)=
 \sum_Q\int r\,dr\,\frac{dz_-dz_+}{|P|^2}
  \sum_{(i,j)}\mathbf1_{\mathcal D}
             \int_{V_{ij}}\int_P H\,dzdt .
\]
\(P=[z_-,z_+]\)，\(V_{ij}\) 是两次访问连同中间原段的完整区间。各配对在同一物理点的总覆盖权有一致常数上界。按 \(R=2^{-k}R_0,\ R\le r<2R\) 分档，\(M_R=1/(\kappa R)\)。在 \(V_{ij}\) 的各原段 \(J_l\) 上有 \(M_l\asymp M_R\)，每对长度至多 \(C/M_R^2\)，每对读出 \(M_R/R\) 乘概率的积分至多为 \(C\kappa m_P\)，\(m_P=\int_P\min_{t\in Q}\Pi_t dz\)。按此 \(m_P\) 加权计数至多 \(CZ\)。同一时间至多固定个数的半径档可读，因该时刻所在原段的 \(M_l\) 已经固定。

沿用 \(h_0=r\sqrt\kappa/\mathcal L,\ h_2=\delta r,\ \mathcal T=N_{h_0}-N_{h_2}\) 的[当下 Hodge 差核](../intermediate-ring-bound-20261225/ring.md)。\(F=(-U-r^{-2})\Pi_t-|\partial_z W|^2/4\)，\(F_h\) 将 \(-U\) 换成 \(\min(-U,-U_g+N_h[g_n])\)，\(g_n\) 是原标签。记
\[
        L(\mathcal D)=\mathcal I_{\mathcal D}(F-F_{h_2}).
\]
原取小和两边指定耗散都不动。上稿给出 \(L(\mathcal P_*)\ge c_\beta B\)，且对任意子族一致地
\[
       L(\mathcal D)=\mathcal I_{\mathcal D}
        \left(\Pi_t(\mathcal T \mathcal S(t,s)G(s))_+\right)+o(B).
        \tag{1}
\]
\(\mathcal S\) 为真实子午漂移下的无源 \(G\) 演化。入口 \(s\) 在同一时间格和半径档共用，\(2\rho\kappa R^2\le t-s\le5\rho\kappa R^2\)，\(\rho>0\) 小而固定。记
\[
 Q_N(v,r',z')=((f/r')^2-L_N)_+,\qquad
 \mathcal Y_R=(\kappa^2 R^3\mathcal L)^{-1}.
\]
按[生产纪录 (R1)–(R5)](../entry-and-recent-swirl-20261225/records.md)，第 \(N=N(R)\) 个真实高幅标签从 \(q_N\) 零入口演化，\(N\to\infty\) 一致，且
\[
  \sup_{a\le v<T_*}\|G(v)-g_N(v)\|_{2,\mu}^2
         \le C\varepsilon_N\mathcal Y_R,\qquad
     \varepsilon_N\to0,\quad
  g_N(v)=\int_{q_N}^v\mathcal S(v,w)\partial_zQ_N(w)dw .
\]
在 \(q_N\) 之前标签补零，所有空区间积分按零处理。故 (1) 可将 \(G(s)\) 换为 \(g_N(s)\)，由物理平方收缩和差核二范数得到 \(C\sqrt{\varepsilon_N} M_R/R\) 的逐点误差。

## 2. 先缩短历史，再检验出生与输运

对同一入口格，按[历史稿 (H1)–(H7)](history.md) 取共同的非降权 \(\psi(v)\in[0,1]\)。它只在格起点前约 \(D R^2\) 至 \(2DR^2\) 的时间内从零变到一，\(D=\mathcal L^3\)。令 \(\eta=\kappa^{1/3}\mathcal L\)，定义
\[
    Y(t,r,z)=\mathcal T\int_{q_N}^s\psi(v)
     \mathcal S(t,v)\partial_z\big(\mathbf1_{r'<\eta R}Q_N(v)\big)\,dv .
\]
该读数仍依配对的格与半径档。只有满足
\[
   2\rho\kappa R^2\le t-v\le3\mathcal L^3R^2,\quad
        q_N\le v\le s,\quad r'<\kappa^{1/3}\mathcal L R
\]
的出生才可能留下。对每个保留读数，
\[
   \left|\mathcal T\mathcal S(t,s)G(s)-Y\right|
     \le C_\rho\left(\sqrt{\varepsilon_N}+\mathcal L^{-1}\right)
                       M_R/R .                                    \tag{2}
\]
因而 \(L(\mathcal D)=\mathcal I_{\mathcal D}(\Pi_t Y_+)+o(B)\)。这里 \(o(B)\) 对 \(\mathcal D\) 一致。特别地，上次高差回访中同一批点仍要求 \(Y\ge c M_R/R\)。这是对合成场的结论。之后的路径估计控制全体读数的加权误差，范围有所不同。

## 3. 出生之后什么样的路径还可能重要

用[合并稿 (T2)](transfer.md) 的三维真实漂移扩散。一次出生从 \((v,r',z')\) 出发，在 \(t\) 到达 Hodge 核积分点 \(X_t\)，其半径 \(R_t\) 与实际接收半径 \(r\) 相差至多 \(2\delta r\)。令
\[
 \begin{gathered}
 I=\int_v^t U(w,X_w)dw,\qquad Q_d=\int_v^t R_w^{-2}dw,
 \qquad E_+=\int_v^t (u^r(w,X_w))_+^2dw,\\
 \ell=\log(R_t/r'),\qquad L_V=\tfrac12\log(V(v)/V(t)),\qquad
 L_0=\tfrac12\log(1/\kappa),\qquad H_*=L_0-\log\mathcal L .
 \end{gathered}
\]
\(I\) 带符号，向外为正。\(Q_d\) 是沿径向的扩散时钟。\(E_+\) 使用一条扩散路径沿途的真实速度平方，和动能耗散 \(\int\|\nabla u\|_2^2dt\) 不同。

从 \(Y\) 中仅保留同时满足下列四行的路径，仍按原来的正负号合成 \(Y_{\rm rem}\)。
\[
 \begin{split}
 I-(1-\mathcal L^{-1})Q_d+L_V &> L_0-2\log\mathcal L,\\
 I-Q_d+2\log(1+Q_d)+L_V &> H_*,\\
 \ell+\tfrac52\log(1+Q_d)-\frac{(I-\ell-2Q_d)^2}{4(1+Q_d)}+L_V &> H_*,\\
 \ell-2\log(1+\ell)+L_V &> L_0 .
 \end{split}                                                       \tag{3}
\]
由[合并稿 (T1)–(T6)](transfer.md)、[半径稿 (R1)–(R4)](radius.md)，以
\(e_\kappa=\sqrt{\log(e+\mathcal L)/\mathcal L}\) 记，
\[
 \boxed{\quad
    \mathcal I_{\mathcal D}(\Pi_t |Y-Y_{\rm rem}|)
     \le C\delta e_\kappa\sqrt{B G_z^W},\qquad
    L(\mathcal D)=
      \mathcal I_{\mathcal D}\big(\Pi_t (Y_{\rm rem})_+\big)+o(B).
      \quad}                                                       \tag{4}
\]
两稿都允许进一步加任意路径筛选，因此四类按首次失败分开计算。原正部只在合成之后取。若只看普通圈平均差，要保留[上稿 (2)](../entry-and-recent-swirl-20261225/proof.md) 相应的 \(O(\delta B)\) 曲率误差。若回到筛选前，另有被删格的原损失。

取 \(\mathcal D=\mathcal P_*\)，(4) 右侧的正部合计至少为 \(c'_\beta B\)。对任意固定 \(\lambda>0\)，被删路径对原轴向梯度的比较还可写成
\[
    C\delta e_\kappa\sqrt{B G_z^W}
       \le\lambda G_z^W+C_\lambda\delta^2 e_\kappa^2 B .
\]
因 \(G_z^W\le B\)，直接用 (4) 已经是 \(o(B)\)。这个 Young 形式只展示相容的量级，主证明未向原四次恒等式再收一份轴向费用。若将 \(F\) 与 \(F_{h_2}\) 都算作正功再加上 (4)，会重复使用同一差额。

## 4. 反复回访和实际向外速度

上稿 (9)–(10) 建立至少 \(c Z\) 大小的高差配对，每对中选出的点集有 \(c/M_R^2\) 的时间长度及相应 \(c|P|\) 的轴长，并满足 \(\Pi_t\ge c m_P/|P|\)。在这些点上 (2) 给 \(Y\ge c_1M_R/R\)。若某对中 \(|Y-Y_{\rm rem}|>c_1 M_R/(2R)\) 的部分占该点集至少一半时空面积，则该对的误差积分至少是 \(c_2\kappa m_P\)。由 (4) 这些对的加权计数至多 \(o(Z)\)。再舍去每个原重复组中坏对超过一半的整组，仍余至少 \(c_3Z\) 大小，且每组保留至少 \(c_4/(\sqrt\kappa\mathcal L)\) 个不交配对。每对仍有固定比例的时空面积满足
\[
      Y_{\rm rem}\ge c_1 M_R/(2R),\qquad
      \Pi_t\ge c m_P/|P| .
\]
这里保持了同组、同半径、同轴段、同入口。没有要求每次命中相同轴位置，也没有证明每次需要独立的出生。

由 \(I\le\sqrt{Q_d E_+}\)，对 \(a_0=1-\mathcal L^{-1}\)，
\(I-a_0Q_d\le E_+/(4a_0)\)。故每条留下的路径还必须满足
\[
 \boxed{\quad
     \frac{E_+}{2a_0}+\log\frac{V(v)}{V(t)}
                    >\log(1/\kappa)-4\log\mathcal L,\qquad
     \frac{r'}{R_t}<\frac{\sqrt{\kappa V(v)/V(t)}}{(1+\ell)^2}.
       \quad}                                                      \tag{5}
\]
第二个不等式用 (3) 最后一行。若对某固定 \(0\le\gamma<1\) 有 \(V(v)/V(t)\le C\kappa^{-\gamma}\)，则在这些路径上
\[
     E_+\ge[2(1-\gamma)-o(1)]\log(1/\kappa),\qquad
     r'/R\le C' \kappa^{(1-\gamma)/2}/\mathcal L^2 .
\]
用了 (2) 的出生限制给 \(\ell\ge c\mathcal L\)。特别地，四次量可比时，单靠扩散而向外速度平方积分有界的路径已无法承担这笔差额。若 \(E_+\) 有界，反而必须有
\(V(v)/V(t)\ge c/(\kappa\mathcal L^4)\)。这个放大来自原有归一化，不能省略。所有路径只在真实漂移扩散的表示中出现，不声称确定性质点也遵守同一指标。

## 5. 余项和停止位置

令 \(\mathcal D=\mathcal P_*\)，在每个接收处采用 \(Y_{\rm rem}>0\) 的指标，和 (3) 的路径标记合在一起记作 \(h_*\)。由 (4) 和[合并稿 (T2)–(T3)](transfer.md)
\[
       \int_a^T\!\!\int \partial_z W\,A_{h_*}\,d\mu dv
            \ge c_\beta' B,\qquad
       \|A_{h_*}\|_{L^2(dv\,d\mu)}^2\ge c_\beta'' B .              \tag{6}
\]
第二条仅为必要条件，平方中有全部交叉项。它没有把各次路径的 \(E_+\) 累加成原梯度耗散。对于多次使用同一批出生的情形，(6) 左边才是需要检验的有符号量。

下一项可先按 \(V(v)/V(t)\ge\kappa^{-1/2}\) 与其余路径分开。前者要求真实四次量在短历史内显著下降，应检验下降后的接收质量与再压缩，注意同一次下降可被多个接收读取。后者必须在 (5) 中实际产生对数级向外速度平方积分，检验是否能在同一高旋流出生权上达到 (6) 的符号和大小。若只能重新计数路径或重复收费，则不据此认定全前缀斜率改善。尚无能排除两项共同承担 \(c B\) 的估计。

## 6. 若向外速度的代价刚够，路径须接近什么情形

令 \(L=\log(1/\kappa)\)。考察任意一列通过 (3) 的路径，并且
\[
        \log(V(v)/V(t))=\gamma L+o(L),\qquad
        E_+\le 2(1-\gamma)L+o(L),\qquad \gamma<1
\]
其中 \(\gamma\) 固定。由 (5) 速度平方的上界必须渐近取等。令
\(dq=dw/R_w^2,\ A(w)=R_w u^r(w,X_w)\)，则有
\[
 \begin{gathered}
     Q_d=\big((1-\gamma)/2+o(1)\big)L,\quad
     I=(1-\gamma+o(1))L,\quad \ell=(1-\gamma+o(1))L,\\
     \frac1{Q_d}\int_v^t\big[(A_+-2)^2+A_-\big]\,dq\longrightarrow0,
       \qquad r'/R_t=\kappa^{1-\gamma+o(1)} .
 \end{gathered}                                                     \tag{7}
\]
其中 \(A_-=\max(-A,0)\)。特别地，四次量比没有幂级变化时，临界代价下出生半径比的指数收紧到一。这里没有对负向速度平方给出同样的收敛。

**证明。** 由 (3) 第一行和 \(I\le\sqrt{Q_d E_+}\)，先有 \(Q_d=O(L)\)。用恒等式
\[
 \begin{split}
    D_A&=\tfrac14E_+-(I-Q_d)
       =\int_v^t\big[(A_+-2)^2/4+A_-\big]dq,\\
 \ell-\frac{(I-\ell-2Q_d)^2}{4(1+Q_d)}
       &=I-Q_d+1-\frac{(I-\ell+2)^2}{4(1+Q_d)} .
 \end{split}
\]
由 (3) 第三行，
\[
   D_A+\frac{(I-\ell+2)^2}{4(1+Q_d)}
   < E_+/4+L_V-L_0+\log\mathcal L+1+\tfrac52\log(1+Q_d)=o(L).
\]
两项非负，所以 \(I-\ell=o(L)\)。另由 \(D_A=o(L)\) 及 Cauchy–Schwarz 有 \(I=2Q_d+o(L)\)。与 \(I-Q_d=E_+/4-o(L)\) 合并得 (7)。

**检验界限。** 取 \(\gamma=0\)，仅看标量条件，令 \(R_t=R,\ r'=\kappa R\)，半径按照 \(\dot r=2/r\) 从 \(r'\) 走到 \(R\)。这时 \(t-v=(1-\kappa^2)R^2/4,\ Q_d=L/2,\ I=\ell=L,\ E_+=2L\)，四次量比取一。它满足 (3) 全部四行及 (2) 所列的年龄和半径范围，说明单靠这组不等式无法把系数二提高一个固定正数。这是几何标量检验，没有构造真实 NS 漂移、带正概率的扩散事件、生产纪录或同号接收。更早的 [#419](../cross-record-xi/quartic-low-birth-radial-clock-20261217/README.md) 已讨论过长扩散时钟下的临界平均值二。本节给出本分支的代价接近下界时，时钟、出生半径和正向均方偏差的联合限制。
