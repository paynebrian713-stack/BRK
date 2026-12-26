# 慢速涡量端与高速旋流接收点之间的空间代价

接[主稿](proof.md)。以下均在原好配对的实际接收支撑上检验，不把圈平均当作任意一点的速度。所有常数可依原固定外带、覆盖和好配对的常数。

## 1. 两地点的速度确有差距

写 \(X=(r,z)\) 为读取四次权的位置，\(Y=(p,y)\) 为涡量进入 Hodge 核的位置。对原来的 \(V_{ij}\times P\)，[外带稿 (5)](../outer-return-rigidity-20261225/proof.md) 及[环带稿 §1](../intermediate-ring-bound-20261225/proof.md) 已在保留族上同时要求
\[
 (-u^r/r-r^{-2})\Pi_t-\tfrac14|\partial_z W|^2
    \ge (\sigma/8)\kappa M_i^2 m_P/|P|,\qquad
 0<\Pi_t\le C m_P/|P|,\qquad M_i\asymp1/(\kappa R).
\]
因 \(R\le r<2R\)，直接相除得到
\[
                  -\kappa R u^r(t,X)\ge b_0>0.                  \tag{S1}
\]
这一步使用已选配对的逐点结论。仅知两圈速度差大不能推出 (S1)。在[上稿速度筛选](../signed-reuse-20261225/proof.md) 后，相关 \(Y\) 可限于
\(R|u^r(t,Y)|\le M=e^{8H_0}\)。充分晚时 \(\kappa M\le b_0/2\)。

用 \(x=X/R,y'=Y/R\) 的二维坐标，在输出端按边长 \(\delta\) 分不交半开方格 \(Q\)，仅取与 \(1/2<p/R<3\) 相交的格，\(Q^*\) 为同心边长 \(11\delta\) 的方格。差核只读 \(|X-Y|\le4\delta R\)，所以 \(y'\in Q\) 时所有输入都在 \(Q^*\)。在扩大格上半径与 \(R\) 可比。设
\[
 U(x)=\kappa R u^r(t,Rx),\qquad
 d_Q=\int_{Q^*}|\nabla_x U|^2dx
      \le C\kappa^2R\int_{RQ^*}|\nabla_{r,z}u^r|^2d\mu .
                                                                  \tag{S2}
\]
固定 \(R,t\) 扩大格的重叠有界。

## 2. 两个速度集合不能都很大

对边长 \(l\) 的任意方格 \(S\) 和 \(p_0\ge2\) 有
\[
   \|U-U_S\|_{L^{p_0}(S)}
       \le C\sqrt{p_0}\,l^{2/p_0}\|\nabla U\|_{L^2(S)} .          \tag{S3}
\]
这里 \(U_S\) 为平均。沿 \(x\) 至 \(y\) 的线段积分梯度并按 \(y\in S\) 平均。换元 \(z=x+s(y-x)\) 后，积分只涉及 \(s\ge |z-x|/(\sqrt2 l)\)。把 \(|z-x|s^{-3}/l^2\) 在这些 \(s\) 上积分，得到 \(C/|z-x|\) 的上界。在半径 \(\sqrt2 l\) 内，核 \(1/|z|\) 的 \(L^q\) 范数为
\((2\pi(\sqrt2 l)^{2-q}/(2-q))^{1/q}\)，取 \(q=2p_0/(p_0+2)\) 后至多 \(C\sqrt{p_0}l^{2/p_0}\)。卷积不等式给 (S3)。

取 \(S=Q^*\)。均值或高于 \(-3b_0/4\)，或不高于它。故 (S1) 所在输入集和慢速输出集中，至少一侧都与均值相差 \(b_0/4\) 以上。用 (S3) 与幂次 Markov 不等式，\(d_Q\) 足够小时取 \(p_0=c b_0^2/d_Q\) 使幂次底数不超过 \(1/2\)，其余用总面积。两集合面积中较小的一个至多
\[
                             C\delta^2 e^{-c/d_Q}.               \tag{S4}
\]
\(d_Q=0\) 时右边按零理解。


## 3. 小面积怎样限制反射差

记 \(m=m_{t,R,j}\) 为原选择下的实际接收密度，\(g=km\)，\(\tilde g\) 为在慢速输出上读取的 \(g\)。[核公式 (9)–(10)](../exterior-pairing-20261225/phase.md) 给 \(R^3 |k|\le C/|x-y'|\)。放大后 \(d\mu/R^3\) 与普通面积一致可比。对面积 \(m_0\) 的任一集合，\(1/|x-y'|\) 在该集合上的积分至多 \(C\sqrt{m_0}\)，按半径 \(\sqrt{m_0}\) 切分即得。因此限制到这两个速度集合后，核的行列积分中一侧至多 \(C\delta e^{-c/(2d_Q)}\)，另一侧至多 \(C\delta\)。Schur 估计给
\[
       \|\mathbf1_{RQ}\tilde g\|_{2,\mu}
         \le C\delta e^{-c_1/d_Q}\|\mathbf1_{RQ^*}m\|_{2,\mu}.    \tag{S5}
\]
核在积分内改用绝对值时也成立。仅截取更小的接收集时，可使用原 \(m\) 的绝对包络。没有将原核的符号替换为总功的符号。

