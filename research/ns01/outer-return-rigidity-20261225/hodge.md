# 哪部分高源标签能维持外带的正功

接[主稿](proof.md)。沿用[原四次空间稿 (1)–(2)](../joint-quartic-reception-20261225/proof.md)和 [#414 §3](../paired-production-review-20261214/renewal.md)，这里用 \(U_0=u^r/r\) 区别于主稿的放大速度。\(g\) 表示从原纪录起用同一真实漂移和高源生成的当下标签 \(g_n^+(t)\)，在起点前取零，早块照旧。所用输入是
\[
       U_g=-\partial_z(-\Delta_5)^{-1}g,\qquad
       \int_a^T\|U_g-U_0\|_\infty dt=o(S).
       \tag{H1}
\]
下文只切同一时刻的 Hodge 积分，不改漂移、方程或源的历史。

## 1. 以子午面距离切开五维核

点 \(X=(X',z)\in\mathbb R^4\times\mathbb R\)，\(|X'|=r>0\)，\(Y=(Y',s)\)，\(d=|X-Y|\)。设 \(\Gamma(d)=d^{-3}/(3|\mathbb S^4|)\)，\(-\Delta_5\Gamma=\delta_0\)。固定光滑非增截断 \(\chi\)，在 \([0,1]\) 为一，在 \([2,\infty)\) 为零。对 \(0<h<r/4\) 令
\[
  \chi_m(Y)=\chi\left(\frac{\sqrt{(|Y'|-r)^2+(s-z)^2}}h\right),\quad
  N_h[g]\,(X)=\int \chi_m(Y)\partial_s\Gamma(|Y-X|)\,g(Y)\,dY .
\]
\(N_h\) 包含子午面距离不超过 \(h\) 的所有方位。余项 \(U_g-N_h[g]\) 的核在这一区域为零。若只用五维球，余项可能仍含同一圆环上不同方位的点。

**局部估计。** 对任一常数 \(c\) 有
\[
     |N_h[g]\,(X)|
       \le C_\chi\operatorname*{ess\,sup}_{\substack{||Y'|-r|\le2h\\|s-z|\le2h}}
                              |U_g(Y)-c|.
     \tag{H2}
\]
常数与 \(r/h\) 无关。右侧只需标签产生的速度，未用标签的导数小。

证明取竖直原函数
\[
 K(Y)=\int_{-\infty}^{s}\chi_m(Y',v)
              \partial_v\Gamma(|(Y',v)-X|)\,dv .
\]
被积函数沿 \(v-z\) 为奇函数，原函数在 (H2) 的盒外为零。以下证明 \(-\Delta K\) 是总变差有限且一致有界的测度。先把 \(\chi_m\) 换成 \(\chi_b=\chi(d/h)\)，相应 \(K_b\) 为径向函数，径向导数为 \(\chi_b\Gamma'\)，故
\[
                -\Delta K_b=\delta_X+
                 \frac{\chi'(d/h)}{|\mathbb S^4|h d^4}.
\]
这部分总变差为二。再写 \(D=\chi_m-\chi_b\)。有 \(D=0\) 于 \(d<h\)，支撑在 \(|s-z|\le2h\)，一、二阶导数至多为 \(C/h,C/h^2\)，径向微分用到 \(r>4h\)。因 \(\partial_s\Gamma\) 在 \(d>0\) 调和，且在此横层内
\(|\partial_s\Gamma|\le Ch d^{-5},\ |\nabla\partial_s\Gamma|\le C d^{-5}\)，得到
\[
    |\Delta(D\partial_s\Gamma)|\le
         C h^{-1}d^{-5}\mathbf1_{\{d\ge h,\ |s-z|\le2h\}} .
\]
拉普拉斯与竖直原函数交换，\(K-K_b\) 也在上述横层外消失。因此
\[
 \|\Delta(K-K_b)\|_1\le 4h\|\Delta(D\partial_s\Gamma)\|_1
 \le C\int_{\{d\ge h,\ |s-z|\le2h\}}d^{-5}\,dY\le C'.
\]
最后一步在四个横向坐标先积，或按 \(2^kh\le d<2^{k+1}h\) 分层，体积至多 \(Ch(2^kh)^4\)。这里保留 \(\partial_s\Gamma\) 的竖直因子，避免对数损失。

紧支撑给 \(\int(-\Delta K)=0\)。因 \(\Delta U_g=\partial_sg\)，分部积分得
\[
          N_h[g]\,(X)=\langle-\Delta K,U_g-c\rangle .
\]
先对光滑场作此运算。对原标签，在远轴紧集上对 \(g,U_g\) 同时局部磨光，分布关系保持。核局部可积，且在任一固定紧集上 \(g\) 局部可积，原积分沿子列对几乎处处中心收敛。右侧可用略扩大的盒的本质上界后取极限，或以有界代表在 Lebesgue 点取值。原子在 \(X\)，其余为可积密度，故 (H2) 对几乎处处中心成立。标签的零时段直接成立。证毕。

## 2. 换回同一标签并整段积分

每个配对取同一个预先给定的 \(A>0\)，在该对内用 \(h=A/M_i\)。定义
\[
   U_g^{\rm far}=U_g-N_h[g],\qquad
   F_{\rm far}=
      \left(\min(-U_0,-U_g^{\rm far})-r^{-2}\right)\Pi_t
                          -\tfrac14|\partial_z W|^2 .
\]
尺度由该对起点确定，故 \(F_{\rm far}\) 可能随配对改变。由主稿 (1) 有 \(r>4h\) 最终成立。对任何固定 \(\varepsilon>0\)，除 \(\mathcal M=o(Z)\) 的配对，均有
\[
 \int_{V_{ij}}\operatorname*{ess\,sup}_{z\in P}
 \left(|N_h[g]\,(r,z)|+|U_g^{\rm far}(r,z)-U_0(r,z)|\right)dt
                          \le \varepsilon\kappa .
 \tag{H3}
\]

证明如下。对 (H2) 取 \(c=U_0(t,r,z)\)。由主稿 (6) 对足够大的固定观察球，在放大坐标中真实速度振幅任意小，且
\(U_0/(\kappa M_i^2)=U\cdot e_r/(\kappa\rho)\) 的几何系数有界、振幅趋零。由于轴对称，盒内每点都可在同一个子午面读取。因此，给定 \(\eta>0\)，在去掉 \(o(Z)\) 的配对后，该盒内真实场与 \(c\) 之差至多为 \(\eta\kappa M_i^2\)，在 \(V_{ij}\times P\) 上一致。积分贡献至多 \(C_\chi C_V\eta\kappa\)。

标签误差按配对大小积分，由同一 \(r,P\) 上配对时间不交、各组不交、\(\nu_Q\) 总量有界，
\[
 \sum_Q\int\sum_{(i,j)}
       \left(\int_{V_{ij}}\|U_g-U_0\|_\infty dt\right)d\nu_Q
       \le C_\nu\int_a^T\|U_g-U_0\|_\infty dt=o(S).
\]
对任意固定 \(\eta>0\)，单对超过 \(\eta\kappa\) 的大小至多 \(o(S)/(\eta\kappa)=o(Z)\)。选 \(\eta\) 充分小，(H2) 与三角不等式给出 (H3)。这里没有把前缀平均误差当作逐时误差。

由上轮[主稿 (8)](../fixed-interval-returns-20261225/proof.md)，在一次访问时 \(\sup_P W^2\le w_P^2/(6a_*)\)。再用本轮主稿 (6)，除 \(o(Z)\) 的配对，整段都有 \(\Pi_t\le C_W w_P^2\) 于 \(P\)，\(C_W=(1+(6a_*)^{-1/2})^2\)。故
\[
 0\le \int_{V_{ij}}\!\!\int_P(F-F_{\rm far})dzdt
         \le C_W\varepsilon\kappa m_P .
\]
取 \(C_W\varepsilon\le\sigma c_0/16\)，用主稿 (8) 得
\[
 \boxed{\qquad
        \int_{V_{ij}}\int_P F_{\rm far}\,dzdt
                 \ge(\sigma c_0/16)\kappa m_P
        \qquad}\tag{H4}
\]
对全部配对除去 \(o(Z)\) 成立。若沿用上轮 \(L\)，再要求 \(C_W\varepsilon\le\sigma a_0/16\)，也可从主稿 (9) 保住 \(H/4\)。两处都已扣全份角向和原指定轴向梯度。按主稿 (11) 的覆盖常数作平均，(H4) 给出 \(B\) 量级的配对积分下界。由于截断随配对变化，该平均指带各自截断的积分之和，不能把它写成一个事先给定的全局截断场。

## 3. 结论和限制

(H3) 约束近处的**有符号合成**。它没有控制绝对值核作用于 \(|g|\)，也没有否认局部很大的正负贡献可能互相抵消。对任意预定的固定 \(A\)，(H4) 需要距离超过 \(A/M_i\) 的当下标签仍能共同提供足够的向内功。标签的当下位置、源最初产生的位置、产生的时间是三个不同问题。这里没有证明必须更换生产批次。

当 \(A\) 固定时，\(h/r=O(A\kappa)\to0\)。故还允许介于 \(1/M_i\) 和 \(r\) 之间的距离维持 (H4)。下一项可用同样的截断约定，直接检验 \(A/M_i\) 到 \(\delta_1 r\) 的中间部分能否承担固定份额，先固定 \(A,\delta_1\)，再分别讨论极限。若作多档相加，必须对同一有符号积分作差，确保相邻截断相消。不能把每档独立取得的下界相加。
