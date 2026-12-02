# 轴向导数的真实交换项与终端导数的对数支付

2026-12-02（Asia/Shanghai），NS-01。解析基准：a045098843ddf4d0faf22b6c45a1f694cd46db68；整合基准：06499a270b2b0b8624b06cce194d1820a8708a85。

本稿继续[全空间接收档物理支付](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)尚欠的 \(\mathcal C_{\rm rem}\le P_c/192+C\)。将源的轴向导数转移到同一读取核后，精确保留一个真实应变交换项；另一项有统一对数界，可在按实际源长度定义的时间对子集付到 \(P_c/384\)。交换项在该子集上也完整保留，未宣称对应整份原功已付。另给真实正规 NS 历史上的双符号交换项见证。完整剩余估计仍开放。

## 1. 同一原查询及已付范围

保持三维全空间、黏性一、无外力、有限能量、环量有界、严格轴对称强父解及所有正规前缀 \(0<a\le T<T_*<\infty\)。沿用实际子午速度 \(b\)、\(F=u^\theta/r\)、\(G_0=\partial_zF^2\)、\(d\bar x=dx/(2\pi)=r\,dr\,dz\)，以及
\[
 L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\quad
 L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz},\quad
 D_c(s)=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz,\quad P_c=\int_a^T D_c.
\tag{A.1}
\]
原 \(m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\}\)、\(M_j=2^jm(a)\)、峰值档 \(\mathcal I_j\)、固定 \(J\ge1\)、阈值 \(\ell\ge k>0\)、固定 \(\sigma,\rho,\varepsilon\) 及原长滞后、耗散龄和滚动峰值时间门均不变。终端为 \(\phi_t=wH_k(t)\)，\(H_k=(F^2-k^2)_+\)，\(0\le w\le1\)，包括原全空间 \(w=1\)。

令 \(\lambda_t(s)\) 为此前截于 \(s>\sigma\) 的原时间门。固定接收时刻 \(t\)，仍用原截点 \(\tau(t)\)，并记
\[
 h(t)=t-\tau(t),\quad d=t-s,\quad
 q[\phi]=r[-\partial_z(-\Delta_3)^{-1}(\phi e_\theta)]^\theta,\quad
 p_t(v)=T_{v,\tau(t)}e^{h(t)L_{-1}}q[\phi_t],\quad v\le\tau(t).
\tag{A.2}
\]
这里 \(T_{v,u}=S_b(u,v)^*\) 是同一个实际 \(b\) 的物理测度对偶，\(S_b\) 为 \(L_5-b\cdot\nabla\) 传播。出生集合非空时 \(s<\tau(t)\)，且 \(0<h(t)\le d/2\)。空门或零终端贡献为零。截点后的自由热段仅是原查询的读取方式，不是新的 NS 父历史。

沿用前稿实际接收量
\[
 N(t)=\int r\phi_t\,d\bar x,\quad
 B_n=\int_{\mathcal I_n}N(t)dt,\quad
 Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)dv,\quad V_n(t)=\sqrt{B_nQ_n(t)}.
\tag{A.3}
\]
\(\sum B_n<\infty\)，并且 \(\int_{\mathcal I_n,Q_n>0}N/V_n\le2\)。这些完整档质量仍使用同父离线历史。前稿已经固定 \(A_{\rm rec}\)，付掉 \(d\ge A_{\rm rec}2^gV_n(t)\) 上的 \(\mathcal C_{\rm paid}\)，其中 \(s\in\mathcal I_j,t\in\mathcal I_n,g=n-j\ge J\)，其绝对费用至多 \(P_c/192\)。本轮严格只在原补集
\[
 \eta_t(s)=\lambda_t(s)\mathbf1_{d<A_{\rm rec}2^gV_n(t)}
\]
上工作。已有精确关系
\[
 \mathcal C_{\rm rem}(a,T)=\int_a^T\int_a^t
       \eta_t(s)\langle\partial_zF(s)^2,p_t(s)\rangle_3\,ds\,dt,
\quad W_{\rm long}^{\ell,w}=\mathcal C_{\rm paid}+\mathcal C_{\rm rem}
                          +\mathcal R_{\rm end}+O_\sigma(1).
\tag{A.4}
\]
此前一次低源修正、固定早期源费用和已付 \(P_c/96\) 终点层不重领。

