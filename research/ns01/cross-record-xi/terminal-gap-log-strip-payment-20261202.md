# 原出生间隙内的对数终点层支付

2026-12-02（Asia/Shanghai），NS-01。解析基准 main：91a2f7fd10cfdea782b5666971b2e4d919c453dd；整合基准：21d7f5ec13cc09d4b5e8f4bde472c5b3381eb9fe。接续[径向加权热界与早期源支付](weighted-heat-endpoint-and-old-source-payment-20261202.md)、[原端点分解 v0.54](xi-v054-long-lag-signed-endpoints-transport-20261201.md)及[终点输运薄层](long-lag-terminal-transport-reduction-20261201.md)。已读取并保留并发 [v0.58 的真实路径时钟支路](xi-v058-ultralong-path-clock-and-displacement-20261202.md)，不占 Ξ 新编号。

本轮在原完整接收空间内证明：原有符号输运的一条自适应终点时间层，可支付到任意预留的原 \(P_c\) 份额。关键是先以同父涡量端点合并源，再用其 \(L^\infty\) 收缩；不再对源梯度总变差或四次量重复求和。加权热界的 \(p\downarrow1\) 损失保留为对数，由时间层宽度支付。热端点及该层与固定回溯距离之间的中间输运仍开放，不能宣布原累计目标闭合。

证据为内部解析及另写的精确核算；没有新 Lean、NS 模拟、独立同行评审或原创性确认。[核算源码](terminal-log-strip-20261202/exact-terminal-strip-checks.py)、[结果](terminal-log-strip-20261202/exact-terminal-strip-checks.json)、[来源绑定](terminal-log-strip-20261202/evidence-binding.json)、[复核说明](terminal-log-strip-20261202/review-verification.json)分别保存。

## 1. 保留原峰值、消费者和时间门

沿用黏性一、三维全空间、无外力、有限能量、严格轴对称强父解及原轴正则、Sobolev、衰减和合法积分条件。固定原 \(a>0\)、\(0<k\le\ell\)、\(J\ge1\)、\(K,\gamma\) 及全部既有时钟参数，不通过增大 \(J\) 来取得本轮小性。物理测度和范数用 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)。

特别保留 [v0.50 的原定义](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)：
\[
 m(t)=\max\{a^{-1/2},\sup_{0\le s\le t}\|u(s)\|_\infty\},\quad
 M_j=2^jm(a),\quad \mathcal I_j=[t_j,t_{j+1}),
\]
\[
 F=u^\theta/r,\quad \Omega_b=\omega_b^\theta/r,\quad
 H_k=(F^2-k^2)_+,\quad \phi_t=w(t)H_k(t),\quad0\le w\le1,
\]
其中 \(w\) 只依赖终端时刻和接收位置且轴对称，允许原全空间 \(w=1\)。原
\[
 D_c(t)=\int(r^2|\nabla F|^2+F^2/2)drdz,\quad P_c(a,T)=\int_a^T D_c(t)dt,
 \quad N_\phi(t)=\int r\phi_t\,d\bar x,
 \quad E_0=\tfrac12\|u(0)\|_2^2
\]
均不改动；物理能量给 \(\|b(v)\|_2^2\le2E_0\)，不能将它赋给任意生成标签。

固定 \(t\in\mathcal I_n\)，原长滞后出生门 \(\chi_t(s)\) 是 v0.54 的区间并集，每个实际出生档至多一个区间 \([\alpha_j(t),\beta_j(t))\)，\(j\le n-J\)。可用完整门 \(\lambda_t=\chi_t\)，也可用前稿固定 \(a<\sigma<T_*\) 后的 \(\lambda_t=\chi_t\mathbf1_{s>\sigma}\)。后者在每档仍至多一个区间。这里不使用出生空间门或路径事件作为 \(\lambda\)。

同一实际传播 \(S_b\) 满足
\[
 (\partial_v+b\cdot\nabla-L_5)\Omega_b=\partial_zF^2,
 \qquad L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\]
