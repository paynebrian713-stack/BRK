# 上次脉冲缺少的约束，以及改变背景后的新检验

2026-12-26 · NS-01 · [判断](README.md) · [短段](defect.md) · [前段涡量](precursor.md)

## 1. 先核对同一切片

[上次短脉冲](../joint-reception-20261226/pulses.md) 作为标量估计的对照仍成立。它不能直接实现为真实解。这里有两个与间断性无关的理由。

* 令 \(E_a=\|{\bf u}(a)\|_{2,\mu}^2\)。由 \(\|F\|_1\le E_a\) 和
\(\|F\|_2\le\|F\|_1^{2/5}\|F\|_6^{3/5}\)，得
\[
                    V(t)\le E_a^2 C_S^3\mathcal D(t)^{3/2}.       \tag{21}
\]
上次模型在脉冲之间 \(\mathcal D=1\)，却要求 \(\mathcal N(T)\ge(\sqrt2-1)S-O(1)\) 在所有晚期成立。由 \(\mathcal N=\tfrac14\log(V/V(a))\)，这与 (21) 矛盾。
* 另有 \(V^{2/3}\le C_S^2\|f\|_2^{2/3}\|\nabla f\|_2^2\)，右边时间可积。任何**对所有晚终点**成立的 \(\mathcal N\ge cS-O(1)\)，若 \(c\ge3/8\)，都会使 \(\int V^{2/3}dt\) 发散，因为 \(dt=h(a)e^{-S}dS\)。而 \(\sqrt2-1>3/8\)。此论证不排除仅沿一列终点的 \(1/8\) 增长。

## 2. 让标量模型通过这两条检验

设 \(h(a)=1,\ h=e^{-\sigma},\ \delta_n=4^{-n},\ J_n=[n,n+\delta_n]\)，令
\[
 Z(\sigma)=e^{-\sigma/2}+\sum_{n\ge1}\delta_n^{-1}\mathbf1_{J_n},\qquad
 g(\sigma)=\tfrac78\sum_{n\ge1}\delta_n^{-1/2}\mathbf1_{J_n}.
\]
取 \(\mathcal D=Z/h,\ \mathcal A=\mathcal D/4\)。仍用[上次 (16)](../joint-reception-20261226/budget.md) 的同一个时间核
\[
 K_z(s)=\min\{e^{-s}(1-e^{-s})^{-3/2},z(1-e^{-s})^{-1/2}\}.
\]
令
\[
 \mathcal N(S)=\int_0^S\!\!\int_0^\xi
           g(\sigma)K_{Z(\xi)}(\xi-\sigma)d\sigma d\xi
                 -\int_0^S Z(\xi)d\xi,\qquad V=e^{4\mathcal N}.
\]
这次由增长积分反推 \(V\)。标量费用取 \(e_{\rm sc}=e^{2\sigma/3}+g/(C\sqrt h)\)，\(C\) 为[上次 (13)](../joint-reception-20261226/kernel.md) 的常数。照旧令 \(\mathcal F_T=gY_T/\sqrt h\)，则满足该标量上界，且 \(\int e_{\rm sc}dt<\infty\)。没有假定这样的 \(e_{\rm sc}\) 来自速度场。