## 2. 导数与实际传播的精确交换公式

固定 \(t\)，令 \(p_\tau=e^{h(t)L_{-1}}q[\phi_t]\)。在 \(v<\tau(t)\)，
\[
 -\partial_vp_t=(L_{-1}+b(v)\cdot\nabla)p_t.
\]
因为 \(\partial_z\) 与 \(L_{-1}\) 交换，\(w_t=\partial_zp_t\) 满足
\[
 -\partial_vw_t=(L_{-1}+b\cdot\nabla)w_t
                 +(\partial_zb)\cdot\nabla p_t.
\]
因此
\[
 \boxed{\partial_zp_t(s)=T_{s,\tau}\partial_zp_\tau
       +\int_s^\tau T_{s,v}[(\partial_zb(v))\cdot\nabla p_t(v)]\,dv.}
\tag{A.5}
\]
交换项的符号为正。\(\partial_zb\) 是完整真实父场的导数，不能以当前源门关闭为由删除。先在截轴零迹域证明，轴向微分不改变该边界；再用真实轴正则及势的物理范数近似取极限。每个正规前缀上，\(h(t)>0\) 的热段先平滑原阈值终端，各线性时间迹和配对合法。

定义
\[
 \begin{split}
 \mathcal P_\eta&=-\int_a^T\int_a^t
   \eta_t(s)\langle F(s)^2,T_{s,\tau(t)}\partial_zp_\tau\rangle_3\,ds\,dt,\\
 Z_{\eta,t}(v)&=\int_a^v S_b(v,s)\eta_t(s)F(s)^2\,ds,\qquad a\le v\le\tau(t),\\
 \mathcal S_\eta&=-\int_a^T\int_a^{\tau(t)}
   \langle Z_{\eta,t}(v),(\partial_zb(v))\cdot\nabla p_t(v)\rangle_3\,dv\,dt.
 \end{split}
\tag{A.6}
\]
于是由源轴向分部积分与同父 Fubini，
\[
 \boxed{\mathcal C_{\rm rem}=\mathcal P_\eta+\mathcal S_\eta.}
\tag{A.7}
\]
\(Z_{\eta,t}\ge0\)，是同父 \(F^2\) 的线性占用量，不是 \(\Omega_b\)、独立 NS 解或已获能量支付的速度标签。时间门对空间为常数，故这里没有对门取空间导数，也没有出生空间界面项。

固定正规 \(T<T_*\) 时，\(rZ_{\eta,t}e_\theta\) 满足系数有界的线性旋向涡量方程，其零初始力为 \(\eta_t(s)rF^2e_\theta\)，故 \(\sup_{t,v\le T}\|rZ_{\eta,t}(v)\|_\infty<\infty\)。结合下文 (A.19) 与实际物理耗散，交换积分在该前缀绝对可积。原源配对由前稿的 \(N(t)/(t-s)\) 界及原出生间隙控制，(A.5) 的终端导数配对随之合法。这些前缀界可依赖 \(T\)，不预先使用所求统一 \(P_c\) 小份额。

## 3. 输运后的终端导数有统一对数界

