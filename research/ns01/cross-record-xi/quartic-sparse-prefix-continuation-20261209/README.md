# 四次旋流延拓的稀疏前缀与跨窗入口涡量

2026-12-09（Asia/Shanghai）。推导基准 eac81016f4241bd153cba24e0cd49b83110e1dfc。承接 [公开文献复盘](../../signed-quartic-literature-review-20261209.md) 与 [#399 的原联合接收](../quartic-terminal-ring-short-age-20261209/README.md)。固定同一个三维全空间无外力轴对称强解、同一个正规截点 \(a\) 和候选首次奇异时刻 \(T_*>a\)，采用 Shahmurov v1 §2 的假设与 \(d\mu=r\,dr\,dz\) 归一化。

## 1. 临界累计的延拓判据

令 \(h=T_*-t\)、\(\tau=\log((T_*-a)/h)\)、\(V_4(t)=\int |u^\theta|^4d\mu\)。设
\[
 A(\tau)=\nu^{-7/2}\sqrt h\,V_4(t(\tau)),\qquad
 H(\tau)=C_4\int_0^\tau A(q)^2\,dq=C_4\nu^{-7}\int_a^{t(\tau)}V_4(t)^2\,dt,\qquad
 p(\tau)=H(\tau)-\tfrac32\tau .
\]
\(C_4\) 为原文 (16) 的常数。令 \(Y=\|\omega^r/r\|_2^2+\|\omega^\theta/r\|_2^2\)，\(y(\tau)=\nu^{-1/2}h^{3/2}Y(t(\tau))\) 为同一解的尺度化配对涡量能量。

若 \(T_*\) 是首次奇异时刻，则有常数 \(K>0\) 仅依赖下文的 Hodge 常数，使每个入口 \(s\ge0\) 都满足
\[
 \boxed{\quad
 \int_s^\infty e^{-2[p(q)-p(s)]}\,dq\le4(1+K y(s)^2).
 \quad} \tag{1}
\]
因此 \(\int_0^\infty e^{3q-2H(q)}\,dq=\infty\) 足以延拓。若解已越过 \(T_*\)，\(V_4\) 在末段有界，\(H\) 有限，该积分必发散。在这类强解与有限候选时刻内，级数的对应结论见下文。

(1) 给出 \(p(S)\to+\infty\)。因此一列 \(S_j\to\infty\) 满足 \(H(S_j)\le\frac32 S_j+O(1)\) 即足以延拓，并涵盖原定理 2.2 将严格 limsup 放宽到严格 liminf 的情形。它也纳入原引理 2.4 的全前缀 \(H(q)\le\frac32 q+\frac12\log(1+q)+C\) 条件。再加上 \(\frac12\log\log(e+q)\) 仍足以延拓，因为相应积分下界为常数乘 \(((1+q)\log(e+q))^{-1}\)。[Shahmurov v1 定理 2.2、引理 2.4 与原常数](https://arxiv.org/html/2610.24142v1#S2) · [定理 8.1，式 (77)](https://arxiv.org/html/2610.24142v1#S8.Thmtheorem1)

对于任意 \(0\le s<S\)，首次奇异还要求
\[
 \boxed{\quad H(S)-H(s)\ge\tfrac32(S-s)-\tfrac12\log(1+K y(s)^2)-C_{\rm win}.\quad} \tag{2}
\]
这里可取 \(C_{\rm win}=(3+\log4)/2\)。因为 \(H\) 非降，若 \(S-s\ge1\)，最后一个单位窗口对 (1) 的贡献至少为 \(e^{-3}e^{-2[p(S)-p(s)]}\)。同一观察用于一列趋远的单位窗口及 (1) 的可积尾，即得 \(p(S)\to+\infty\)。若 \(S-s<1\)，直接用 \(H(S)\ge H(s)\) 补齐 (2)。所以一次经过核验的有限窗口违反 (2) 也足以延拓。

## 2. 解析证明

取原文配对涡量耗散 \(Z\ge0\) 及物理 Hodge 常数 \(C_{\rm H}>0\)。记 \(U=u^r/r\)。使用
\[
 Y_t+\nu Z\le C_4\nu^{-7}V_4^2Y,\qquad
 \|U\|_\infty\le C_{\rm H}(YZ)^{1/4},\qquad
 (V_4)_t\le4\|U\|_\infty V_4 .
\tag{3}
\]
第三式来自原四次旋流恒等式与正四次耗散。[原配对能量与 Hodge](https://arxiv.org/html/2610.24142v1#S2) · [原四次旋流恒等式](https://arxiv.org/html/2610.24142v1#S6)

设 \(z(\tau)=\nu^{1/2}h^{5/2}Z(t(\tau))\)，\(Q=e^{-p}y\)，\(w=e^{-p}z\)，\(E=e^{-2p}\)。由于 \(dt=h\,d\tau\)，(3) 给
\[
 Q'+w\le0,\qquad (Q^2)'\le-2Qw,\qquad
 h\|U\|_\infty\le C_{\rm H} e^{p/2}(Qw)^{1/4}.
\tag{4}
\]
故 \(Q\) 非负非增，固定同一截点下 \(\int_s^S w\le Q(s)-Q(S)\)。加权消耗 \(Qw\) 也由单一势能 \(Q^2/2\) 支付，可以在不相交窗口上直接相加。

设 \(b=2C_4 A^2/3\)、\(\phi=(b-1)/(b+1)\)。有 \(-1\le\phi<1\)、\(p'=\frac32(b-1)=3\phi/(1-\phi)\)。由 (3)，\(b'\le(-1+8h\|U\|_\infty)b\)，因此
\[
 \phi'\le \tfrac12(1-\phi^2)(-1+8h\|U\|_\infty).
\]
该式在 \(A=0\) 也成立。关键是
\[
 2p'\phi+\tfrac12(1-\phi^2)=\frac{6\phi^2}{1-\phi}+\tfrac12(1-\phi^2)\ge\tfrac12 .
\]
于是由 (4) 与 Young 不等式，
\[
 (E\phi)'\le-\tfrac12 E+4C_{\rm H}E^{3/4}(Qw)^{1/4}
              \le-\tfrac14 E+C_{\rm Y}Qw .
\]
选 \(K>0\) 使 \(2K-C_{\rm Y}\ge1\)。设 \(\mathcal L=E\phi+KQ^2\)，得到
\[
 \mathcal L'+\tfrac14 E+Qw\le0 . \tag{5}
\]

如果某一正规时刻 \(\mathcal L\le0\)，由 \(E>0\) 可取一个稍晚的 \(s_0\) 使 \(\mathcal L(s_0)<0\)。随后 \(g=-\mathcal L>0\)，且 \(g\le E\)、\(g'\ge E/4\ge g/4\)。所以 \(E(S)\ge g(s_0)e^{(S-s_0)/4}\)，这使 \(\limsup H(S)/S\le 3/2-1/8<3/2\)。此时直接用原定理 2.2 延拓。首次奇异历史因而必须在每个正规切片满足 \(\mathcal L>0\)。把 (5) 从 \(s\) 积到任意 \(S\)，丢去非负的终端 \(\mathcal L(S)\)，再以 \(\mathcal L(s)\le E(s)(1+K y(s)^2)\) 估计入口，即得 (1)。PDE 输入全来自同一真实历史上的 (3)。式 (5) 中的 \(Qw\) 来源于配对涡量耗散的积分因子，并未给出物理动能耗散或原 \(D_4\) 的额外支付额度。

## 3. 用原四次块复查

对原 \(t_n=T_*-(T_*-a)4^{-n}\)、\(B_n=\int_{t_n}^{t_{n+1}}V_4(t)^2dt\)、\(\tau_n=n\log4\)，得到
\[
 \boxed{\quad \text{延拓}\ \Longleftrightarrow\
 \sum_{n\ge1}\exp\!\left[3n\log4-2C_4\nu^{-7}\sum_{j<n}B_j\right]=\infty .\quad} \tag{6}
\]
连续积分与该级数等价，因为在 \([\tau_n,\tau_{n+1}]\) 上，\(e^{-2p(\tau)}\) 介于 \(e^{-3\log4}e^{-2p(\tau_{n+1})}\) 与 \(e^{3\log4}e^{-2p(\tau_n)}\) 之间。首次奇异时还必须有 \(C_4\nu^{-7}\sum_{j<n}B_j-\frac32 n\log4\to+\infty\)。(2) 允许只检查移动块带。若有越来越长的连续块带，其实际块平均低于临界常数一个固定幅度，且入口 \(\log(1+y(m\log4))=o(n-m)\)，便足以延拓。

对非零旋流，原恒等式给 \(\mathcal N=\tfrac14\log(V_4/V_4(a))\)。[#389 的连续高幅约化](../quartic-high-amplitude-birth-20261209/README.md) 和固定截点的实际继承流给 \(\mathcal N=N_{\rm joint}+R\)，\(R\) 有有限极限。保留 [#399 的同一联合接收](../quartic-terminal-ring-short-age-20261209/README.md) 则有
\[
 H(S)-H(s)=C_4 A(s)^2\int_s^S
 e^{8[N_{\rm joint}(t(q))-N_{\rm joint}(t(s))+R(q)-R(s)]-(q-s)}\,dq .
\tag{7}
\]
\(N_{\rm joint}\) 取同一固定 \(a\) 的前缀差，其中保留旧与近期源及原轴向、角向的带符号配对。尾项 \(R\) 的窗口乘子一致趋 1。验证严格平均缺口可用这一乘子作晚时比较。验证临界处的加性余量与 (6) 则须保留准确的实际 \(V_4\) 或取得充分精确的累计校准。

## 4. 标量边界与接续

取任意 \(\epsilon>0\)，令 \(p(q)=\frac12\log(1+q)+(\frac12+\epsilon)\log\log(e+q)\)，\(C_4 A^2=\frac32+p'\)。此时 \(E=e^{-2p}\) 可积。选 \(c>0\) 使 \(4C_{\rm H}c^{1/4}\ge1/2\)，再取 \(Q(0)^2>2c\int_0^\infty E\)，令 \(Q(q)^2=Q(0)^2-2c\int_0^q E\)、\(w=cE/Q\)、\(y=e^p Q\)、\(z=e^p w\)。可直接验证 \(Q'+w=0\)、\(yz=c\)。由于 \(A\) 非增，(3) 对应的标量不等式 \((\log A)'\le-1/2+4C_{\rm H}(yz)^{1/4}\) 成立。模型容许 (1) 并维持临界正块平均。这是现有标量估计的相容性检验。排除该类型需要真实 NS 的附加约束。

(1)、(2)、(5)、(6) 为手工连续解析推导，已在会话内逐式交叉复核，尚待外部独立复核与首创性核对。BRK 已同头回读历史快照 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。本命题无新增 Lean 证书。下一项在固定 #399 分账上用实际剩余有符号功验证 (7) 的低累计前缀，或用真实 \(J,G\) 动力学检验长欠额块带的入口 \(y\) 能否反复维持。原 Ξ 的 \(P_c/256+C\)、原续解桥与同族 Hall 各自开放。
