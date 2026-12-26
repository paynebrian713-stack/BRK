# 同一解的外圈反复供给要支付多少压力功

2026-12-26 · NS-01 · [压力恒等式](pressure.md) · [全半径检验](growth.md) · [摘要](README.md)

## 1. 两种不混用的外圈读数

使用[上次终端动能稿 (15)](../record-remainder-20261226/trace.md) 的非零旋流解及同一批物理时刻。记
\[
 \begin{gathered}
 h=T_*-t,\quad s=\log((T_*-a)/h),\quad
 E_a=\int |u(a)|^2d\mu,\quad R=E_a^{1/6}h^{5/12},\quad
 V=\int f^4d\mu,\quad \Pi=f^4/V,\quad w_0=h^{1/4}\sqrt V,\\
 G_0=\sup_{a\le t<T_*,\,r\le R_0,\,z}|rf|,\qquad
 F_c(t)=\int_{cR\le r\le R_0}\frac{w_+}{r}\Pi\,d\mu,\qquad
 w_+=(-u^r)_+ .
 \end{gathered}
\]
\(c,R_0>0\) 固定。\(G_0<\infty\) 与 \(\int_a^{T_*}\|u\|_\infty dt<\infty\) 取自[上游固定柱估计](../joint-quartic-reception-20261225/proof.md)。\(r>R_0\) 的功至多为可积的 \(\|u\|_\infty/R_0\)。若 \(G_0=0\)，柱内贡献为零，以下只讨论 \(G_0>0\)。用 \(I=[t(s),t(s+\ell)]\)，\(\ell>0\) 固定，定义
\[
        X_j(I)=\int_I\min(1,w_0^j)F_c(t)dt,\qquad j=1,2.
\]
\(X_2\le X_1\)。在 \(V\ge k_0 h^{-1/2}\) 的子集上，两个权均有正下界，固定 \(k_0>0\)。对任意低幅时刻不互换。假设某读数沿任意晚的窗超过固定 \(\delta>0\)，可取内部不交的子列。若只有原纪录集、某一接收子集或外圈的四次正功有这种供给，相应的非负上界也必须通过检验。

## 2. 一般加权读数，立方项和轴向压力

记 \(J(t)=\int w_+^3/r\,d\mu\)，\(J_c^{\rm ring}\) 限于 \(F_c\) 所用的环带。Hölder 给
\[
 \begin{split}
 F_c&\le (J_c^{\rm ring})^{1/3}
       \left(\int_{\rm 环}\frac{\Pi^{3/2}}r\,d\mu\right)^{2/3}
 \le (J_c^{\rm ring})^{1/3}
       \left(\frac{G_0^2}{c^3 R^3\sqrt V}\right)^{2/3}.
 \end{split}
\]
用 \(R^6=E_a h^{5/2}\)、\(dt=h\,ds\)、\(\min(1,w_0)^3\le w_0^2\)，得到
\[
 \boxed{\qquad
    \int_I J_c^{\rm ring}\,dt
             \ge \frac{c^6 E_a}{G_0^4\ell^2} X_1(I)^3 .
 \qquad}                                                        \tag{7}
\]
同一份积分只在不交窗上累计。[压力 (4)](pressure.md) 取 \(m=2,\ K\downarrow0\)，
\[
 \frac{d}{dt}\left(\tfrac12\int w_+^2 d\mu\right)
 +\int(|\nabla w_+|^2+w_+^2/r^2)d\mu+\tfrac13J
                   =\int w_+\partial_r p_A\,d\mu .              \tag{8}
\]
极限可在正规前缀上先取积分形式，用 \(w_+/r\in L^2,\ w\in L^4,\ \nabla p,\nabla p_R\in L^2\) 及截断链式法则。若有 \(N\) 个不交窗各给 \(X_1\ge\delta\)，截至最后一个窗末的全前缀右边积分至少为
\[
             \frac{c^6 E_a\delta^3}{3G_0^4\ell^2}\,N-E_a/2 .
\]
此处 \(p_A\) 是去掉径向部分后的压力。由于 (8) 与原压力方程是同一笔动能，这个线性下界不能解释成真实总压力向全部向内区注入无界动能。

## 3. 临界及较高幅度，真压力必须在移动门槛上净输入