记 \(V_h^0=-e^{h\Delta_3}\mathbb P(\phi_te_r)\)。由纯旋向势恢复，
\[
 \partial_z e^{hL_{-1}}q[\phi_t]=-r(V_h^0)^r.
\tag{A.8}
\]
因而[径向加权热界](weighted-heat-endpoint-and-old-source-payment-20261202.md)在 \(1<p\le3/2\) 给
\[
 \|\partial_zp_\tau\|_p
 \le C(p-1)^{-1/p}h^{-\frac32(1-1/p)}N(t).
\tag{A.9}
\]
同父标量 Nash 界及插值给 \(\|T_{s,\tau}\|_{p\to\infty}\le C(\tau-s)^{-3/(2p)}\)，常数在此指数区间一致。因为 \(\tau-s=d-h\ge d/2\)，令 \(R=d/h\ge2\)、\(L=2+\log R\)，取 \(p=1+L^{-1}\)。此时 \(1<p<3/2\)，\((p-1)^{-1/p}\le L\)，并且
\[
 R^{\frac32(1-1/p)}
 =\exp\!\left(\frac{3\log R}{2(3+\log R)}\right)\le e^{3/2}.
\]
结合两界得到
\[
 \boxed{\|T_{s,\tau(t)}\partial_zp_\tau\|_\infty
 \le C_z\frac{N(t)}{(t-s)^{3/2}}
              \left[1+\log\frac{t-s}{h(t)}\right].}
\tag{A.10}
\]
没有使用失败的强 \(L^1\) 热速度端点，也没有声明 \(\partial_zT=T\partial_z\)；本界只估计 (A.5) 的第一项。其对数是本证明允许指数趋近一所得的上界，未证明在原 NS 类上具有最佳常数或锐性。

## 4. 实际源长度与一类新增可付分量

定义实际物理源密度和有效长度
\[
 A_F(s)=\|F(s)\|_{L^2_3}^2=\int rF(s)^2\,dr\,dz,
 \qquad R_F(s)=A_F(s)/D_c(s)\quad(D_c(s)>0).
\tag{A.11}
\]
\(D_c=0\) 时 \(F=A_F=0\)，取 \(R_F=0\)。\(\int A_F\le D(a,T_*)\) 为原物理预算。Hölder 还给无需附加假设的长度界
\[
 A_F(s)\le\left(\int F^2\,dr\,dz\right)^{2/3}
                \left(\int r^3F^2\,dr\,dz\right)^{1/3}
 \le2D_c(s)^{2/3}E_0^{1/3},\qquad
 R_F(s)\le2(E_0/D_c(s))^{1/3}.
\tag{A.12}
\]
它来自实际 \(\|u^\theta(s)\|_2^2\le2E_0\)，不是统一能量族假设。

设 \(L_h(s,t)=1+\log(d/h(t))\)。由 (A.10)，\(\mathcal P_\eta\) 的逐时间对绝对读数至多
\[
 C_z D_c(s)R_F(s)N(t)d^{-3/2}L_h(s,t).
\tag{A.13}
\]
在原 \(\eta\) 内，取一次固定的新分割参数 \(A_{\rm ax}>0\)，定义
\[
 \mathcal E_{\rm ax}=\{d^{3/2}\ge A_{\rm ax}2^gR_F(s)V_n(t)L_h(s,t)\}.
\tag{A.14}
\]
这不是原目标的新增前件，而是对 (A.6) 第一项的精确切分。零源或零接收质量按零读数处理。记 \(\mathcal P_{\eta,\rm good}\) 和 \(\mathcal P_{\eta,\rm bad}\) 为其两部分，则
\[
 \boxed{\ |\mathcal P_{\eta,\rm good}(a,T)|
 \le\frac{4C_z}{A_{\rm ax}}2^{-J}P_c(a,T),\qquad T<T_* .\ }
\tag{A.15}
\]
同一个界控制时间、空间皆先取绝对值的积分。证明固定 \(s\in\mathcal I_j\)，用 (A.14) 将 (A.13) 限制到 \((C_z/A_{\rm ax})2^{-g}D_c(s)N(t)/V_n(t)\)，对每个未来档用 \(\int N/V_n\le2\)，再取 \(\sum_{g\ge J}2^{-g}=2^{1-J}\)。所有未来读取权先合并，再支付同一源耗散元。