原输运场与热参考仍是
\[
 Y[\lambda]_t(v)=r\left[\int_a^v S_b(v,s)\lambda_t(s)\partial_zF(s)^2ds
                         -\lambda_t(v)\Omega_b(v)\right]e_\theta,
 \quad V_t^0(v)=-e^{(t-v)\Delta_3}\mathbb P(\phi_te_r).
\tag{S.1}
\]
以下记 \(Z[\lambda]_t(v)\) 为 \(Y[\lambda]_t(v)=rZ[\lambda]_t(v)e_\theta\) 的标量系数。
\(\mathcal R[\lambda]=\iint\langle b(v)\times Y[\lambda]_t(v),V_t^0(v)\rangle_3dvdt\)。完整父漂移、原阈值及一次当前涡量扣除全部保留。

对完整门 \(\lambda=\chi\)，仍按 v0.54 使用
\(W_{\rm long}^{\ell,w}=\mathcal H[\chi]+\mathcal R[\chi]+O(1)\)。该式中的全平方源只来自一次固定低源有限修正；端点式不能不经修正就直接套到高阈值生成标签。使用 \(\chi^+\) 时，再接前稿的固定早期源有限支付。

## 2. 实际出生切片的统一立方界

存在通用常数 \(C\)，对所有实际 \(s\ge a\) 的正规时刻，
\[
 \|\nabla^2u(s)\|_\infty\le C m(s)^3,
 \qquad \|\Omega_b(s)\|_\infty\le C m(s)^3.
\tag{S.2}
\]
证明不能省略原峰值中的 \(a^{-1/2}\)。取通用小 \(c_*\le1/2\)，使局部 mild 平滑适用，令 \(h_s=c_*m(s)^{-2}\)。因为 \(m(s)^2\ge a^{-1}\)，有 \(h_s\le a/2\le s/2\)，故真实过去切片 \(s-h_s\ge0\)。在该切片重启同一个 NS 解，初始速度至多 \(m(s)\)，由 [KNSS 命题4.1、式(4.9)，取二阶空间导数](https://arxiv.org/html/0709.3599v1)，
\(\|\nabla^2u(s)\|_\infty\le C h_s^{-1}m(s)\le C m(s)^3\)。这是实际父史的平滑，不向原查询新增 \(a\) 以前的源。

在子午切片 \((r,0,z)\)，轴正则给 \(\partial_z u_1(0,0,z)=\partial_1u_3(0,0,z)=0\)。沿径向积分一次，有
\[
 \Omega_b(r,z)=\int_0^1
 [\partial_{1z}u_1(\tau r,0,z)-\partial_{11}u_3(\tau r,0,z)]d\tau.
\]
因此第二个界没有另付 \(1/r\) 奇性，也没有假定标签速度具有独立 NS 能量。

## 3. 先合并实际端点，后取范数

对每个固定 \(t,v\)，(S.1) 中的时间门给精确端点式
\[
 Z[\lambda]_t(v)
 =\sum_{\beta_j\le v} S_b(v,\beta_j)\Omega_b(\beta_j)
   -\sum_{\alpha_j\le v} S_b(v,\alpha_j)\Omega_b(\alpha_j).
\tag{S.3}
\]
各共同端点使用同一实际切片，先按原符号抵消。若 \(v\) 在某出生区间内部，已选的部分源与一次实际 \(\Omega_b(v)\) 扣除恰好消成 \(-S_b(v,\alpha_j)\Omega_b(\alpha_j)\)，不能只保留已选源再丢掉扣除项。

[NS-152 §3](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 的实际标量 \(L^\infty\) 收缩常数为一；它适用于 \(\Omega\) 齐次传播，不是速度标签的最大值原理。各端点仍在原出生档闭包内，\(m(\alpha_j),m(\beta_j)\le2M_j\)。于是
\[
 \begin{split}
 \|Y[\lambda]_t(v)/r\|_\infty
 &\le16C\sum_{j\le n-J}M_j^3
 \le\frac{128C}{7}\,2^{-3J}m(t)^3.
 \end{split}
\tag{S.4}
\]
因为 \(\sum_{j=0}^L M_j^3\le(8/7)M_L^3\)，没有随源档数量增长的费用。只计不晚于 \(v\) 的端点还给出
\[
 \|Y[\lambda]_t(v)/r\|_\infty
 \le C\min\{m(v),2^{-J}m(t)\}^3.
\tag{S.5}
\]
这是同父实际端点关系，不是从 \(\int|\partial_zF^2|\) 或 \(\int F^4\) 取得的新充分前件。

## 4. 有限能量把热投影端点损失变成对数

前稿 (L.3) 的原径向终端界，在 \(1<p\le3/2\) 中有
\[
 \|rV_t^0(v)\|_p\le C(p-1)^{-1/p}
      (t-v)^{-\frac32(1-1/p)}N_\phi(t).
\]
对任意实际 \(b(v)\) 的 \(L^\infty\) 上界 \(B>0\)，用 \(q\ge3\)、\(p=q/(q-1)\) 和物理 \(L^2\) 插值，
\[
 \int|b(v)|r|V_t^0(v)|d\bar x
 \le Cq B N_\phi(t)
      \left(\frac{2E_0}{B^2(t-v)^{3/2}}\right)^{1/q}.
\]
令 \(A=2E_0/[B^2(t-v)^{3/2}]\)，取 \(q=3+\log_+A\)，其中 \(\log_+A=\max(0,\log A)\)。\(A^{1/q}\le e\)，得到
\[
 \boxed{\quad
 \int |b(v)|r|V_t^0(v)|d\bar x
 \le C B N_\phi(t)\left[1+\log_+\frac{2E_0}{B^2(t-v)^{3/2}}\right].\quad}
\tag{S.6}
\]
\(E_0=0\) 时父解和查询皆为零。没有使用失败的强 \(L^1\) 端点；Hölder 指数对每个正时差有限。最后时间层中直接以 \(B=m(t)\) 重做上述插值。不能仅因 \(m(v)\le m(t)\)，就假定优化后的 \(B[1+\log_+(A_0/B^2)]\) 对 \(B\) 单调。

## 5. 原全空间预算下的终点时间层

定义原实际有效接收因子
\[
 \mathfrak r(t)=\frac{m(t)^2N_\phi(t)}{D_c(t)}\quad(D_c(t)>0),
 \qquad \mathfrak r(t)=0\quad(D_c(t)=0).
\]
零分母时原 \(F^2/2\) 项使 \(F=0\) 几乎处处，故 \(\phi_t=N_\phi(t)=0\)，并仍有 \(m(t)^2N_\phi=\mathfrak r D_c\)。不假设 \(\mathfrak r\) 一致有界。

令
\[
 \mathcal L(t)=1+\log(e+2E_0m(t))+\log(1+\mathfrak r(t))\ge2,
\]
取一个在终点极限以前固定的新无量纲参数
\(0<\varepsilon_{\rm t}\le\min(1,c_0)\)，不改变原时钟参数。置
\[
 \boxed{\quad
 \delta_{\varepsilon_{\rm t}}(t)=
 \frac{\varepsilon_{\rm t}4^J}
 {m(t)^2(1+\mathfrak r(t))\mathcal L(t)}.
 \quad}
\tag{S.7}
\]
原幅值门和 v0.50 (50.1) 保证每个所选出生满足
\[
 t-s\ge c_0m(s)^{-2}\ge c_04^Jm(t)^{-2}=:g_J(t).
\]
因此 \(\delta_{\varepsilon_{\rm t}}(t)\le g_J(t)/2\)。在
\(t-\delta_{\varepsilon_{\rm t}}(t)<v<t\) 上 \(\lambda_t(v)=0\)，所有所选出生都已结束；这说明该层确实位于原出生间隙内，但全域式 (S.1) 的扣除不被删除。

记 \(\mathcal R_{\rm end}[\lambda](a,T)\) 为原输运只保留
\(0<t-v<\delta_{\varepsilon_{\rm t}}(t)\) 的部分。对每个正规终点，
\[
 \boxed{\quad
 \int_a^T\!\int_a^t
 \mathbf1_{0<t-v<\delta_{\varepsilon_{\rm t}}(t)}
 |\langle b(v)\times Y[\lambda]_t(v),V_t^0(v)\rangle_3|dvdt
 \le C2^{-J}\varepsilon_{\rm t}
          [1+\log(1/\varepsilon_{\rm t})]P_c(a,T).
 \quad}
\tag{S.8}
\]
这对原全空间 \(w=1\) 成立，不需峰值尺度径向支撑。对一般原终端权亦按同一个全空间 \(P_c\) 支配。

**核算对数费用。** 对 \(A_0,\delta>0\)，
\[
 \int_0^\delta[1+\log_+(A_0d^{-3/2})]dd
 =\delta+\tfrac32\min(\delta,A_0^{2/3})
       +\delta\log_+(A_0\delta^{-3/2})
 \le\delta[\tfrac52+\log_+(A_0\delta^{-3/2})].
\tag{S.9}
\]
令 \(A_0=2E_0/m(t)^2\)、\(\delta=\delta_{\varepsilon_{\rm t}}(t)\)。其无量纲对数参数为
\[
 A_0\delta^{-3/2}
 =2E_0m(t)\,2^{-3J}
       \left[\frac{(1+\mathfrak r(t))\mathcal L(t)}{\varepsilon_{\rm t}}\right]^{3/2}.
\]
用 \(\log\mathcal L\le\mathcal L-1\) 得
\[
 \log_+(A_0\delta^{-3/2})
 \le3(\mathcal L-1)+\tfrac32\log(1/\varepsilon_{\rm t}).
\]
故 (S.9) 至多为
\(3\delta\mathcal L[1+\log(1/\varepsilon_{\rm t})]\)。将 (S.4)、(S.6) 代入原输运，逐 \(t\) 的绝对费用至多
\[
 C2^{-3J}m(t)^4N_\phi(t)\,
 \frac{\varepsilon_{\rm t}4^J}{m(t)^2(1+\mathfrak r(t))}
 [1+\log(1/\varepsilon_{\rm t})]
 \le C2^{-J}\varepsilon_{\rm t}[1+\log(1/\varepsilon_{\rm t})]D_c(t).
\]
最后用的是 \(\mathfrak r/(1+\mathfrak r)\le1\)，而非假设其有界。积分即 (S.8)。

固定原 \(J\) 后，\(\varepsilon_{\rm t}(1+\log(1/\varepsilon_{\rm t}))\to0\)，所以可在取 \(T\uparrow T_*\) 前选一次 \(\varepsilon_{\rm t}\)，将本项压到任意预留的 \(P_c\) 份额。\(\delta\) 只切分已存在的 \((t,v)\) 积分，不成为传播方程的系数或空间测试函数；没有省略其导数通量。

## 6. 已支付部分与准确剩余项

沿用前稿固定的 \(a<\sigma<T_*\)、\(0<\rho<T_*-a\)，取 \(\lambda=\chi^+\) 并置
\(\bar\delta(t)=\min\{\rho,\delta_{\varepsilon_{\rm t}}(t)\}\)。对原同一输运精确分成终点层、中间层 \(\bar\delta(t)\le t-v<\rho\) 与固定远层 \(t-v\ge\rho\)。原长滞后功满足
\[
 W_{\rm long}^{\ell,w}
 =\mathcal H[\chi^+]+\mathcal R_{\rm mid}[\chi^+]
    +\mathcal R_{\rm end}[\chi^+]+O_{\sigma,\rho}(1),
\tag{S.10}
\]
这里的终点层采用 \(\bar\delta\)，仍由 (S.8) 支配。选择该份额为 \(P_c/96\) 后，剩余验收式为
\[
 \mathcal H[\chi^+](a,T)+\mathcal R_{\rm mid}[\chi^+](a,T)
 \le P_c(a,T)/96+C_{J,\sigma,\rho}.
\tag{S.11}
\]
它仍未证明。原出生短滞后的 \(P_c/48\)、本项 \(P_c/96\) 及尚欠的 (S.11) 合起来才回到原 \(P_c/24\) 门槛；其它已列裁剪照原预算组合。

中间层可保留符号，也有本轮给出的充分上界
\[
 C\int_a^T N_\phi(t)\!\int_{\{v\in[a,t):\,\bar\delta(t)\le t-v<\rho\}}
 \min\{m(v),2^{-J}m(t)\}^3m(v)
 \left[1+\log_+\frac{2E_0}{m(v)^2(t-v)^{3/2}}\right]dvdt.
\tag{S.12}
\]
没有从现有预算证明该量小，也没有要求必须经这个可能较大的绝对值代理。新的端点合并只在终点层绕过了前稿 \(G_\infty\mathfrak W\) 的源重复读取上界，不证明那份正上界本身已经支付。

## 7. 严格自审及交接

- 原 \(m\) 的 \(a^{-1/2}\) 保护项不可删；本轮出生切片平滑使用同一真实过去，不附加无界移动 Sobolev 前件。
- (S.3) 在取绝对值前合并完整实际端点，部分区间的当前涡量按原式扣一次。只对标量 \(\Omega\) 使用收缩，未对生成速度标签宣称能量或最大值控制。
- 每档至多一个区间的结构来自原查询；一个档内任意高频开关的时间门不自动满足 (S.4)，需另作证明。
- 对数插值始终取 \(p>1\)，没有越过前稿的强 \(L^1\) 对数障碍。改变 Hölder 指数是估计选择，不改变物理消费者。
- \(\mathfrak r\) 可以任意大，其代价表现为较薄的终点层。该宽度不是固定正的峰值单位厚度，也不能将先前仅对固定 \(\rho\) 的有界常数用于 \(\rho=\delta(t)\)。中间层明确保留。
- 该层是原长滞后输运表示中的子项，不是新的短出生滞后。固定低源修正仍只作用于完整原查询一次；不把已付有符号功从正核上界里相减。
- \(E_0m(t)\)、\(\mathfrak r\)、\(\mathcal L\) 无量纲，NS 缩放使 \(\delta\) 乘 \(\lambda^{-2}\)，(S.8) 的总费用不变。阈值和原量词按既有规则传递，没有统一能量假设。
- 终点层以实际终端全场为输入；未证明原压缩记录能恢复这些量，也未建立因果证书交接。父历史在漂移和端点切片中保持。
- v0.58 的路径部分、v0.57 的出生空间同阶门均不能直接插入本稿时间门。若组合，应在相同原查询上写出相减恒等式及接口费用；不自动把不同表示的已付部分累加。

定向文献只用于 KNSS 的短时平滑及既有自由 Stokes 核。端点合并、对数层费用及原预算组合均在本文推导，未进行穷尽新颖性检索。BRK 当前根契约仍是规范化周期光滑瞬时场，完整 NS 历史未导入，五根未单独认证，consumers/payments/verified_results 为空。旧 NS-127 政策、Gaussian 失败和后续局部接受、静态三类 minimax、全部原量词及非统一能量边界保持。

下一有限项保留原 \(\mathcal H[\chi^+]\) 与 (S.10) 的中间层，检验 (S.11) 的带符号合计。终点层已有任意小原 \(P_c\) 份额，但原全空间累计、首次奇异共同载体和 Hall／Ξ 出口继续开放。
