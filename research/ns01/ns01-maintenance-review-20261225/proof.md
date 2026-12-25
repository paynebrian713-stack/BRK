# 首次奇异假设下，多少次向内位移必须在同一条历史上发生

2026-12-25，NS-01 复盘附稿。基准为 BRK [0bfd532](https://github.com/paynebrian713-stack/BRK/commit/0bfd532d3af7fddd7030719766c8456c941ec1e5)。以下是本次复盘得出的解析候选，供逐式复核。结论针对真实解上的向内径向速度，原四次净功另有空间权重。

## 1. 命题与量词

取全空间、无外力、黏性一的三维轴对称不可压缩 NS 强解，初值无散、有限能量，属 \(H^k,\ k\ge3\)。设 \(T_*\) 是有限首次奇异时刻，固定 \(0<a<T_*\)，取
\[
 S=S(t)=\log\frac{T_*-a}{T_*-t},\qquad
 m(t)=\|(u^r)_-(t)\|_\infty,\qquad
 E_m(t)=\int_a^t m(v)^2\,dv .
\]
上确界在每个时刻对全空间取，位置可变。本文一律使用自然对数，把长度和时间单位固定后作比较。无需预设初始环量在全空间有界。下文给出三项必要条件。

**逐前缀下界。** 存在只依固定历史与截点的常数 \(C\)，对所有充分晚的 \(t<T_*\) 有
\[
 E_m(t)\ \ge\ \tfrac34 S\big(\log S-\tfrac12\log\log S-C\big).       \tag{1}
\]

**沿序列与有界增长分支的加强。** 恒有
\[
 \limsup_{t\uparrow T_*}\frac{E_m(t)}{S(t)\log S(t)}\ge1 .
 \tag{2}
\]
如果 \(E_m(t)=O(S\log S)\) 在整个后段成立，则 (1) 中的 \(3/4\) 可换成 \(1\)，常数 \(C\) 允许改变。

**在互不重叠时段上的要求。** 对每个足够晚的 \(t\)，存在同一个 \(\sigma\le t\)，\(\sigma\to T_*\)，以及 \(K_0=\frac{3}{4\log 2}S+O(1)\) 个倍减时段和一个末段，互不重叠，均在 \([a,t]\)。对这些区间 \(I_j\) 定义
\[
 b_j=|I_j|^{-1/2}\int_{I_j}m,\qquad
 \sum_j b_j^2\le E_m(t),\qquad
 \sum_j b_j\ \ge\ (3/4-o(1))S\sqrt{\log S}.                          \tag{3}
\]
特别地，若所选报告满足 \(E_m(t)\le K S\log S\)，则其中至少 \(c_K S\) 个互不重叠的时段分别有 \(b_j\ge\frac14\sqrt{\log S}\)。这里仅对这项计数允许沿子列假设上界。所有区间共用一个中心终点来划分。不同报告可以使用同一段旧历史。

## 2. 固定正截点以后的控制

写 \(d\mu=r\,dr\,dz\)，省略角向常数。置
\[
 f=u^\theta,\quad \Gamma=rf,\quad F=f/r,\quad U=u^r/r,\quad
 J=\omega^r/r=-F_z,\quad G=\omega^\theta/r .
\]
对 \(i=J,G\) 定义
\[
 Y_i=\|i\|_{2,\mu}^2,\quad Z_i=\|\nabla i\|_{2,\mu}^2+\|i(0,\cdot)\|_{2,z}^2,\quad
 B(t)=\sum_{i=J,G}\left(\sup_{a\le v\le t}Y_i(v)+\int_a^t Z_i\,dv\right).
\]
\(B\) 连续、非降，控制整个前缀。\(Y,Z\) 分别表示两项之和。

先验证 \(\int_a^{T_*}\|u\|_\infty dt<\infty\)。以全三维范数写 \(P=\|\nabla u\|_2^2,\ Q=\|\Delta u\|_2^2\)。基础能量给 \(\int P<\infty\)。把方程与 \(-\Delta u\) 配对，非线性由 \(C P^{3/4}Q^{3/4}\) 控制，得 \(P'+Q\le C P^3\)。除以 \((1+P)^2\)，用 \((-1/(1+P))'=P'/(1+P)^2\)，得 \(\int Q/(1+P)^2<\infty\)。三维 Agmon 界 \(\|u\|_\infty\le C P^{1/4}Q^{1/4}\) 可直接分低高频，对 \(\int|\hat u|\) 用半径 \(R\) 切成 \(C(R^{1/2}P^{1/2}+R^{-1/2}Q^{1/2})\) 再优化。时间 Hölder 作用于 \(P^{1/4},[Q/(1+P)^2]^{1/4},(1+P)^{1/2}\) 给出所需可积性。

令 \(C_0=\|f(a)\|_\infty\)，在 \(r>0\) 考虑半轴方程
\[
 q_v=q_{rr}+m(v)q_r,\quad q(0,v)=0,\quad q(r,a)=C_0r .
\]
可先以 \(C_0\min(r,R)\) 为初值求解再令 \(R\uparrow\infty\)。截断解非负，比较平移 \(r\mapsto r+\epsilon\) 得径向非降。线性增长的超解 \(C_0(r+\int_a^v m)\) 给局部一致上界。由内点抛物正则性和零边值取极限，在每个正规前缀得到非降的 \(q\)。也可用带吸收边界的一维扩散表示定义该极限。环量满足 \(L_\Gamma\Gamma=0\)，其中 \(L_\Gamma=\partial_v+u^r\partial_r+u^z\partial_z-\partial_{rr}+r^{-1}\partial_r-\partial_{zz}\)。于是
\[
 L_\Gamma q=(m+u^r+1/r)q_r\ge0,\qquad
 |\Gamma(v,r,z)|\le q(r,v)\le C_0\left(r+\int_a^v m\right)\le C(1+r).
 \tag{4}
\]
比较时用极限 \(q\) 对 \(\pm\Gamma\)。在任意固定正规前缀，加 \(\varepsilon e^{Kv}(1+r^2+z^2)\) 处理无穷远，取 \(K\) 足够大，再去掉屏障。轴上由正则性及零边值取极限。这个步骤使后面的常数无需依赖全局 \(\|\Gamma_0\|_\infty\)。

## 3. 配对涡量的全前缀至少有多大

沿用 [BRK #414 式 (1)–(6)](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/proof.md) 的物理能量式
\[
 \tfrac12 Y_i'+Z_i=I_i,\qquad
 I_J=\int f(J_zU_r-J_rU_z)d\mu,\qquad I_G=-2\int FJG\,d\mu .       \tag{5}
\]
Hodge 估计为 \(\|\nabla U\|_2\le\|G\|_2,\ \|\nabla^2 U\|_2\le C\|\partial_z G\|_2\)，由带正轴迹的物理分部积分可得。因而 \(\|U\|_\infty\le C(Y_G Z_G)^{1/4}\)。还可直接使用下列原文的局部估计，其证明只需要相应切片上的范数。[Li–Liu–Zhang，式 (2.2)–(2.3)](https://arxiv.org/html/2612.39204v1#S2)

令 \(M(v)=\|f(v)\|_\infty\)。对 \(I_G\) 用 \(\int |JG|\,drdz\le\int r(|J_rG|+|JG_r|)\,drdz\) 和 Cauchy，对 \(I_J\) 用上面的 Hodge 界，得
\[
 Y'+Z\le C M^2Y,\qquad
 \int_x^y\|U\|_\infty dv\le C(y-x)^{3/4} B(y)^{1/2}.                \tag{6}
\]
第二式也能只用 \([x,y]\) 这一段的上确界和积分。旋流方程在 \(|f|\) 最大点给 \(M'\le\|U\|_\infty M\)。当 \(M>2C_0\)，由 (4) 在最大点有 \(rM\le 2C_0\int_a^{T_*}m\le C_1\)，可取 \(C_1>0\)。由角向黏性再得
\(M'\le\|U\|_\infty M-M^3/C_1^2\)。这些不等式按上 Dini 导数使用，正时刻正规切片在无穷远衰减。

写 \(h=T_*-t\)。若 \(h^{3/2}B(t)\) 足够小，则 \([t-h,t]\) 的应变积分至多为一。若段内有一次 \(M\le2C_0\)，则 \(M(t)\le 2eC_0\)。若整段在阈值以上，对 \(M^{-2}\) 积分得 \(hM(t)^2\le e^2 C_1^2/2\)。两种情形均给 \(hM(t)^2\le C\)。从 \(t\) 往后，在应变积分尚不超过一的区间，\(M\le eM(t)\)，(6) 给 \(\sup Y+\int Z\le C Y(t)\)。再用 (6) 将应变积分压到 \(1/2\)，连续性使控制延至 \(T_*\)。

说明这足以延拓。子午速度 \(b=(u^r,u^z)\) 的旋度为 \(\omega^\theta e_\theta\)。其涡量方程的拉伸为 \(U\omega^\theta\)，源为 \(\partial_z(f^2/r)\)。乘 \(\omega^\theta\) 用 Young，右侧至多为 \(\|U\|_\infty\|\omega^\theta\|_2^2+C M^2\|F\|_2^2\) 加可吸收的半份梯度。原动能给 \(\int\|F\|_2^2<\infty\)，故 \(\sup\|\omega^\theta\|_2<\infty\)。于是 \(b\) 在 \(L^\infty_t L^6_x\) 有界，\(f\) 由能量与 \(M\) 也在此空间有界。标准次临界续解成立，也可用 \(P'+Q\le C\|u\|_6^4 P\) 回到强解局部理论。首次奇异假设因此要求
\[
                         B(t)\ge c h^{-3/2}                         \tag{7}
\]
对每个足够晚的 \(t\) 成立。这个界使用此前的上确界及积分，不能替换成单张切片的 \(Y(t)\)。

## 4. 每个足够大的纪录以前都必须有一次近轴环量超阈

令 \(t_N\) 为 \(B\) 首达 \(e^{4N}\) 的时刻。证明对每个充分大的整数 \(N\)，必有
\[
 a\le \sigma_N\le t_N,\quad 0<r_N\le e^{-N},\quad z_N\in\mathbb R,
 \qquad |\Gamma(\sigma_N,r_N,z_N)|>2N^{-3}.                         \tag{8}
\]
这里只需较弱的多项式门槛。以下重新证明首达前的结论，使用 [Li–Liu–Zhang 的切片方法，式 (2.4)–(2.6)](https://arxiv.org/html/2612.39204v1#S2)。该文更强的 \(N^{-1/4}\) 环量条件采用自己的首达高度和附加假设。

反设有无穷多个 \(N\) 在整个 \([a,t_N]\) 内柱上满足 \(|\Gamma|\le 2N^{-3}\)。记 \(B_N=e^{4N}\)。对 \(W=J,G,\partial_rU,\partial_zU\) 有
\[
 \|W(r,\cdot)\|_{2,z}^2\le C(1+|\log r|)
       \big(\|\partial_r W\|_2^2+\|rW\|_2^2\big),\quad 0<r\le1 .
\]
这是从 \([1,2]\) 上的平均点积分到 \(r\) 后用 Cauchy。括号沿 \([a,t_N]\) 的积分至多 \(C(B_N+1)\)。其中 \(rJ,rG,r\nabla U\) 的时空平方可积性来自原动能，特别是 \(r\nabla U=\nabla u^r-e_r U\) 在子午坐标的恒等式。二阶导数用上文 Hodge 界。

对 \(p=1,2\) 写 \(A_p(v)=\int_0^{e^{-N}}\|\Gamma(v,r,\cdot)\|_\infty^p(1+|\log r|)\,dr/r\)。在 \(e^{-3N}<r<e^{-N}\) 上有 \(A_p\) 的这部分至多 \(C N^{2-3p}\)。更内层用一维轴向积分得
\[
 \int_0^R\|\Gamma(v,r,\cdot)\|_\infty^2\frac{dr}{r}
 \le 2R\|u(v)\|_2\|J(v)\|_2\le C R e^{2N}.
\]
这是因为 \(\|\Gamma(r)\|_\infty^2\le 2r^3\|f(r)\|_{2,z}\|J(r)\|_{2,z}\)。把 \(R=e^{-3N}\) 逐次减半，按层用 Hölder 得内层 \(\le C(1+N)e^{-pN/2}\)。所以 \(\sup_{[a,t_N]}A_p=o(1)\)。切片界给出内柱估计，外部用
\[
 e^{-4N}{\bf1}_{r>e^{-N}}|\Gamma|^p/r^4 .
\]
由 (4) 这个乘子一致有界，且几乎处处趋零。在整个 \([a,T_*)\) 上以 \(r^2|W|^2\) 为可积支配的基础，用支配收敛。两区合并即
\[
 \int_a^{t_N}\!\int \frac{|\Gamma|^p}{r^2}|W|^2d\mu\,dv=o(B_N).
\]
现在 \(\int|I_G|\le\int |\Gamma|(J^2+G^2)/r^2=o(B_N)\)，且 \(\int|I_J|\le(\int Z_J)^{1/2}(\int\!\!\int \Gamma^2|\nabla U|^2/r^2)^{1/2}=o(B_N)\)。由 (5) 分别控制上确界与累计耗散，得 \(B_N\le C+o(B_N)\)，矛盾。这证明 (8)。每个正规紧前缀上 \(|\Gamma|\le C r\)，故 \(\sigma_N\to T_*\)。

## 5. 把一个近轴点锁到同一终点上的很多回看尺度

取固定 \(0<h_0<(T_*-a)/3\)，对 \(\sigma>a+h_0\) 写
\[
 D_\sigma(h)=\int_{\sigma-h}^{\sigma}m(v)\,dv,\quad
 A_\sigma(s)=\frac{D_\sigma(h_0e^{-s})}{\sqrt{h_0e^{-s}}},\quad
 P_\sigma(L)=\int_0^L (1+A_\sigma(s))e^{-A_\sigma(s)^2/4}\,ds .
\]
沿用 [Shahmurov 的移动边界热比较，引理 4.1、定理 4.2](https://arxiv.org/html/2604.21213v3#S4) 及[推论 5.2 的逐点式](https://arxiv.org/html/2604.21213v3#S5)。原文在有界包络上论证。为核清 (4) 的线性增长，令 \(\tau=\sigma-v,\ s=\log(h_0/\tau),\ y=(r-D_\sigma(\tau))/\sqrt{\tau}\)。由 \(q_v=q_{rr}+m q_r\) 有 \(w(y,s)=q(r,v)\) 满足
\[
 w_s=w_{yy}-\tfrac y2 w_y,\quad y>-A_\sigma(s),\quad w(-A_\sigma(s),s)=0 .
\]
在 \(s=0\)，(4) 给 \(w\le C(1+\sqrt{h_0}|y|)\)，其高斯能量对 \(\sigma\) 一致有界。先在截断初值的半轴解上积分，零边值使移动下端无贡献。由高斯 Hardy 界
\[
 \frac d{ds}\int w^2 e^{-y^2/4}dy
 =-2\int |w_y|^2 e^{-y^2/4}dy
 \le -c(1+A_\sigma)e^{-A_\sigma^2/4}\int w^2 e^{-y^2/4}dy .
\]
常数与截断高度无关，可单调取极限。最后在剩余时间 \(\tau=4r^2\) 的切片，把平移到移动边界上的热解作零延拓，以全线热核从上方比较。在 \(y\) 变量中核正比于 \(e^{-(y-1/2)^2/4}\)，与高斯能量配对用 Cauchy，余因子的平方积分有限。故对 \(4r^2<h_0\) 有
\[
 |\Gamma(\sigma,r,z)|\le C e^{-cP_\sigma(\log(h_0/(4r^2)))}.        \tag{9}
\]
这里 \(\int m<\infty\) 保证线性包络的初始高斯能量一致。所求的 \(\int m^2\) 还未使用。

令 \(L=2N+\log(h_0/4)\)。由 (8)–(9) 及单调性，
\[
                 P_{\sigma_N}(L)\le C\log N.                         \tag{10}
\]
这给同一终点的尺度密度。任取 \(0<\delta<1\)，在 \(0\le s\le L\) 中满足 \(A_{\sigma_N}(s)\le2\sqrt{(1-\delta)\log L}\) 的集合长度为 \(O_\delta(L^{1-\delta}\sqrt{\log L})=o(L)\)。因为 \((1+x)e^{-x^2/4}\) 在该区间的最小值对大 \(L\) 位于右端。特别地，
\[
          \int_0^L A_{\sigma_N}(s)\,ds\ge(2-o(1))L\sqrt{\log L}.      \tag{11}
\]

## 6. 去掉窗口重叠，得到原时间的价格

取 \(x=A_{\sigma_N}^2/4\)。原函数 \((1+2\sqrt x)e^{-x}\) 在零点附近不凸。用全域下界 \(g(x)=\sqrt{1+x/2}\,e^{-x}\)，有 \(g''/g=1-1/(x+2)-1/[4(x+2)^2]>0\)。Jensen 给 \(g(\bar x)\le C\log L/L\)。先得 \(\bar x\ge\log L-\log\log L-C\)，再代回平方根，得到
\[
 \tfrac14\int_0^L A_{\sigma_N}^2ds
       \ge L(\log L-\tfrac12\log\log L-C).
 \tag{12}
\]
同样下界适用于上限 \(L'\in[L/2,L]\)，相应把右侧 \(L\) 改成 \(L'\)。另一方面，令 \(p(x)=m(\sigma_N-x)\)，一维 Hardy 界给
\[
 \int_0^L A_{\sigma_N}^2ds
 =\int_{h_0e^{-L}}^{h_0}\frac{(\int_0^h p(x)dx)^2}{h^2}\,dh
 \le4\int_0^{h_0}p^2dx\le4 E_m(\sigma_N).                           \tag{13}
\]
中间一步可先把下限放到零，再分部积分并用 Cauchy。上端边界项非正，零端由 \(p\in L^2\) 消失。整个估计只扣一次原时间积分。

对任意充分晚的 \(t\)，取 \(N=\lfloor3S(t)/8-C_2\rfloor\)，选定充分大的常数 \(C_2\) 后，(7) 保证 \(e^{4N}\le B(t)\)。所以 \(\sigma_N\le t_N\le t\)，\(L=\frac34 S+O(1)\)。(12)–(13) 给 (1)。

现在取 \(K_0=\lceil L/\log 2\rceil\)，\(h_j=h_0 2^{-j}\)。在距 \(\sigma_N\) 的反向时间里取 \(I_j=(h_{j+1},h_j]\) 及最后的 \([0,h_{K_0}]\)。把这些区间映回物理时间。Cauchy 给 \(\sum b_j^2\le E_m(t)\)。换序得
\[
 \int_0^L A_{\sigma_N}(s)ds\le
 2\int_0^{h_0} p(x)\big[\max(x,h_{K_0})^{-1/2}-h_0^{-1/2}\big]dx
 \le 2\sum b_j .
\]
每个倍减区间的长度恰为其左端点，末段长度为 \(h_{K_0}\)。故由 (11) 得 (3)。让 \(\mathcal B=\{j:b_j\ge\frac14\sqrt{\log S}\}\)。其补集的和至多 \((3/(16\log 2)+o(1))S\sqrt{\log S}\)，严格低于 (3) 的下界。因此存在绝对 \(c>0\) 使
\[
             |\mathcal B|\,E_m(t)\ge c S^2\log S .                  \tag{14}
\]
这条乘积界同时允许许多时段持续供给，或少数时段付出更高平方代价。它不要求各段对应不同涡结构。

## 7. 截断最近端，检查更强的时钟常数

若 \(E_m/(S\log S)\) 在晚段无界，(2) 自动成立。否则在 \(N\) 足够大时取 \(t^+\) 使 \(S(t^+)=\frac83(N+C_2+1)\)，仍有 \(t_N\le t^+\) 及 \(E_m(t^+)=O(L\log L)\)。另取 \(t^-=T_*-h_0e^{-L}\)，则 \(S(t^-)=L+O(1)\)。把算 \(A_{\sigma_N}\) 的 \(m\) 分成 \(t^-\) 前后两份。后份实际长度至多 \(h_0e^{-L}\)，对 \(s\le L-4\log L\)，
\[
 |A_{\rm post}(s)|^2\le e^{s-L}E_m(t^+),\qquad
 \int_0^{L-4\log L}|A_{\rm post}|^2ds\le L^{-4} E_m(t^+)=o(1).
\]
前份按 (13) 至多有 \(2\sqrt{E_m(t^-)}\) 的 \(L^2_s\) 范数。用三角不等式和 (12) 的截短版，得到
\[
 E_m(t^-)\ge L(\log L-\tfrac12\log\log L-C).
\]
删去 \(4\log L\) 只损失 \(O((\log L)^2)\)，可并入线性误差。相邻 \(N\) 的 \(S(t^-)\) 间隔为二。用 \(E_m\) 的单调性覆盖中间时刻，得到 (2) 与有界增长分支上的加强。

## 8. 把位移读数限制到真实场与新生高源同时克服角向黏性的点

这一步检验更接近原四次功的量。固定任意 \(R>0\)，沿用 [#414 的真实时间标签和低帽能量估计](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/renewal.md)。在每个晚块 \(I_n\)，令 \(g(v)=g_n^+(v)\) 为从该块的首次纪录 \(q_n\) 起，以同一真实漂移、零入口及源 \(\partial_z(F^2-L_n)_+\) 生成的涡量部分，未开门置零。早期固定段可取 \(g=G\)。定义
\[
 U_g=-\partial_z(-\Delta_5)^{-1}g,\quad
 \alpha(v)=\|U(v)-U_g(v)\|_\infty,\quad A(v)=\int_a^v\alpha,\qquad
 b_*(v,r,z)=r\min\{[-U-r^{-2}]_+,[-U_g-r^{-2}]_+\}.
 \tag{15}
\]
新生标签的起点依实际生产纪录，未假设它距离接收块只有固定倍块长。这里的 \(\alpha,A\) 与旧接收门中的同名字母无关。#414 式 (3) 的证明在对概率积分以前已给
\(\int_{I_n}\alpha\le C\sqrt{\epsilon_n}\to0\)：在 \(q_n\) 前用 \(W_G\)，在 \(q_n\) 后用 \(G-g_n^+\) 的物理能量界，再取物理 Hodge 的时间积分。由于块长在 \(S\) 中为 \(\log 4\)，
\[
                           A(t)=o(S(t)).                             \tag{16}
\]
这是原标签所需的输入。直接用 #425 窗口重新划定最新标签时，这个输入需要重证。

写
\[
 m_R(v)=\sup_{0<r\le R,z} b_*(v,r,z),\quad
 E_R(t)=\int_a^t m_R(v)^2\,dv .
\]
它只在真实压缩与新生标签的压缩同时超过 \(1/r^2\) 时读取两者中较小的一项，再乘半径。以下结论对应 (1)–(2) 的主阶。
\[
 \boxed{\quad
 \liminf_{t\uparrow T_*}\frac{E_R(t)}{S\log S}\ge\tfrac34,\qquad
 \limsup_{t\uparrow T_*}\frac{E_R(t)}{S\log S}\ge1 .
 \quad}                                                            \tag{17}
\]
若 \(E_R=O(S\log S)\) 在整个后段成立，则下极限至少为一。半径上限先固定再取极限。下面还限制环量，避免把读数放在旋流为零的位置。

### 8.1. 原继承场的代价进入坐标变换

选连续非降的 \(\eta:[0,\infty)\to[0,1]\)，在 \([0,1]\) 为零，在 \([2,\infty)\) 恒为一。对固定 \(N\) 定义
\[
 m_{R,N}(v)=\sup_{0<r\le R,z}
             b_*(v,r,z)\eta(4N^3|\Gamma(v,r,z)|),\qquad
 E_{R,N}(t)=\int_a^t m_{R,N}^2 .
\]
在 \(0<r\le R,\ |\Gamma|>1/(2N^3)\) 上有
\[
             -u^r-1/r\ \le\ m_{R,N}(v)+\alpha(v)r .                 \tag{18}
\]
这是正部的 Lipschitz 界。环量方程中的 \(+r^{-1}\partial_r\) 与原四次量中的角向损失给出相同门槛。所有量可按本质上确界取值。固定正规前缀上每层 \(\partial_z(F^2-L_n)_+\) 在物理时空 \(L^2\)。先作轴正则光滑源逼近，以 \(-\Delta_3 g\) 测试，扩散给 \(\|\Delta_3 g\|_2^2+2\|g_r/r\|_2^2+\|g_z(0,\cdot)\|_2^2\)，漂移用紧前缀的 \(\|b\|_\infty\) 与 Young 处理。对差使用同一估计并取极限。因此标签有 \(C_vH^1\) 代表（\(g_v,\Delta_3g\in L^2\)），Hodge 速度有 \(C_vL^\infty\) 控制。固定正规前缀中跨块只有有限次切换，可逐段比较。

在一个报告前缀上作变换
\[
             y=e^{A(v)}r,\qquad \tau(v)=\int_a^v e^{2A(p)}dp,\qquad
             m^*(\tau(v))=e^{-A(v)}m_{R,N}(v).
 \tag{19}
\]
由 (16) 与 \(dv=(T_*-a)e^{-S}dS\)，\(\tau_*=\tau(T_*)<\infty\)，而且
\[
                 \int_0^{\tau(t)}(m^*)^2d\tau=E_{R,N}(t).           \tag{20}
\]
从 \(\tau=0\) 取半轴零边值解 \(Q_\tau=Q_{yy}+m^*Q_y,\ Q(y,0)=C_Ry\)。如第 2 节有 \(Q_y\ge0\)，并由线性下解和上解得
\[
 C_R y\le Q(y,\tau)\le C_R(y+\int_0^\tau m^*).
\]
取 \(C_R\) 使 \(C_R\ge C_0\) 且 \(C_R R\ge\sup_{v,z}|\Gamma(v,R,z)|\)，由 (4) 全场的线性包络可行。则 \(1/(2N^3)+Q(e^{A(v)}r,\tau(v))\) 在初始面、轴和侧边均压住 \(|\Gamma|\)。在需要比较的开集 \(|\Gamma|>1/(2N^3)\) 内，它的 \(L_\Gamma\) 为
\[
 e^A Q_y\big(m_{R,N}+\alpha r+u^r+1/r\big)\ge0.
\]
在开集的其余边界由非负性可比。也可用首次严格越界处检验，避免假定等值面光滑。这样保留了旧场的全部费用。它耗去的是后续可用的对数尺度长度 \(2A(t)\)。

### 8.2. 同一环量见证及实际报告的幅度门

给定任一晚报告，仍取第 6 节的 \(N=\lfloor3S/8-C_2\rfloor\)。先沿 \(E_{R,N}(t)\le K S\log S\) 的任意子列工作，\(K\) 固定。此时 \(\int_0^{\tau(t)}m^*\le\sqrt{\tau_* E_{R,N}(t)}\)。对第 4 节的同一个 \((\sigma_N,r_N,z_N)\)，有 \(r_N<R\) 及
\[
 Q(e^{A(\sigma_N)}r_N,\tau(\sigma_N))>1/(2N^3).
\]
在 \(\tau\) 时钟上以固定 \(0<h_*<\tau_*/3\) 重做第 5 节。此时初始高斯能量至多 \(C_R(1+\tau_* E_{R,N}(t))\)。比较常数因而仅多一个关于 \(S\) 的多项式因子。取
\[
 L_0=2N+\log(h_*/4),\qquad L=L_0-2A(t)=\tfrac34 S-o(S)+O(1).
\]
因 \(A(\sigma_N)\le A(t)\)，这个长度可用。比较式取对数给 \(P^*_{\tau(\sigma_N)}(L)\le C_{R,K}\log L\)，星号表示用 \(m^*,h_*\) 读数。用 (12)–(13) 和 (20) 得
\[
 E_{R,N}(t)\ge L(\log L-\tfrac12\log\log L-C_{R,K}).               \tag{21}
\]
若下极限小于 \(3/4\)，可选有界比值的违反子列，立即矛盾。故 (17) 的第一式甚至可在报告 \(t\) 上把 \(E_R\) 换成 \(E_{R,N(t)}\)。环量门在同一报告内固定，不能将不同报告的数值逐项相加。

假如 \(E_R=O(S\log S)\) 在整个后段成立，按第 7 节选 \(t^+\)，本节取 \(A(t^+)\) 计算 \(L\)，并置 \(t^-=T_*-h_*e^{-L_0}\)。末段变时钟长度至多
\[
       e^{2A(t^+)}h_*e^{-L_0}=h_*e^{-L}.
\]
于是第 7 节的截断论证原样给 \(E_R(t^-)\ge(1-o(1))L_0\log L_0\)。这些 \(S(t^-)=L_0+O(1)\) 仍为间距二的网格。由单调性得加强的下极限。若比值在晚段无界，上极限为无穷。这证明 (17)。由于 \(A=o(S)\) 没有更快的一致速率，(17) 只保留主阶。

还可以在两项主阶结论中都保留报告的环量门。写 \(n(v)=\lfloor 3S(v)/8-C_2\rfloor\)（只在晚报告使用），\(\widehat E_R(v)=E_{R,n(v)}(v)\)。这次下标 \(n(v)\) 专指环量门，与涡量标签所属的时间块无关。若 \(\widehat E_R=O(S\log S)\) 在整个后段成立，在上述 \(t^+\) 报告中按较小的 \(j=n(t^-)=(3/4+o(1))N\) 计算 \(m_{R,j}\)。因 \(1/(2j^3)=(32/27+o(1))N^{-3}\)，(8) 的见证仍使比较解在该点至少为 \(cN^{-3}\)。由门的单调性，\(E_{R,j}(t^+)\le\widehat E_R(t^+)\)，上述截尾仍成立，给出 \(\widehat E_R(t^-)\ge(1-o(1))L_0\log L_0\)。再用 \(\widehat E_R\) 的单调性填格即可。若该比值在后段无界，上极限的结论直接成立。因而 (17) 对 \(\widehat E_R\) 同样成立。

### 8.3. 能否在原物理时间看到许多不同的供给段

沿第 8.2 节有界比值的子列，在 \(\tau\) 时钟按第 6 节切分。由 (14) 至少 \(c_{R,K}S\) 个互不相交时段的归一化 \(m^*\) 位移超过 \(\frac14\sqrt{\log S}\)。将它们映回物理时间。因 \(\alpha\ge0,\ \int_a^t\alpha=o(S)\)，其中至多 \(o(S)\) 段有 \(\Delta_I A>1\)。对其余每一段，
\[
 \frac{\int_{\tau(I)}m^*d\tau}{\sqrt{|\tau(I)|}}
 =\frac{\int_I e^A m_{R,N}dv}{\sqrt{\int_I e^{2A}dv}}
 \le e\,\frac{\int_I m_{R,N}dv}{\sqrt{|I|}} .
\]
因此仍有至少 \(c'_{R,K}S\) 个不交物理时段满足 \(\int_I m_{R,N}dv/\sqrt{|I|}\ge (4e)^{-1}\sqrt{\log S}\)。每次非零读数都需要同一位置有 \(|\Gamma|>1/(4N^3)\) 且两个场同时超过门槛。位移可以在不同位置发生。时间不交指接收时段，生成这些场的较早出生区间仍允许重叠。

## 9. 结论强度与未结问题

(1)–(3) 都以同一父解的首次奇异为假设。若能证明 \(\limsup E_m/(S\log S)<1\)，由 (2) 即可续解。上面的常数来自所用估计，最优性未知。定向比对包括 [Zhang 的单侧 Type I 条件](https://arxiv.org/html/2604.07785v1#S1)、[Shahmurov 的滑动位移判据](https://arxiv.org/html/2604.21213v3#S5) 与 [Li–Liu–Zhang 的近轴环量判据](https://arxiv.org/html/2612.39204v1#S1)。这些文献各有原假设。这里的逐前缀系数、无全局环量界的处理、分离时段计数均按本文推导提交审查，未确立文献优先权。

\(E_m\) 取每时刻的空间极值，(17) 缩小到新生场和真实场共同克服角向黏性的位置。基本动能给出的 \(\int\|\nabla u\|_2^2\) 没有提供这些量所需的上界。即使 (21) 的环量门通过，受测位置占原四次密度的比例仍可能很小。时段由同一空间结构长期维持的可能性仍在。把上面的必要条件接回原四次净功、原 Ξ 或 Hall，均需要各自的同一事件族与预算估计。具体方向及证据状态见[复盘](README.md)。
