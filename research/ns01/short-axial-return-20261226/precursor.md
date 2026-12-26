# 短段子午正功要求多久以前就有大角涡量

2026-12-26 · NS-01 · [判断](README.md) · [短段分辨](defect.md) · [脉冲应用](pulses.md)

## 1. 从同一接收上的正功回推

沿用[式 (1)](pairing.md) 及[式 (11)](defect.md)，取 \(0<L\le\min(t-a,1/\mathcal D(t))\)。令
\[
 Y(u)=\int\omega(u)^2d\mu=\|\nabla B(u)\|_{2,\mu}^2 ,
\]
这里对三维子午向量场取全梯度，包含 \(v/r\) 项。由[上次热核 (10)–(13)](../joint-reception-20261226/kernel.md) 对固定 \(t,u\) 的子午项，
\[
 |P_{m,L}(t)|\le C_m\mathcal D(t)
      \int_{t-L}^t\frac{Y(u)}{\sqrt{t-u}}du
     \le 2C_m\mathcal D(t)\sqrt L\max_{[t-L,t]}Y .
\]
确实用 (12) 证明中的卷积核 \(R^{-4}\) 的一范数、\(\|\Pi(t)\|_3\le C_S^2\mathcal D(t)\) 及 \(\|B\|_6\|\omega\|_2\le C_S Y\)。这里 \(C_m\) 与 \(t,L\) 无关。

若 \(P_{m,L}(t)\ge\epsilon\mathcal D(t)\)，\(\epsilon>0\)，则某个 \(u\in[t-L,t]\) 满足
\[
 Y(u)\ge c_\epsilon L^{-1/2},\qquad c_\epsilon=\epsilon/(2C_m).    \tag{16}
\]
一个充分的触发条件是 \(P_L>\mathcal D/4\) 且 \(C_*\eta^{3/4}x B_\theta\le1/8\)，这时可取 \(\epsilon=1/8\)。大涡量本身不保证有正确的速度方向。

## 2. 实际方程限制这种涡量的建立速度

三维子午方程为
\[
 \partial_u B-\Delta B+\mathbb P((B\cdot\nabla)B)
                    =\mathbb P((f^2/r)e_r).
\]
这是将原 NS 方程取径向和轴向分量后消去压力。对 \(-\Delta B\) 测试，记 \(H=\|\Delta B\|_{2,\mu}\)。由无散性、Sobolev、插值与 \(\|\nabla^2B\|_2=H\)，
\[
 \tfrac12Y'+H^2
 \le \|B\|_6\|\nabla B\|_3 H+\sqrt{V\mathcal A}\,H
 \le C Y^{3/4}H^{3/2}+\sqrt{V\mathcal A}\,H .
\]
两项各吸收 \(H^2/2\) 后得到
\[
                        Y'\le C_b Y^3+V\mathcal A.                \tag{17}
\]
旋流的平方力恰为 \(\int f^4/r^2d\mu=V\mathcal A\)，没有使用未加权的 \(V\) 代替它。

对 (16) 的时刻 \(u\)，设 \(Z(s)=Y(s)+\int_s^u V\mathcal A\)。则 \(Z'\le C_b Z^3\)。从 \(u\) 向前推得到 \(Z(s)\ge(Y(u)^{-2}+2 C_b(u-s))^{-1/2}\)，可先对 \(Z+\varepsilon\) 计算再取极限。因此对**所有** \(a\le s\le t-L\)，
\[
 \boxed{\quad
 Y(s)+\int_s^t V\mathcal A\,d\xi
     \ge \frac1{\sqrt{c_\epsilon^{-2}L+2C_b(t-s)}} .
 \quad}                                                          \tag{18}
\]
这给出一条二选一的限制。早些时刻的真实角涡量若很低，随后到接收时刻之间必须有足够强的旋流力。单个时刻的涡量很高不会自动满足 (18)。

## 3. 何时能把代价累加

写 \(b_\epsilon=(c_\epsilon^{-2}+2C_b)^{-1/2}\)。若某个 \(L<R\le t-a\) 满足
\[
             \int_{t-R}^t V\mathcal A\le b_\epsilon/(2\sqrt R),    \tag{19}
\]
则在 \(L\le\tau\le R\)，(18) 给 \(Y(t-\tau)\ge b_\epsilon/(2\sqrt\tau)\)。于是
\[
 \begin{split}
 \int_{t-R}^{t-L}Y\,ds&\ge b_\epsilon(\sqrt R-\sqrt L),\\
 \int_{t-R}^{t-L}Y^2ds&\ge \tfrac14 b_\epsilon^2\log(R/L).          \tag{20}
 \end{split}
\]
若若干这样的前段两两不交，可以分别对两行求和。若发生重叠，应在每个真实时间点只用所有有效下界的最大值，不能将重复使用的同一份 \(Y\) 多次加入耗散。

**区别。** 动能控制第一行的总量。第二行是空间角涡量平方积分再对时间取平方，不受同一能量不等式的有限上界保证。即使它增长很快，也不能据此直接排除奇异。下面的[尺度对照](pulses.md) 给出两种费用差别很大的例子。