固定 \(A_{\rm ax}\ge1536C_z2^{-J}\)，可预留 \(P_c/384\)。新门与旧接收质量门不同：它额外读取真实源长度相对扩散长度的比值 \(R_F(s)L_h/\sqrt d\)。源长度足够小时，(A.14) 可以在旧时间补集内部成立。此处并未证明该门覆盖全部原时间对，更未据此支付这些时间对上的交换项。

## 5. 必须一起保留的剩余项

本轮精确交回
\[
 \mathcal C_{\rm rem}=\mathcal P_{\eta,\rm good}
                    +\mathcal P_{\eta,\rm bad}+\mathcal S_\eta,
 \qquad
 \boxed{\mathcal P_{\eta,\rm bad}(a,T)+\mathcal S_\eta(a,T)
                      \le P_c(a,T)/384+C.}
\tag{A.16}
\]
后一个验收式仍未证明。尤其 \(\mathcal S_\eta\) 在整个旧 \(\eta\) 上保留，包括 \(\mathcal E_{\rm ax}\)；不能把 \(\mathcal E_{\rm ax}\) 称为整份原截点功已付的时间对。可能存在的 \(\mathcal P_{\eta,\rm bad}\) 与 \(\mathcal S_\eta\) 符号抵消也保留。

连同此前原短出生项、终点层及接收档已付读数，预算为
\[
 \frac1{48}+\frac1{96}+\frac1{192}+\frac1{384}+\frac1{384}=\frac1{24}.
\tag{A.17}
\]
本轮只证明第四项，最后一项仍欠。所有旧 \(O(1)\) 费用保持一次，原 \(J\) 和阈值未改。

## 6. 交换项是同父的有符号应变读数

从同一势恢复 \(V_t^{\rm cut}\)：
\[
 (V_t^{\rm cut})^r=-r^{-1}\partial_zp_t,\qquad
 (V_t^{\rm cut})^z=r^{-1}\partial_rp_t.
\]
代入 (A.6)，有
\[
 \boxed{\mathcal S_\eta=
 \int_a^T\int_a^{\tau(t)}\int rZ_{\eta,t}(v)
 \bigl[\partial_zb(v)\times V_t^{\rm cut}(v)\bigr]^\theta
                  \,d\bar x\,dv\,dt.}
\tag{A.18}
\]
这里括号为 \((\partial_zb^z)V^r-(\partial_zb^r)V^z\)，与 (A.6) 的负号一致。

v0.49 的势能量计算可对相同自由末段核逐段使用，给
\[
 \int_a^t\|V_t^{\rm cut}(v)\|_2^2dv
 \le C\|\phi_t\|_{6/5}^2+\Lambda_t^2D(a,\tau(t)),\qquad
 \Lambda_t=\min\{C_Gm(t)^2,CD_c(t)\}.
\tag{A.19}
\]
因此有一个真实但尚未统一支付的绝对值诊断：对固定 \(t\)，交换项至多
\[
 \left(\int_a^{\tau(t)}\|rZ_{\eta,t}(v)\|_\infty^2
                         \|\partial_zb(v)\|_2^2dv\right)^{1/2}
 \left(C\|\phi_t\|_{6/5}^2+\Lambda_t^2D(a,\tau(t))\right)^{1/2}.
\tag{A.20}
\]
各正规前缀这些量有限；没有证明其 \(t\) 累计达到最后的 \(P_c/384\) 份额。(A.20) 仅定位源占用量与实际应变的耦合，不被增设为原目标前件，也不取代 (A.16) 的有符号合计。

## 7. 真实有限 NS 历史上，交换项没有统一有利符号

本节只审查通用的交换项删去或符号简化，不核对原固定 \(J\)、出生间隙或 (A.14)。在每个测试中，源和阈值终端仍来自同一真实 NS 父历史。

