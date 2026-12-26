# 全轴漂移下首次命中的接收权重

2026-12-27 · NS-01 · [接收权重 (7)](receiver.md) · [回看 (10)](exterior.md) · [小柱面读数](boundary.md)

**候选估计。** 在 (1)–(2) 的有界费用和时间长度下，对 \(\eta\le\delta<1\)，
\[
               \boxed{\ {\cal R}(P_\delta)\le C\delta^2(1+\beta L^3).\ }    \tag{15}
\]
这里 \(P_\delta\) 是经过全段真实速度场的回看命中概率，\({\cal R}\) 在反演核的绝对值上加权。没有把 \({\cal R}(1)\) 归一成一。估计容许某些起点的命中概率接近一。

## 1. 处理很强的向外漂移

设 \(L\ge2,\ p=2-1/L,\ B=1/\eta\)。对 \(s\ge\delta\)，用正比较函数
\[
       Q_\delta(s,\tau)=\delta^p(s^{-p}+\tau B^{-p-2}).
\]
它在内壁至少为一，在入口非负。由 (4)，
\[
 {\cal L}Q_\delta=\delta^p\left[B^{-p-2}
                  +p(2-p-W)s^{-p-2}\right].
\]
令 \(D_\delta=(-{\cal L}Q_\delta)_+\)。对 \(\delta<s\le B\)，使用
\((W-1/L)_+\le L W^2/4\)，得到
\(D_\delta\le C L\delta^p B^{2-p}W^2/s^4\)。
对 \(s>B\)，用 \((x-c)_+\le x^2/(4c)\) 对 \(c=B^{-p-2}\)，得到
\[
  D_\delta\le C\delta^p B^{p+2}s^{-2p-4}W^2
              \le C\delta^p B^{2-p}W^2/s^4 .
\]
因此
\[
 \int_{s>\delta}D_\delta d\Lambda\le C L\delta^2\beta,\qquad
 {\cal R}({\bf1}_{s>\delta}Q_\delta)\le C\delta^2.                  \tag{16}
\]
第一式用 \(\delta^p B^{2-p}\le e^2\delta^2\) 及 (5)。第二式由 (7)、\(\delta^p\le e\delta^2,\ H\le C B^2\)。时间项只为控制很远的径向区域，未截断真实漂移。

## 2. 只对超过比较值的部分做估计

在[外域构造](exterior.md)的矩形逼近上，令 \(z\) 为取值在 \([0,1]\) 的齐次命中解，\(h=(z-Q_\delta)_+\)。则 \(h\le1\)，所有初边数据为零。对 \(b=\delta^2,\ x\ge0\)，置
\[
   F(x)=(b+x)\log(1+x/b)-x,\qquad
   \Psi(x)=2(\sqrt{b+x}-\sqrt b).
\]
在 \(x\le0\) 延拓为零。则 \(F'\) 连续，\(F'(0)=0,\ F''=(\Psi')^2=1/(b+x)\) 于 \(x>0\)。在正超额区有 \(F'(h)\le C L\)。

用 \(F'((z-Q_\delta)_+)\) 测试差方程。如有需要可平滑正部或用从正侧逼近的二阶导数。因无散且各壁上的超额为零，输运项积分为零。径向多出的 \(2s^{-1}\partial_s\) 项正好给两壁 \(F\) 的差，均为零。丢弃非负终值后，
\[
 \int \big(|\partial_s\Psi(h)|^2+\eta^2|\partial_y\Psi(h)|^2\big)d\Lambda
       \le C L\int D_\delta d\Lambda
       \le C L^2\delta^2\beta .
\]
\(\Psi(h)\) 在 \(s=\delta\) 为零，由 (14) 之前的径向基本定理，
\[
      \int_{\delta<s<1}\Psi(h)^2d\Lambda\le C L^3\delta^2\beta .      \tag{17}
\]
这些计算在每个光滑有限前缀上完成。外边趋远、内壁数据趋一时由 (10) 和 Fatou 引理保留 (17) 的左侧界。

最后 \(h=\Psi(h)^2/4+\delta\Psi(h)\le C(\Psi(h)^2+\delta^2)\)。由 \(M\le C\) 和 \({\cal R}(1)\le C\) 可得 \({\cal R}(h)\le C\delta^2(1+L^3\beta)\)。与 (16) 合用得到 (15)。对常数 \(\delta^2\) 只在原接收测度下积分，未用全轴长度有限。三个对数因子分别出自漂移、截断导数、从内壁恢复数值的径向积分。
