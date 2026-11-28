# 全类伸展上界与 Gaussian 见证的轴端复核

2026-11-29。基准 main f77d7141fe80989ad218d46a2498fce70798a980。对象为[论文 v0.2](manuscript-v0.2-20261129.md) 的原实值轴对称无散度 Schwartz 瞬时场类。本补充展开 P02 的正则性、轴端、Hankel 规范化及 P03 的轴正则构造，不变更三个 minimax 命题、原 η/ε 量词或静态域。此前[显式常数补充](manuscript-v0.2-explicit-constants-20261129.md)保持原样。

结论：在本次手工解析复核范围内，原 P02 系数 1/√8、1/√2 以及 P03 相容见证均得到下列推导支持，未发现改变主定理的错误。本次是同一 AI 会话的内部复核，不是外部同行验收、完整 Lean 证明或原创性认定。

## 1 原对象类已经支付轴正则

先说明为何这里不能只在 r>0 操作。将三维笛卡尔速度限制到 x₂=0，旋转 π 的等变性给 u₁(r,0,z)、u₂(r,0,z) 对有符号 r 均为奇函数，u₃ 为偶函数。若 h 为任一这样的光滑奇函数，
\[
 {h(r,z)\over r}=\int_0^1\partial_rh(tr,z)\,dt
\]
给出轴邻域光滑偶延拓。于是 U=u^r/r、F=u^θ/r 均有光滑偶径向延拓，U_r(0,z)=F_r(0,z)=0。

光滑偶径向函数的各阶 Taylor 多项式只含 r 的偶次幂；对任意给定微分阶取足够高阶的 Taylor 余项，即可将其径向提升为水平笛卡尔光滑函数。在 r≤1，以上积分表示及其导数给 z 的快速衰减；在 r≥1，直接除以 r 及求导保持快速衰减。因此 U、F 的径向提升属于 Schwartz 类，Ω 也可对光滑轴对称 curl 的方位分量使用同一论证。轴向 Fourier 后，v(r,k)=Û(r,k) 对每个 k 仍在轴上正则、径向快速衰减，并有 v_r=O(r)。

由无散度，
\[
 \partial_z u^z=-2U-rU_r.
\]
又 Ω=U_z−r⁻¹∂_ru^z，故
\[
 \Omega_z=U_{zz}+U_{rr}+3U_r/r=L_5U. \tag{1}
\]
这些条件从原对象类导出，不是为证明上界而新增的假设。特别是仅给一个 Hessian 半范数会容许非衰减仿射项；本稿使用实际 Schwartz 速度恢复的 U，不作这种放宽。

## 2 正确保留轴端的平方恒等式

固定 k≠0，记 A_kv=v_{rr}+v_r/r−k²v，所有径向平方范数用 r dr。先在 [a,R] 上展开，再令 a↓0、R↑∞。由于 v_r=O(r)，|v_r|²/r 可积，各边界极限存在。交叉项为
\[
\begin{aligned}
4\operatorname{Re}\int_0^\infty A_kv\,\overline{v_r}\,dr
 &=2[|v_r|^2]_0^\infty
   +4\int_0^\infty {|v_r|^2\over r}\,dr
   -2k^2[|v|^2]_0^\infty\\
 &=4\int_0^\infty {|v_r|^2\over r}\,dr
   +2k^2|v(0)|^2.
\end{aligned}
\]
加上独立的 ‖2v_r/r‖² 项，
\[
 \|A_kv+2v_r/r\|^2
 =\|A_kv\|^2+8\int_0^\infty {|v_r|^2\over r}\,dr
      +2k^2|v(0)|^2. \tag{2}
\]
不能把 v_r(0)=0 误当作 v(0)=0，删除最后一项。

结合(1)的 Fourier 形式，(2)给
\[
 \|A_kv\|^2\le k^2\|\widehat\Omega\|^2,\qquad
 \|v_r/r\|^2\le {k^2\over8}\|\widehat\Omega\|^2.
\]
沿 z 使用单位化 Plancherel，得到
\[
 \|U_r/r\|_{L^2(rdrdz)}\le {1\over\sqrt8}\|\Omega_z\|. \tag{3}
\]