先选非零、非负、光滑离轴紧支撑的 \(\varphi_L(r,z)=g(r)h_0(Lz)\)，径向支撑在 \([r_0,r_1]\)、\(r_0>0\)。高轴向频率缩放的 Leray 矩阵对水平输入逐点趋于恒等，Plancherel 与支配收敛给
\[
 \frac{\|(\mathbb P-I)(\varphi_Le_r)\|_2}{\|\varphi_L\|_2}\longrightarrow0.
\]
因为在源支撑上 \(r_0\le r\le r_1\)，可选有限 \(L\) 使
\[
 K_L:=\int r\varphi_L[\mathbb P(\varphi_Le_r)]^r\,d\bar x>0.
\tag{A.21}
\]
取光滑离轴紧支撑 \(0\le\chi_0\le1\)，在 \(\varphi_L\) 的支撑上为一。固定原 \(k>0\)，令
\[
 F_0=\chi_0\sqrt{k^2+A\varphi_L},\qquad \phi_0=(F_0^2-k^2)_+=A\varphi_L.
\]
由 \(\partial_zq[\phi]=r[\mathbb P(\phi e_r)]^r\)，
\[
 K_0:=\langle F_0^2,\partial_zq[\phi_0]\rangle_3
 =A^2K_L+Ak^2\int r\chi_0^2[\mathbb P(\varphi_Le_r)]^r\,d\bar x>0
\tag{A.22}
\]
对某个有限而充分大的 \(A\) 成立。第二项有限，不要求其符号。

取紧支撑轴正则子午流
\[
 y_0=\Lambda z\chi((r^2+z^2)/R^2),\qquad
 b_0^r=-r\partial_zy_0,\quad b_0^z=2y_0+r\partial_ry_0,
\tag{A.23}
\]
其中 \(\chi=1\) 于单位球、\(R\) 足够大以包含 \(F_0\) 的全部支撑。则 \(\operatorname{div}b_0=0\)，源支撑上 \(\partial_zb_0=2\Lambda e_z\)。实际初值 \(u_0=b_0+rF_0e_\theta\) 光滑紧支撑、有限能量且环量有界。分别取有限 \(\Lambda>0\) 和 \(\Lambda<0\)，得到两条真实无外力局部轴对称 NS 强解。

在任一这类历史中，对正规 \(a\ge0\)、小 \(\delta>0\)，设真实终端为 \(\phi_{a+2\delta}=H_k(a+2\delta)\)，仅在本测试取截点 \(a+\delta\)，定义
\[
 J_\delta(a)=-\left\langle F(a)^2,
 [\partial_z,T_{a,a+\delta}]e^{\delta L_{-1}}
                                  q[\phi_{a+2\delta}]\right\rangle_3.
\tag{A.24}
\]
由 (A.5) 和实际强时间迹，
\[
 \lim_{\delta\downarrow0}\frac{J_\delta(a)}\delta
 =-\langle F(a)^2,(\partial_zb(a))\cdot\nabla q[H_k(a)]\rangle_3.
\tag{A.25}
\]
此极限可先用 (A.5) 写成长度 \(\delta\) 的积分，再对偶到 \(S_b(v,a)F(a)^2\)。乘 \(r\) 的该标量给服从实际线性旋向涡量方程的有限能量场，故其 \(L^2_3\) 时间迹趋于 \(rF(a)^2\)。同一短段的势速度趋于 \(-\mathbb P(H_k(a)e_r)\) 于 \(L^2_3\)，\(\partial_zb\) 在 \(L^\infty\) 连续；Cauchy–Schwarz 即传极限。没有假定速度标签能量单调。

在 \(a=0\)，(A.25) 精确为 \(-2\Lambda K_0\)。由实际高阶强解连续性、轴正则及阈值正部在 \(L^2\) 的连续性，可选固定小 \(a>0\) 保持该严格符号；再取 \(\delta\) 小。两条历史因而给相反非零符号。全部构造参数先固定，再取时间极限，没有统一能量族或有限应变区间上的冻结父解。

这个见证排除在所有真实正规查询上将 (A.5) 的交换项设零或赋予同一个有利符号；它不反驳原 \(\eta\) 的特殊结构，不是 (A.16) 的反例，也不排除交换项与未付终端导数项的抵消。

## 8. 自审、文献及下一有限项

