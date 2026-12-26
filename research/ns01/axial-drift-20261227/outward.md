# 真实角涡量与向外速度能否在不同位置

2026-12-27 · NS-01 · [原式 (4)–(5)](setup.md) · [符号选择 (9)](receiver.md) · [尺度合计](sum.md)

这条证明与首次命中估计平行，后面不使用 (10)–(20)。在 (2)–(3) 上另设 \(\beta\le B_0\) 固定。允许 \(\lambda d\) 任意大。选用在 (9) 对实际向内读数有正贡献的同一个符号 \(\varepsilon\)，写 \(h=\varepsilon\Omega\)。

## 1. 固定高度处有不可省的径向耗散

定义
\[
 F(x)=\int_0^x \min((u-k)_+,k)\,du,\qquad
 w=\min((h-k)_+,k).
\]
有 \(0\le F(x)\le \min(kx_+,x^2)\)，\(F''={\bf1}_{k<x<2k}\) 几乎处处。于是
\[
                  F''(h)|h_s|^2=|w_s|^2 .
\]
(9) 给 \(\int_{l_0<s<1}\chi w^2d\Lambda\ge c k^2\)，而由 (5) 有
\(\int s^2 w^2d\Lambda\le A\)。可固定常数 \(D>2\) 足够大，使
\[
           \boxed{\quad\int_{l_0<s<2D}\chi |w_s|^2d\Lambda\ge c_0>0.\quad}
                                                                    \tag{21}
\]
确实，对 \(l_0<s<1,\ D<l<2D\)，
\(w(s)^2\le2w(l)^2+2\log(2D/l_0)\int_{l_0}^{2D}|w_s|^2sds\)。
按 \(l\,dl\) 归一平均后，在 \(s,y,\tau\) 上积分并乘 \(\chi\)，远端项至多为 \(C A/D^4\)。取定 \(D\) 后得到 (21)。

## 2. 原方程检验

令 \(0<b<R<l_0\)，\(1\le p<2\)，取连续非负函数
\[
 \phi(s)=
 \begin{cases}
 b^{p-2}s^2,&s<b,\\
 s^p,&b\le s<R,\\
 R^p,&s\ge R .
 \end{cases}
\]
这里 \(b\) 是测试半径，与原轴向速度无关。对 (4) 应用链式法则，乘 \(\chi\phi\)，按 \(d\Lambda\) 积分。径向扩散在测度 \(sds\) 下的伴随为 \(\phi''-\phi'/s\)。在两个接点 \(\phi'\) 都向下跳，故两处的奇异项均非正。输运只给 \(U\phi'\)，轴向无截口。轴向源项移一次导数后，
\[
 \left|\int \chi\phi\,\varepsilon F''(h)h_y\,j^2/s^2\,d\Lambda\right|
 \le \tfrac12\int\chi\phi\,F''(h)\eta^2 |h_y|^2d\Lambda
                + C\eta^{-2}\int\phi j^4/s^4d\Lambda .
\]
用 \(\phi\le b^{p-2}s^2\) 和 (5)，最后一项至多 \(C b^{p-2}\eta^6\)。接入误差
\(\int|\chi'|\phi F(h)d\Lambda\le C b^{p-2}\eta^2 L\)。时间测试在初端为零，末端项非负。故
\[
 \begin{split}
 c_0 R^p\le{}&
 2 b^{p-2}\int_{s<b}\chi W F(h)d\Lambda\\
 &+p\int_{b<s<R}\chi s^{p-2}\big(W-(2-p)\big)F(h)d\Lambda
       +C b^{p-2}(\eta^2 L+\eta^6).
 \end{split}                                                       \tag{22}
\]
左侧用到了 (21) 及 \(\phi=R^p\) 在其上成立。第二行的负项来自径向扩散的伴随。核对常数，
\((s^p)''-(s^p)'/s=p(p-2)s^{p-2}\)，而 \(U(s^p)'=pWs^{p-2}\)。

**端点及逼近。** 在单个闭正则前缀，先把 \(F\) 以非负平滑二阶导数逼近，保留统一斜率和在零附近恒零。极限用截断链式法则，水平集上空间导数几乎处处为零。轴端有 \(\phi(0)=0,\ s\phi'(s)\to0\)，可直接由轴对称光滑性分部积分。也可先截去 \(s<\rho\)，用 \(\phi=O_b(s^2)\) 使接点附近二阶导数误差有界。对单个前缀 \(\Omega\) 局部直到轴线的全轴二范数有限，原 \(\omega/r\) 是角向向量场 \(\omega e_\theta\) 的一阶导数分量。故该误差在 \(\rho\to0\) 时消失。轴向和径向无穷远可先用光滑截断，\(F(h)\le h^2\) 可积，单个前缀速度有界，扩散导数可移到测试上。轴向源的外边项用 \(F'(h)\le |h|\) 和 (5)。所有空间截断先在该前缀内去掉，最终 (22) 的常数不含单个前缀的速度上界。

## 3. 两个不可直接相加的约束

写
\[
 d{\cal A}= (|W|/s^2)\,s|\Omega|\,d\Lambda,\qquad
 {\cal A}(\text{全域})\le\sqrt{\alpha\beta}.
\]
(22) 第一项的绝对值至多
\[
          2k b^{p-2}\int_{s<b}s\,d{\cal A}.                         \tag{23}
\]
只在 (23) 中放宽符号。第二项必须有真实的同点超额 \(W>2-p\) 与 \(h>k\)。当 \(p>1\)，(23) 是 \(O(b^{p-1})\)。当 \(p=1\)，这一简单上界没有小量，下一页将沿半径作一次选择。