现在取 \(K(t)=kR/h,\ k>0,\ g=(w-K)_+\)，则 \(K'=7K/(12h)\)。定义
\[
 T_k=K'\int g\,d\mu,\quad
 P_k=\int g\partial_r p\,d\mu,\quad
 D_k=\int\{|\nabla g|^2+wg/r^2+gf^2/r\}\,d\mu .
\]
[压力 (2)](pressure.md) 逐时给
\[
           A_2'+D_k+T_k=P_k,\qquad A_2=\tfrac12\int g^2d\mu .     \tag{9}
\]
门槛上升会使同一批速度所能留下的超额动能变少，\(T_k\) 正是这项变化。它不属于黏性耗散。由 \(w_+\le K+g\) 和 \(\Pi/r\le G_0^4/((cR)^5 V)\)，
\[
    hF_c\le k/c+
           \frac{12G_0^4}{7k c^5 E_a w_0^2}\,hT_k .
\]
因此
\[
 \boxed{\quad
    \int_I T_kdt\ge
       \frac{7k c^5 E_a}{12G_0^4}\,(X_2(I)-k\ell/c)_+ .
 \quad}                                                         \tag{10}
\]
若 \(N\) 个内部不交的窗都给 \(X_2\ge\delta\)，固定一次 \(k=c\delta/(2\ell)\)，用 (9) 在全前缀积分至末窗终点 \(T\)，得到
\[
 \int_a^T P_k\,dt\ge
       \frac{7c^6 E_a\delta^2}{48G_0^4\ell}\,N-E_a/2.             \tag{11}
\]
仅扣一次初始库存，所有窗间的压力功保留正负号。无限多个这样的窗使全前缀积分趋于正无穷，因为 \(\int(D_k+T_k)\) 单调且 \(A_2\) 有界。这不要求每一个窗内 \(P_k\) 积分为正，早些时候形成的速度也可以暂时供给。

真实压力在整个向内区的累计净功却有界。取 (2) 的 \(m=2,\phi=0\)，动能有界，\(\int_a^{T_*}\int(|\nabla w_+|^2+w_+^2/r^2)<\infty\)。剩下的 \(\int w_+f^2/r\) 在固定近轴柱内用 \(G_0\int|v/r||f/r|\)，在外面用 \(E_a\int b_0dt\)，其中 \(b_0=\|u\|_\infty/R_0\)。故若 (11) 无界，
\[
             \int_a^T\!\int \min(w_+,K)\partial_r p\,d\mu dt
                       \longrightarrow-\infty .
\]
两部分是按速度幅度的拆分，在同一点可以同时非零。无界的是相反方向的累计转移，不能从总能量有限直接推出矛盾。

## 4. 能否让旋流产生的压力单独支付

取 \(p_\theta=(-\Delta)^{-1}\operatorname{div}\operatorname{div}
(f^2 e_\theta\otimes e_\theta)\)，\(p_b\) 同样由子午速度张量产生。由轴对称性混合张量的二次散度为零，故 \(p=p_b+p_\theta\)。Plancherel 给
\(\int |p_\theta|^2d\mu\le C V\)。实际上
\[
                     \int_a^{T_*} V(t)dt<\infty .                 \tag{12}
\]
近轴柱内用 \(f^4\le G_0^2(f/r)^2\)。在外部对 \(\sqrt r\,\chi(r)f\) 用二维 \(\|F\|_4^4\le C\|F\|_2^2\|\nabla F\|_2^2\)，其中 \(\chi=0\) 于 \(r<R_0/2\)，在 \(r\ge R_0\) 为一，零延拓到整个平面。右侧受 \(C E_a(\int|\nabla f|^2d\mu+E_a/R_0^2)\) 控制，左侧控制 \(R_0\int_{r\ge R_0} f^4d\mu\)。这里使用动能耗散，没有得到 \(\int V^2dt<\infty\)。

由 (6) 与 \(K/r\le w_+/r\) 于活跃区，旋流压力在 (9) 中的累计贡献连绝对值积分都有限。对 (8)，\(p_A\) 中来自旋流的部分为 \(p_\theta+\int_r^\infty f^2d\rho/\rho\)，第二项同样由 (3) 附近的二范数估计和 (12) 控制。若 (11) 发散，必有
\[
 -\int_a^T\int_{w>K}(p_b-\bar p_{b,J,2})(\partial_z b-K/r)\,d\mu dt
                    \longrightarrow+\infty .                   \tag{13}
\]
由于应变项平方可积，同一活跃区内这个压力振荡的时空平方积分必须发散。若在某组从 \(a\) 起的前缀有 \(N\) 次如上供给，它的平方积分至少为 \((c_1N-C)_+^2/C_2\)，其中 \(c_1\) 为 (11) 的系数，\(C_2>0\) 可取应变项平方积分的统一正上界，\(C\) 含固定初始库存及旋流压力总上界。只用真压力原式的二次动能检验。乘子换成 \(g^2\) 后这里不能沿用此结论。

## 5. 无需预设临界幅度时的真压力检验

即便只知道 \(X_1\ge\delta\) 反复出现，仍能在一列真实速度门槛上定位压力输入。取 \(k=c\delta/(2\ell)\)。由
\[
 \min(1,w_0)hF_c\le k/c+
           \frac{G_0^2}{c^3\sqrt{E_a}}\|(w-kR/h)_+\|_{2,\mu}
\]
可在每个这样的窗内取时刻 \(t_j\)，有
\(\tfrac12\int(w(t_j)-K_j)_+^2d\mu\ge e_1>0\)，其中 \(K_j=kR(t_j)/h(t_j)\)。这是在 (5) 的空间 Cauchy–Schwarz 中只对超额速度使用二范数。以下每个回看段上门槛保持为常数 \(K_j\)。

令 \(\ell_j=E_a^{2/3}K_j^{-4/3}\)，对充分晚的 \(j\) 有
\([t_j-\ell_j,t_j]\subset[a,T_*)\)。在该段前半选 \(s_j\) 使
\(\|\nabla u(s_j)\|_2^2\le2\int_{t_j-\ell_j}^{t_j}\|\nabla u\|_2^2dt/\ell_j\)。三维 Sobolev 给
\[
 \int(w(s_j)-K_j)_+^2d\mu\le C K_j^{-4}\|\nabla u(s_j)\|_2^6=o(1)
\]
因为 \(K_j^4\ell_j^3=E_a^2\)。由 (2)，在 \([s_j,t_j]\) 上
\[
              \int_{s_j}^{t_j}\int(w-K_j)_+\partial_r p_b\,d\mu dt
                         \ge e_1-o(1).
\]
用了 (12) 及同一尾部耗散趋零。可继续抽取回看段内部不交的子列，未声称每个固定长度的原窗都可这样不交结算。各次使用的是不同的速度门槛，不能由此直接推出 (11) 的同一移动门槛结论。

## 6. 接回上次的小内圈假设

若对某个固定 \(c>0\) 满足[原窗口 (4)](../record-remainder-20261226/windows.md) 的内圈上界，暂不要求该稿常数 (3) 足够小，则
\[
 W_*(s)=h^{1/4}\sqrt{\max_{a\le v\le t(s)}V(v)}
\]
仍有界，这是原稿先得到的幅度界。按原稿定义，\(J_c^{\rm in}\) 表示外部全部四次正功优先分配后，内圈仍须承担的纪录增长率。令 \(\mathcal C\) 为真实纪录时刻。在接触集上 \(W_*=w_0\)，故
\[
 \frac{d}{ds}W_*^2
 \le4[h(J_c^{\rm in}+b_0)-1/8]W_*^2
                  +4h\,\mathbf1_{\mathcal C}w_0^2 F_c .
\]
若这些固定长度晚窗里的 \(X_2\to0\)，最后一项在每窗的积分趋零，因为 \(W_*\) 有界。前面的齐次因子由原 (4) 与 \(b_0\) 可积性给出指数衰减。积分因子公式按长度 \(\ell\) 的窗拆开，固定早段指数衰减，晚段为趋零的窗上界乘可和的几何权，得 \(W_*\to0\)。由[原窗口 §3](../record-remainder-20261226/windows.md) 延拓。

所以在内圈已满足该上界而仍假设首次奇异的分支，必有任意晚的窗 \(X_2\ge\delta>0\)。对某个固定 \(k>0\) 必须发生 (11)、(13)，并有[上次终端 (15)](../record-remainder-20261226/trace.md) 要求的轴上奇异动能。若对趋零的一列固定 \(k>0\) 各有 (13) 左侧的全前缀上界，即可排除此分支。理由是 (10) 对每个 \(0<k<c\delta/\ell\) 都给固定正下界。各 \(k\) 的结论分别使用，不相加。