1. 固定终端后才微分源坐标。\(h(t),\tau(t),\eta_t(s)\) 都是该查询的空间常数；没有遗漏截点导数或接口源。截轴边界与轴向导数相容，原 \(L_5/L_{-1}\) 物理对偶保持。
2. (A.5) 的正交换项和 (A.6) 的源分部积分负号分别核对，再得到 (A.18) 的正叉积；不能只凭记忆写拉伸符号。
3. (A.10) 用原径向终端的 \(p>1\) 热界与标量 Nash，保持全径向空间；没有免费强 \(L^1\) 端点、速度标签收缩或 \(b\) 的额外高阶统一假设。
4. (A.15) 只支付 \(\mathcal P\) 的子项。\(\mathcal S_\eta\) 不因新时间门而缩小；原完整低源修正、一次当前涡量扣除所导出的截点查询和旧已付分量均未改写。新门可能在单档内多次切换；本证明使用核界与正积分，不复用“每档一个区间”的终点层范数证明，也不重新计领其费用。
5. NS 缩放使 \(A_F\) 乘 \(\lambda\)、\(D_c\) 乘 \(\lambda^2\)、\(R_F\) 乘 \(\lambda^{-1}\)，\(h,d,V_n\) 乘 \(\lambda^{-2}\)。新门两侧皆乘 \(\lambda^{-3}\)，对数和费用不变。\(Z\) 乘 \(\lambda^2\)，(A.18) 总费用也不变。
6. 双符号见证保留真实同父阈值终端，但其测试截点、幅值差和选择器范围与原目标区分；有限诊断不认证其局部 NS 存在和连续性，这些由正文解析论证承担。
7. 整合前回读新增 [Ξ v0.62 的实际到达反射配对](xi-v062-ultralong-signed-arrival-pairing-20261202.md)。其“同号导数非正”针对原近场的正偶核匹配项，不是 (A.18) 的定号定理；本稿见证也不反驳该条件匹配式。该轨给出的真实 \(G_0\) 方程含 \(-(\partial_zb)\cdot\nabla F^2\)，可作为下一步同父对偶核查的输入，尚未证明与本交换项存在免费抵消。

定向原始文献只核 [KNSS 的局部 mild 唯一性与平滑，§3–4、命题4.1](https://arxiv.org/html/0709.3599v1)和 [Constantin 的余切方程，命题3、式(29)](https://web.math.princeton.edu/~const/xlnsF.pdf)作为背景。本文的实际轴向交换式直接微分同一标量方程，径向热常数来自所引仓库热端点稿；不把经典微分、插值或截断应变机制宣称为已确认原创性。

证据为内部解析和[精确核算](axial-commutator-log-payment-20261202/exact-axial-commutator-checks.json)，[程序](axial-commutator-log-payment-20261202/exact-axial-commutator-checks.py)检查符号、指数、尺度、有限非交换传播与一次求和。来源、风险和未决项分别见[绑定](axial-commutator-log-payment-20261202/evidence-binding.json)、[复核说明](axial-commutator-log-payment-20261202/review-verification.json)。未新增 Lean、NS 数值模拟、独立同行评审或首创性确认。

下一有限项是 (A.16) 的原同父有符号合计。对 \(Z_{\eta,t}\) 的实际出生分解与 \(\partial_zb\times V_t^{\rm cut}\) 进行联合估计，并与 v0.62 的真实源导数方程作对偶比较；若对时间门分部积分，须保留其端点和真实压缩、梯度扩散项。不能把占用量的有限前缀范数或接收质量趋零当成统一支付。并发 Ξ v0.62 的原实际路径/到达主轨保持；本核在截点后使用自由段，跨方法组合仍须同一原查询的精确差式。三类静态 minimax、原量词、非统一能量、NS-127 形式历史、Gaussian 失败及后续接受均保持。BRK 根契约 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9 仍只覆盖规范化周期光滑瞬时场，五根、首次奇异共同载体及生产绑定未结。