对同一脉冲内 \(\sigma<\xi\)，\(s=\xi-\sigma\le\delta_n\)，一致有
\(K_{Z(\xi)}(s)=(1+O(\delta_n))\delta_n^{-1}s^{-1/2}\)。确实第二支具有该展开，第一支不小于其主项乘 \(1-O(\delta_n)\)。每个完整脉冲内的贡献为
\[
 \frac78\delta_n^{-3/2}
       \int_0^{\delta_n}(\delta_n-s)s^{-1/2}ds\,(1+O(\delta_n))
          =7/6+O(\delta_n).
\]
从该脉冲发出、在其外读取的贡献为 \(O(\sqrt{\delta_n})\)。在 \(s<1/2\) 的外部只能读背景，时间核至多为 \(C' s^{-1/2}\)。更远处用第一支的可积尾。两者乘 \(\int_{J_n}g=O(\sqrt{\delta_n})\) 即得。未完成的最后一段有界。因此
\[
 \mathcal N(S)=S/6+O(1),\qquad V\asymp e^{2\sigma/3}.              \tag{22}
\]
现在 \(\mathcal D^{3/2}\ge e^{3\sigma/4}\)，故可用统一常数通过 (21)，\(\int V^{2/3}dt\) 也有限。脉冲宽度仍可和。更具体地，若只取 \((t-u)\mathcal D(t)\le1\)，同脉冲的主项仍在短段。因为临界间隔为 \(\log(1+1/Z(\xi))=\delta_n+O(\delta_n^2)\)，切去的尾部只影响 \(O(\delta_n)\) 的积分量。故短段标量收入约为 \(7/6\) 每脉冲，远高于所用的 \(1/4\) 梯度份额。

## 3. 真实解若要实现这些尺度，哪一项必须供给

下面是对光滑历史的条件结论，不要求真实场实现上面的间断函数。写 \(w_n=e^{-n}\delta_n\)。在第 \(n\) 次接收时刻 \(t\)，假设
\[
 \begin{gathered}
 h(t)\asymp e^{-n},\qquad \mathcal D(t)\asymp w_n^{-1},\qquad
 L=1/\mathcal D(t)\asymp w_n,\\
 \sup_{[t-L,t]}\mathcal D\le C_1/w_n,\qquad
 \sup_{[t-R_n,t]}V\le C_2 e^{2n/3},\qquad
 \int_{t-R_n}^t\mathcal A\,du\le C_3,\qquad R_n=c e^{-4n/3}.
 \end{gathered}                                                     \tag{23}
\]
常数统一，\(c>0\) 可取充分小。上面的标量尺度满足这些大小关系，因每段至多截到一个脉冲，\(\int\mathcal A\,du=\frac14\int Z\,d\sigma\)。在 (23) 下，[短段式 (11)](defect.md) 给
\[
 B_\theta(t)\le C_4 e^{n/3}w_n^{1/4}
      = C_4 e^{-(\log4/4-1/12)n}\longrightarrow0 .
\]
所以旋流项的**实际短段净功**只有 \(o(\mathcal D(t))\)。若要 \(P_L>\mathcal D/4\)，就必须由子午项提供至少 \((1/4-o(1))\mathcal D\)。这时对充分晚的 \(n\) 可用[式 (16)–(20)](precursor.md) 的 \(\epsilon=1/8\)。由于
\[
 \int_{t-R_n}^t V\mathcal A\le C_2C_3 e^{2n/3},
\]
先取 \(c\) 使 \(C_2C_3\sqrt c\le b_{1/8}/2\)，(19) 即成立。若 (23) 在较大的 \(c\) 已成立，缩短窗口仍保留其上界。于是
\[
 \boxed{\quad
 \frac{R_n}{L}\asymp e^{(\log4-1/3)n},\qquad
 Y(t-\tau)\ge\frac{b_{1/8}}{2\sqrt\tau}\quad (L\le\tau\le R_n).
 \quad}                                                           \tag{24}
\]
取 \(\tau\) 为充分大的固定倍数 \(w_n\)，便落到上面标量脉冲之前，那里指定的 \(e_{\rm sc}=O(e^{2n/3})\) 无法承担 \(Y\gtrsim w_n^{-1/2}\)。因此即便两条切片检验通过，该费用分配也不能支持这样的真实短段正功。这里用到了 \(Y\le e\)。若仅要求累计费用有限而允许改变其时间分布，这个排除不再充分。

在两两不交的前段上，每次 (24) 至少要求
\[
 \int Y\,du\gtrsim e^{-2n/3},\qquad
 \int Y^2du\gtrsim (\log4-1/3)n-O(1).
\]
若每个充分晚的整数 \(n\) 各发生一次且前段不交，后一项到第 \(N\) 次的累计下界为常数乘 \(N^2\)。标量模型每次固定在 \([n,n+\delta_n]\) 时，前段长度比相邻脉冲间距小得多。任意选取的真实历史仍须核对不交性。第一行的能量下界可和，第二行没有已知的同一份有限预算。没有证明 NS 必须出现 (23) 这种序列，也没有据此排除一切集中供给。

## 4. 保留真实入口传递后的加强

再用[入口分解式 (28)](amplification.md)。在 (23) 的同一条件和 \(P_L>\mathcal D/4\) 下，对所有
\[
                        e^{-2n}\le R\le e^{-3n/2}
\]
取充分大的 \(n\)。该范围包含于 \([L,R_n]\)，且
\[
 P=\sqrt R\int_{t-R}^t V\mathcal A\le C e^{-n/12},\qquad
 \sqrt{R/L}\ge c' e^{(\log4-1)n/2}.
\]
两个对数都有正的线性下界。因此统一有
\[
 \boxed{\qquad
 Y(t-R)\gtrsim n^{2/3}R^{-1/2},\qquad
 \int_{t-e^{-3n/2}}^{t-e^{-2n}}\!Y(u)^2du\gtrsim n^{7/3}.
 \qquad}                                                         \tag{29}
\]
第二式由 \(\int_{e^{-2n}}^{e^{-3n/2}}dR/R=n/2\) 得到。若每个充分晚整数 \(n\) 都有一次这样的接收，且这些区间互不重叠，累计到 \(N\) 的平方积分下界相应加强为常数乘 \(N^{10/3}\)。这也排除了试图只在空档内补上固定倍数 \(R^{-1/2}\) 涡量平方的修补办法。

同一区间上 \(Y\) 本身的这个下界积分为 \(O(n^{2/3}e^{-3n/4})\)，仍可和。因而 (29) 将困难具体化为更早出现的、超出固定倍数的涡量增长，未给出与有限动能的矛盾。若某段的旋流力很强，或接收主要来自长滞后，还需回到 (14) 和 (28) 各自的条件。
