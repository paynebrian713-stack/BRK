# 为同一批回访选一个较早入口

接[主稿](proof.md)。本节选入口时只用真实速度尺度及上稿的回访数据。全篇固定上稿的 \(\beta>0\)，即假设移去中间环带造成至少 \(\beta B\) 的损失，\(\delta\) 按主稿选定。常数可以依这些固定数据。若只关心近期上界，第 1 节对原好配对族也适用。

## 1. 分时、删去过强漂移、保留真实时间间隔

取二进半径 \(R=2^{-k}R_0,\ k=0,1,\ldots\)，将 \(R\le r<2R\) 分为一档。写
\[
 M_R=\frac1{\kappa R},\quad
 l_R=\rho\kappa R^2,\quad 0<\rho<1 .
\]
\(\rho\) 先按希望保留的份额选成小常数，随后固定。每一档按时间长度 \(l_R\) 划分不交的半开格 \([b,b+l_R)\)，按第一访问的原段起点 \(s_i\) 归格。因为 \(M_i\asymp M_R\)，\(V_{ij}=[s_i,s_{j+1}]\) 全长至多 \(C/M_R^2=o(l_R)\)。设
\[
       I_b=[b-3l_R,b+2l_R]\cap[a/2,T].
\]
充分晚的报告上所有起点都趋近 \(T_*\)，且 \(l_R\le\rho\kappa R_0^2\to0\)，因此左端不受截断。保留满足
\[
                     \int_{I_b} M(t)dt\le R/64
                     \tag{W1}
\]
的格。在 \(a/2\le t<a\) 按原定义延长 \(M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2})\)。

**不合格配对的加权计数至多 \(C\rho^2 Z\)。** 令 \(\mathfrak M\) 为零延拓 \(M\) 在时间轴上的非中心最大平均。不合格格中每个 \(J_i\) 上都有
\(\mathfrak M M\ge R/(320 l_R)=M_R/(320\rho)\)。因此该原段的 \(\int_{J_i}(\mathfrak M M)^2\ge c/\rho^2\)。同一原段可以对应多个半径，但该段的全部配对起点总权重至多 \(C\)，因 \(Q\) 不交且 \(\int d\nu_Q\le C\)。把不同原段只计一次。非中心最大平均至多为中心最大平均的两倍，由[上稿 §2 的平方估计](../intermediate-ring-bound-20261225/proof.md)，得所称界。这也给出在原有 \(F\) 上不读取该批配对时的正项误差 \(O(\rho^2 B)\)，因单对正项至多 \(C\kappa m_P\)。不对这些删去的配对断言近期分量小。

此外可舍去 \(h_n<\rho\kappa R^2\) 的配对，损失至多 \(C\rho Z\)。这里 \(h_n=(T_*-a)4^{-n}\)，每对有完整的 \(J_i\) 落在原接收块 \(I_n=[T_*-h_n,T_*-h_n/4)\) 内。违反此条件时 \(M_i^2\le C\rho/(\kappa h_n)\)，故在同一接收块内不同起点至多 \(C\rho/\kappa\) 个。在 \(O(1+S)\) 个块上求和，用 \(S\le B\asymp\kappa Z\)。该删除只为比较生产纪录编号。另在本步同时执行[出生稿 (B1)](births.md) 的最大平均筛选，多舍去至多 \(C\rho^2 Z\) 大小。以下保留格的回访计数只含通过全部筛选的配对。

## 2. 一个时间格只选一次入口

在 \([b-3l_R,b-(5/2)l_R]\) 取一点 \(v\) 满足 \(M(v)\le C_\rho M_R\)，由 (W1) 的平均即可，亦可取最早极小点。从这个时刻向前运行 \(c/(C_\rho M_R)^2\)，得到同一个 \(s=s(R,b)\)，使
\[
 b-3l_R\le s\le b-2l_R,\qquad
 \|G(s)\|_\infty\le C'_\rho M_R^3,\qquad
              2l_R\le t-s\le5l_R\quad(t\in V_{ij}).
 \tag{W2}
\]
这是[原段局部速度界](../joint-compression-action-20261225/variation.md)及[前稿的内部微分估计 §1](../outer-return-rigidity-20261225/ancient.md)按 \(C_\rho M_R\) 缩放后的直接应用。在这段内部有 \(\|\nabla^2u\|_\infty\le C'_\rho M_R^3\)，轴上横向涡量为零，沿半径积分即得 \(G=\omega^\theta/r'\) 的界。所用平滑时间与 \(l_R\) 之比为 \(O_\rho(\kappa)\)。不假定每个原段起点自身都有这个导数界。