诊断复算：v=e^{-r²}、k=1 时，A_kv=(4r²−5)e^{-r²}，L₅,k v=(4r²−9)e^{-r²}。用 t=r² 的 Gamma 积分，两个平方范数分别为13/4、53/4，∫|v_r|²dr/r=1、轴端项=2，满足53/4=13/4+8+2。本轮实际以 Fraction 运算复算；这个单例仅帮助发现系数或边界遗漏，不证明全称式(2)。

## 3 Hankel 与轴向 Fourier 的常数

沿 z 固定
\[
 \widehat f(k)=(2\pi)^{-1/2}\int e^{-ikz}f(z)\,dz.
\]
水平二维 Fourier 同样取酉规范 (2π)⁻¹。对径向函数做角积分后，其径向部分恰为
\[
 \mathcal H_0v(s)=\int_0^\infty v(r)J_0(rs)r\,dr,
 \quad v(r)=\int_0^\infty\mathcal H_0v(s)J_0(rs)s\,ds.
\]
二维 Plancherel 两侧共同的角因子2π消去，故 H₀ 在 L²(rdr) 与 L²(sds) 间等距，没有额外2π。分部积分或二维 Laplace 的径向表达给
H₀(A_kv)=−(s²+k²)H₀v。

由逆变换、Cauchy–Schwarz 及 |J₀|≤1，
\[
\begin{aligned}
 |kv(r)|^2
 &\le k^2\|A_kv\|^2
       \int_0^\infty {J_0(rs)^2s\over(s^2+k^2)^2}\,ds\\
 &\le \tfrac12\|A_kv\|^2
 \le \tfrac12 k^2\|\widehat\Omega\|^2. \tag{4}
\end{aligned}
\]
其中 ∫₀∞s/(s²+k²)²ds=1/(2k²)，所以外部 k² 已被核积分消去；Ω_z 的频率权来自最后一个不等式。固定每个 r 积分 k，再取 r 的上确界，得到
\[
 \sup_{r\ge0}\|V(r,\cdot)\|_{L^2_z}
       \le {1\over\sqrt2}\|\Omega_z\|. \tag{5}
\]
k=0 不影响 Plancherel 积分，而且 V 的 Fourier 变换有显式因子 ik。这里没有将 sup 与积分交换为等号，也不要求额外的零频消失假设。

## 4 对原 X 全类成立的上界

W(r)=r²sup_z|F(r,z)| 是可测函数，因为对连续 F 的上确界可取有理 z。逐 r 的一维微积分基本定理及衰减给
\[
 \sup_z|F(r,z)|^2\le2\int_{\mathbb R}|F F_z|(r,z)\,dz.
\]
因此由 Tonelli 和 Cauchy–Schwarz，
\[
 \int_0^\infty {W^2\over r^3}dr
       \le2\|F\|\|J\|=2\lambda^2.
\]
对于 K>1，在 1/K 分割并用 M≤ε、λ≤εK，
\[
 \int_0^1 {W^2\over r}dr
 \le K^{-2}\int_0^{1/K}{W^2\over r^3}dr
       +\varepsilon^2\log K
 \le\varepsilon^2(2+\log K). \tag{6}
\]
旋流在 r>1/2 消失。用(3)支付第一方向项，用(5)(6)支付第二方向项，得到
\[
 |T|\le\varepsilon
 \left[\tfrac1{\sqrt8}\|J_z\|
       +\sqrt{(2+\log K)/2}\,\|J_r\|\right]\|\Omega_z\|. \tag{7}
\]
这是对原 X 的任意场证明，未使用见证的 Gaussian、σ、δ 或 Ω 的环带支撑；后者仍保留为原 X 定义。由于 D_ε>0，除法合法，G=0 给三个原 minimax 上界。

## 5 P03 的显式轴正则展开

