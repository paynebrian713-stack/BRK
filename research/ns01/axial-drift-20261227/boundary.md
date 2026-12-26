# 能保留原功的柱面读数

2026-12-27 · NS-01 · [原接收](receiver.md) · [漂移估计](hitting.md) · [另一个必要条件](outward.md)

## 1. 同一接收下的替换误差

取 \(\eta\le\delta<1\)。在[式 (11)](exterior.md) 的内壁读数中，令 \(K>0\)，只保留
\[
    B_{\delta,K}(y,\tau)=\chi(\tau)\Omega(\delta,y,\tau)
                           {\bf1}_{|\Omega(\delta,y,\tau)|>K}.
\]
这是首次命中时的真实边界值乘时间截断。根据 (3)、(8)、(14) 和 (15)，
\[
 \boxed{\ \left|\frac{C_0}{\lambda}-{\cal C}(T_\delta B_{\delta,K})\right|
   \le C\left[\sqrt{e_J}+\delta^2+
        \frac{\sqrt{\log(1/\delta)}\,(\eta L+\eta^3)}{\delta}
              +K\delta^2(1+\beta L^3)\right].\ }                    \tag{18}
\]
逐项说明如下。

* \((1-\chi)\Omega\) 按入口段的原权重扣除。直接在 \(s<\delta\) 反演的 \(\chi\Omega\) 至多贡献 \(C\delta^2\)。
* 在 \(\delta<s<1\) 按 (11) 减去接入项和直接旋流源项。两项沿完整真实漂移演化。
* 在余下的 \(T_\delta\) 中去掉幅度至多 \(K\) 的边界数据。逐点改变量至多 \(K P_\delta\)，由 (15) 即得最后一项。

各误差甚至可用 \({\cal R}\) 估计绝对值。保留部分仍由有符号的 \({\cal C}\) 读取。式 (18) 在各半径独立使用，**没有**把先后命中的嵌套边界值相加。

## 2. 同一段上整段半径都要通过

在 (2)–(3) 下，对任意
\[
   \eta L^3\le\delta\le L^{-3},\qquad
   K_\delta=\frac{1}{\delta^2 L^4(1+\beta)}
\]
有一致估计
\[
      \boxed{\quad {\cal C}(T_\delta B_{\delta,K_\delta})
       = C_0/\lambda+O(\sqrt{e_J}+L^{-1})\ge\gamma-o(1) .\quad}       \tag{19}
\]
即使取 \(K=c_\gamma/(\delta^2(1+\beta L^3))\)，只要常数 \(c_\gamma>0\) 足够小，所留的向内功仍至少为 \(\gamma/2\)。这后一种选择只保证固定份额，不声称误差趋零。

若 \(\beta\) 有界，则 (19) 在整个半径区间内 \(K_\delta\to\infty\)，而 \({\cal R}(P_\delta)\to0\)。例如 \(\delta=\sqrt\eta\) 时，半径从原接收内半径 \(d\) 缩到 \(\eta^{3/2}d\)，\(|\Omega|\) 的门槛为 \(1/(\eta L^4(1+\beta))\)。一个不依赖 \(\beta\) 上界的版本是取任意固定 \(0<\epsilon<2\)，允许 \(\beta\le C\eta^{-2+\epsilon}\)，选 \(\delta=\eta^{1-\epsilon/4}\)。此时门槛至少为 \(c\eta^{-\epsilon/2}L^{-4}\)，命中权重至多 \(C\eta^{\epsilon/2}L^3\)。

从保留的功和 (15) 还可直接读到
\[
       \sup_{y\in\mathbb R,\ 0\le\tau\le H} \delta^2|\Omega(\delta,y,\tau)|
                \ge \frac{c}{1+\beta L^3},                          \tag{20}
\]
其中 \(y\) 遍历全轴，时间限定在原段内。左侧等于
\((\sigma^2/d)\sup_{t\in I,\zeta}(\delta\sigma)|\omega(t,\delta\sigma,\zeta)|\)。
按缩放，\(\Omega\) 的门槛发散不等于 \(\delta^2|\Omega|\) 发散。下一项[全段径向估计](sum.md)会在更受限的区域得到另一种放大。

## 3. 量词不能互换

(19) 对每个 \(\delta\) 以同一真实解、相同的接收和时间段成立。可以在 (10) 上按半径逐次停止，实际用于不同边界的输入值会改变。某个边界很晚才越过门槛，或不同边界使用完全不同的有效路径，均与 (19) 相容。不能由此断言有固定正概率的一批路径依次通过全部门槛。

这个替换检验的含义是，已经计入的小量之外，原有正功可以从更小柱面上的极高值沿真实方程传回。它不能识别最初生成这些值的物质团，也不把命中次数记作耗散。