缩放到[局部稿 (L1)](local.md)的时间后，长度至多 \(5\rho\kappa\)，且
\(\int\|b_{\rm scaled}\|_\infty dv\le R^{-1}\int_{I_b} M\le1/64\)。该结论对同一时间格内的全部合格配对同时成立。选择可以使用报告内信息，并非在线规则。

## 3. 一个入口能对应几次同轴段回访

下面只标记主稿中两圈向内均值差在 \(V_{ij}\times P\) 至少一次达到 \(c_\beta M_R\) 的配对。本节不改变上稿圈半径
\(h_0=r\sqrt\kappa/\mathcal L,\ h_2=\delta r,\ \mathcal L=\log(e/\kappa)\)。

设 \(v_0\) 是读出该差的一个物理时刻。若 \([v_0-l_R,v_0]\subset Q\)，则
\[
     \int_{v_0-l_R}^{v_0} M(t)^2dt
                 \ \ge\ c'_\beta M_R h_0
                 \ \ge\ c''_\beta/(\sqrt\kappa\,\mathcal L).
     \tag{W3}
\]
证明保持这次读数的中心固定。对 \(h=h_0,h_2\)，[上稿的环平均](../intermediate-ring-bound-20261225/ring.md)
\(\mathcal A_h u^r\) 是速度与三维向量测试函数的配对。若 \(k_h=-\chi'(D/h)/(2\pi hD)\) 为子午面概率核，则测试函数为 \(k_h e_{r'}/(2\pi r')\)。因支撑上 \(r'\asymp r\ge h\)，其 \(j=0,1,2,3\) 阶导数的 \(L^1(\mathbb R^3)\) 范数至多 \(C_j h^{-j}\)。对该函数 \(\varphi\) 还有
\[
                  \|\nabla\mathbb P\varphi\|_1\le C/h .
\]
确实，Leray 投影的修正项在梯度后是 \(\int_0^\infty\nabla^3 e^{v\Delta}\varphi\,dv\) 的分量。\(v\le h^2\) 时用 \(Ch^{-3}\)，其后用 \(Cv^{-3/2}\)。没有使用投影在 \(L^1\) 上有界的错误结论。

令 \(D_{\rm in}(t)=\mathcal A_{h_0}(-u^r)-\mathcal A_{h_2}(-u^r)\)。对 NS 方程测试，用真实无外力动力学和上面的核界，得在该回看段内
\[
 |D_{\rm in}(v_0)-D_{\rm in}(v)|
    \le C(h_0^{-1}E+h_0^{-2}\sqrt{l_R E}),\qquad
 E=\int_{v_0-l_R}^{v_0}M^2dt .
\]
若 \(E<c'_\beta M_R h_0\)，第一项小于 \(c_\beta M_R/4\)，第二项除以 \(M_R\) 后至多 \(C_\rho\kappa^{1/4}\mathcal L^{3/2}=o(1)\)。故全段都须有 \(2M\ge c_\beta M_R/2\)，推出 \(E\ge c l_R M_R^2=c\rho/\kappa\)，矛盾。得 (W3)。

对固定 \(Q,r,P\)，每个有标记的时间格只挑一个 \(v_0\)。其回看段都落在 \([b-l_R,b+2l_R]\) 内，重叠次数至多四。不含在 \(Q\) 内的回看段只可能出现在组首固定个数的格中。组内 \(\int_Q M^2\le4c_0 m\)，其中 \(m=\lfloor\delta_0/\sqrt\kappa\rfloor\) 是上游选组段数。由 (W3)，该 \(Q,r,P\) 的所有标记分布在至多 \(C_\beta\mathcal L\) 个时间格中。

在每个 \(Q,r,P\) 上，去掉标记数小于 \(\epsilon_1 m/\mathcal L\) 的时间格，按 \(d\nu_Q\) 积分再将各组相加，损失至多 \(C_\beta\epsilon_1 Z\)，因组数至多 \(CZ/m\)。若开始有至少 \(c_\beta Z\) 大小的标记，取 \(\epsilon_1\) 充分小，余下仍有至少 \(c_\beta' Z\) 大小，且每个保留格在同一 \(Q,r,P\) 上有
\[
             \boxed{\qquad \#\text{不交配对}\ge c_\beta'' m/\mathcal L .\qquad}
             \tag{W4}
\]
同一格共享 (W2) 的时刻，且同一个 \(Q\) 的生产标签编号固定。这里重复的是同一入口演化出的贡献，没有把一次形成的涡量按 (W4) 乘倍。仅由 (W4) 的最低次数乘单对 \(\kappa\) 量级，所得保证仍趋零。