对 \(d_Q\le d\) 的输出平方求和。用扩大格的有限重叠、\(\sum_{R,j}\int R^2\|m\|_2^2dt\le C\kappa B\) 和[上稿 (R5)–(R6)](../signed-reuse-20261225/reuse.md)，得该部分原有符号功的绝对包络至多
\[
                 C\delta e^{\Lambda-c_1/d}\sqrt{B G_z^W}.        \tag{S6}
\]
先取 \(d_*=c_1/(16H_0)\)。去掉快速输出和 \(d_Q\le d_*\) 的慢速输出，合计 \(o(B)\)，包括整对、单端及用相消公式定义的通过端，最后一项用其对两输入的一阶 Lipschitz 性。余下每个非零输出所在 \(Q\) 都有
\[
        \int_{RQ^*}|\nabla_{r,z}u^r|^2d\mu
                  \ge \frac{c}{\kappa^2 R H_0}.                 \tag{S7}
\]
该下界在一个时刻按一个方格计。不可按经过这个方格的出生数或时刻对数累加。

## 4. 接回原动能耗散，区分临界分量与整个余项

令 \(\mathscr D(t)=\int|\nabla u|^2d\mu\)，
\(R_0e_T=\int_{s_*}^T\mathscr D(t)dt\)，其中 \(s_*\) 是原好配对最早的起点。按[环带稿 §3](../intermediate-ring-bound-20261225/proof.md)，\(e_T\to0\)，没有假设速率。在活跃 \(t,R\) 有 \(\sum_j R^4\|m\|_2^2\le C\)，由 \(m\le C\sqrt V\Pi_t\)、\(f^4\le C/R^4\)、\(\int\Pi_t d\mu=1\) 即得。由 (S2)、(S5) 与 \(e^{-2c_1/d_Q}\le C d_Q\)，
\[
 \sum_j R^4\|\tilde g_{t,R,j}\|_2^2
       \le C\delta^2\min(1,\kappa^2R\mathscr D(t)).
\]
对 \(R\ge r_b'>0\)，同刻至多固定个活跃档，故平方输入合计至多 \(C\delta^2\kappa^2 R_0 e_T/r_b'\)。临界分量在这些档的绝对功至多
\[
         C\delta e^\Lambda B\sqrt{\frac{R_0e_T}{Zr_b'}}+o(B).    \tag{S8}
\]
这里用 \(\kappa/B=(1-\kappa)/Z\)。相比[环带稿 (13)](../intermediate-ring-bound-20261225/proof.md)，此式专用于限额部分，去掉了平方根中的环带对数，但外面有 \(e^\Lambda\)。当 \(\Lambda\) 大，不能据此宣布统一改善。

还有一项不依赖 \(e^{2\Lambda}\) 的分流结论。按[历史稿 (2)–(4)](../outward-source-return-20261225/proof.md)，取原保留极小档，\(P_{\rm tot}=\mathcal I(\Pi_t(Y_{\rm rem})_+)\ge c_\beta B\)。固定选择 \(\mathbf1_{\{Y_{\rm rem}>0\}}\) 后，将所有原路径线性分为 \(E\le K',\ |2L_V|\le\epsilon_T L\) 与补集。这里按每条路径分，不增添另一端的限制。令
\[
             r_c=C_\beta' R_0 e_T(1+\Lambda)/Z .
\]
在 \(R\ge r_c\) 的活跃档，分出有某个 \(d_Q>d^\circ=b/(1+\Lambda)\) 的时刻，\(b>0\) 先取很小。由 (S2)，这些时刻的整个原功至多
\[
 C\sum_{R\ge r_c}\int_{\mathcal J_R}
    \mathbf1_{\{\exists Q:\,d_Q>d^\circ\}}\frac{dt}{\kappa R^2}+o(B)
 \le \frac{C\kappa R_0e_T}{d^\circ r_c}+o(B).
\]
第一步对合成的 \(Y\) 用上游 (2)、[真实圈差 (2)、近期项 (5)](../entry-and-recent-swirl-20261225/proof.md) 得 \(|Y|\le C/(\kappa R^2)\)，再用 \(\mathcal I(\Pi_t|Y-Y_{\rm rem}|)=o(B)\) 返回。这里确实先合成，不能以该上界控制任意路径子集。第二步仍按有限个活跃档去重。选择 \(C_\beta'\) 充分大可使该费用低于 \(c_\beta B/4\)。

其余大档时刻中，仅对限额部分按 (S6) 取 \(d=d^\circ\)，快端另付 \(o(B)\)。预选 \(b\) 充分小，该部分也低于 \(c_\beta B/4\)。于是至少一项成立：

* 在 \(R<r_c\) 的档，**整个原功**至少 \(c_\beta B/4\)。
* 在所余大档低费用时刻，限额部分的**补集**以原有符号贡献至少 \(c_\beta B/4\)。

\(1+\Lambda=o(\mathcal L)\)，故第一项要求的半径比上游 \(C_\beta R_0 e_T\mathcal L/Z\) 再小一个趋零因子。第二项仍可能成立。此处选择 \(d^\circ\) 为保留固定份额，(S7) 用的 \(d_*\) 为取得渐近小量，二者不相加。