令 A(z)=e^{-z²}，q(s,z)=e^{s²-z²}cos(2sz)。其在实变量上的表达等于
\[
 \tfrac12\{e^{(s+iz)^2}+e^{(s-iz)^2}\},
\]
右侧是复化 s,z 的整函数，关于 s、z 分别偶，且 q_ss+q_zz=0、q(0,z)=A(z)。由偶 Taylor 展开和调和递推，
\[
 q(s,z)=\sum_{n=0}^{\infty}
 {(-1)^n s^{2n}\over(2n)!}A^{(2n)}(z).
\]
在任意复紧集绝对一致收敛，可逐项角积分与有限阶求导。角矩由 Beta 积分给
\[
 {2\over\pi}\int_0^\pi\sin^2\theta\cos^{2n}\theta\,d\theta
 ={(2n)!\over4^n n!(n+1)!}.
\]
故原构造的 Y 正是
\[
 Y(r,z)=\sum_{n=0}^{\infty}
 {(-1)^n r^{2n}\over4^n n!(n+1)!}\,A^{(2n)}(z). \tag{8}
\]
把 r² 换为 x₁²+…+x₄²，仍在每个复紧集一致收敛，给五维径向提升的实际解析延拓。并非只由 r>0 的光滑性猜测轴上光滑。

若 Y=∑a_n(z)r^{2n}，则
\[
 4(n+1)(n+2)a_{n+1}+a_n''=0.
\]
因而 L₅Y=0 包括轴上的平滑延拓。前两项为
Y=A−r²A″/8+⋯，所以 Y(0,z)=A(z)、Y_r(0,z)=0。该递推也给独立于原角分部积分的检查。本轮实际以有理数核对前12项的系数消去与角矩关系；有限检查不替代上述整函数收敛论证。

## 6 截断后的真实场及非零分母

令 y=ρ(r)Y，其中固定偶光滑 ρ 在 |r|≤1 为1，在 |r|≥2 为0。其径向提升在轴邻域是常数截断乘(8)，离轴处是普通光滑乘积。对 |r|≤2，q 的任意有限阶导数均被固定多项式乘 e^{4−z²} 控制。径向截断后 y 及其笛卡尔导数均快速衰减，故五维提升及三维限制是 Schwartz 函数；未要求 y 紧轴向支撑。

直接代入
\[
 b=(-x_1y_z,-x_2y_z,2y+x_1y_{x_1}+x_2y_{x_2})
\]
给 div b=0、U=−y_z、Ω=−L₅y。b 是实际三维轴正则 Schwartz 速度；旋流的偶径向 f,g 使附加项(−x₂F,x₁F,0)也光滑无散度。由于 L₅Y=0、ρ 内区为1外区为0，Ω 仅支撑在1≤r≤2，轴端不产生分布源。

如果 Ω 恒零，在自然五维径向测度 r³drdz 上分部积分得到
\[
 0=\int y(-L_5y)r^3drdz
   =\int(|y_r|^2+|y_z|^2)r^3drdz.
\]
r=0 边界为 r³yy_r=O(r⁴)，无穷远由衰减消失。所以 y 为常数，衰减使其为0，矛盾于 y(0,0)=1。因此 Ω 不恒零。若 Ω_z 恒零，z 衰减又迫使 Ω 恒零；故实际 ‖Ω_z‖_{L²(rdrdz)}>0。使用五维测度证明非零与最后物理 L² 范数属于两个明确步骤，并未偷换两个范数。

## 7 完成范围与停止点

本补充把 P02 对全原对象类的正则性和规范化，以及 P03 的全空间轴正则构造与非零性写明，没有发现改变 v0.2 主定理的数学错误。各证明仍属手工解析，未申请或获得新的 Lean 验收。NS-127 的五径向局部证书与 NS-128/129 Gaussian 预编译依赖阻塞的边界均保留。

本轮实际刷新 NS_INTERACTION_DEV_V01 的 state/contract/frontier，head 均为945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；五项根义务未单独认证，consumers、payments、verified_results 为空。生产周期瞬时场域未改，整空间论文不自动绑定生产契约。

三类 minimax、固定 ε 下能量不统一、非同父真实时间历史、未证明 abs+Pi_Q 的范围保持。并发主轨已更新为 Ξ v0.15，其 initial-empty incidence 与 leakage 子目标保持，不增加动态156步骤。下一项应为专业外部审阅或在实际依赖修复后对冻结目标进行形式验收；本轮内部复核不把这两项标为完成，也不应继续以重复自审充当外部证据。

整合说明：提交期间 main 更新至75a95467ccae9d3b8a11617e81b2f569b7e0b13e；已读取其并发变更并保留 Ξ v0.15 与全部新工件，数学审查基准仍为开篇所列f77d714。
