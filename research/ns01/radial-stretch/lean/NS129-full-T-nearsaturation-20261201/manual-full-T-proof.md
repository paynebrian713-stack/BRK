# 原完整 T、另一方向项及近饱和阈值的有限解析证明

2026-12-01。整合基准 main `492609cd1979a2c05f9e083ee347a9ee235583e2`。本文承接原 v0.2、显式常数补充、PR #134 的五项残差拼接和 PR #135 的独立双范数证明。全部原对象、参数先后、三类 minimax 消费者、静态及能量边界保留。

证据分层：G、R 是本轮实际函数积分／导数分件；H 是带明确范数及误差前件的通用实 Hilbert 空间命题。本文把这些结果与原实际场联系起来的奇偶积分、椭圆分部积分、原参数代入和最终消费者拼接是解析证明，并非完整 T 或整篇论文的单一 Lean 接受。

## 1 原对象与要支付的精确消费者

取原实偶 C∞ 截断 ρ、χ，ρ=1 于 |r|≤1，ρ=0 于 |r|≥2，χ=1 于 |r|≤a=1/4，χ=0 于 |r|≥b=1/2。原选择 0≤χ≤1 可保留；下列径向预算实际上只用 |χ|≤C₀、|χ′|≤C₁、C₀,C₁≥0 与 C¹，不增加单调性。先固定这些剖面及界，再取 0<δ≤a、γ>0、σ∈{−1,1}。

测度始终为 dμ=r dr dz，径向 dν=r dr，轴向 dz。定义
\[
 S=-\log\delta,\quad\ell=\delta^{-4},\quad
 A=e^{-z^2},\ B=A'=-2ze^{-z^2},\ H=-A''=(2-4z^2)e^{-z^2},
\]
\[
 f=\chi/(r^2+\delta^2),\quad
 g=-\chi\log(r^2+\delta^2)/2,\quad A_\ell(z)=A(z/\ell),
\]
\[
 q(s,z)=\operatorname{Re}e^{(s+iz)^2},\quad
 Y=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)d\theta,
 \quad y=\rho Y,
\]
\[
 U=-y_z,\quad V=U_z,\quad
 L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\quad
 \Omega=-L_5y,
\]
\[
 F=\gamma(fA_\ell+\sigma gB),\quad
 \Gamma=r^2F,\quad u^\theta=rF,\quad
 J=-F_z,\quad j=J_r,\quad h=u^\theta V.
\]
完整消费者是
\[
 T=\int u^\theta(J_zU_r-J_rV)d\mu
   =E-\langle j,h\rangle,\qquad
 E:=\int u^\theta J_zU_r\,d\mu.\tag{T0}
\]
E 一般不为零，不能删除，也不能把 −〈j,h〉另命名为完整 T。

沿用原 Cj、Ch、C_R，以及上一轮对实际函数已给出的解析结论
\[
 |\gamma^{-2}\|j\|^2-mS|\le C_j,\quad
 |\gamma^{-2}\|h\|^2-mS|\le C_h,\quad
 \gamma^{-2}\|j+\sigma h\|^2\le C_R,\qquad
 m=3I,\ I=\sqrt{\pi/2}>0.\tag{N}
\]
这些不是原目标中新加的假设：来源分别是 PR #135、#134 的完整有限解析证明，其形式覆盖仍按各分件限定。当前文章在第7节逐项支付 H 的这些前件，不把通用条件命题直接升级为原实际场证书。

## 2 原 L_g 和 f 的统一预算

定义原
\[
 L_g=\frac{C_0^2b^2}{2}
      [(\log b)^2-\log b+\tfrac12].
\]
本轮 R 分件直接证明实际 f、g∈L²(ν)，以及
\[
 \|f\|^2\le\frac{C_0^2}{2\delta^2},\quad
 \|g\|^2\le L_g,\quad
 r^2|f(r)|\le C_0,\quad r^2|g(r)|\le C_0\quad(r\ge0).
 \tag{R}
\]
f 的积分比较使用 χ²≤C₀² 及原函数 −1/[2(r²+δ²)]。为避免以未处理的轴端对数奇性作形式前件，g 的预算还有一个只用正参数的直接证明。令
\[
 P(t)=t[(\log t)^2-2\log t+2],\qquad Q=r^2+\delta^2.
\]
则
\[
 \frac{d}{dr}\frac{P(Q)}8=\frac r4(\log Q)^2,
\quad
 \|g\|^2\le\frac{C_0^2}{8}[P(b^2+\delta^2)-P(\delta^2)].
\]
若 0<x,y、x+y≤1，log x、log y≤log(x+y)≤0。函数 t↦t²−2t+2 在 t≤0 递减，所以
\[
 P(x+y)\le P(x)+P(y).
\]
取 x=b²,y=δ²，便有右端≤C₀²P(b²)/8=L_g。这里没有增加 χ 非负或单调性。

点态 g 界也可从 0<r≤b、r²≤Q≤5/16<1 得
|g|≤C₀(−log r)，进而 r²|g|≤C₀；r=0 用因子 r²，r≥b 用支撑。所有归属先由连续紧径向支撑支付，而后才对积分作比较。

## 3 实际 Gaussian 高阶导数和三个范数

令 D₃=B″=(12z−8z³)e^{−z²}。本轮 G 的冻结目标直接输出实际导数、L² 归属及
\[
 \|A\|^2=\|B\|^2=I,\quad\|H\|^2=3I=m,
 \quad\|B''\|^2=15I,\quad |B(z)|\le1,
\]
\[
 \|A_\ell\|^2=\ell I,\quad
 \|A_\ell'\|^2=\ell^{-1}I,\quad
 \|A_\ell''\|^2=\ell^{-3}m.\tag{G}
\]
平方矩不是输入前件。15I 来自 (12z−8z³)²e^{−2z²} 的实际矩；上界 |B|≤1 由 2|z|≤1+z²≤e^{z²} 得到。原第一、第二导数及变量代换分别支付，没有把 B″ 替换成 H。

三个实际表达式为
\[
 F/\gamma=fA_\ell+\sigma gB,\quad
 J/\gamma=-fA_\ell'+\sigma gH,\quad
 J_z/\gamma=-fA_\ell''-\sigma gB''.
\]
每对分量的 z 奇偶性相反，且各自属于 L²(μ)，故交叉项属于 L¹ 并积分为零。于是各自独立得到
\[
 \gamma^{-2}\|J_z\|^2
 =\delta^{12}m\|f\|^2+15I\|g\|^2
 \le C_0^2m\delta^{10}/2+15IL_g
 \le C_{Jz}^2,
\]
\[
 \gamma^{-2}\|J\|^2
 =\delta^4I\|f\|^2+m\|g\|^2
 \le C_0^2I\delta^2/2+mL_g\le C_J^2,
\]
\[
 \gamma^{-2}\|F\|^2
 =\delta^{-4}I\|f\|^2+I\|g\|^2
 \le\delta^{-6}(C_0^2I/2+IL_g)=\delta^{-6}C_F^2,
\]
其中所有常数均保留原式
\[
 C_{Jz}=\sqrt{C_0^2m/2+15IL_g},\quad
 C_J=\sqrt{C_0^2I/2+mL_g},\quad
 C_F=\sqrt{C_0^2I/2+IL_g},\quad
 C_\lambda=\sqrt{C_FC_J}.
\]
使用的只是 δ≤1；J_z 背景项的 δ¹⁰ 并未被漏掉。故
\[
 \|J_z\|\le\gamma C_{Jz},\quad
 \|J\|\le\gamma C_J,\quad
 \|F\|\le\gamma C_F\delta^{-3},\quad
 \lambda\le\gamma C_\lambda\delta^{-3/2}.\tag{B}
\]
又由 (R)、|Al|≤1、|B|≤1，
\[
 M=\|\Gamma\|_\infty\le2C_0\gamma.\tag{M}
\]
因 χ(0)=1，C₀≥1，所以 c₀=(2C₀)⁻¹>0、γ=c₀ε 时 M≤ε。以上常数都在 ε、δ、σ 之前固定。

## 4 保留轴端的椭圆预算

原对象的径向提升是 Schwartz 且为偶函数，Ur(0,z)=0，Ur=O(r)，Uz(0,z) 不必为零。令
\[
 A_3U=U_{rr}+r^{-1}U_r+U_{zz},\qquad
 W=U_r/r.
\]
直接展开给出逐点散度恒等式
\[
 r[(L_5U)^2-(A_3U)^2]-8\frac{U_r^2}{r}
 =\partial_r(2U_r^2-2U_z^2)
   +\partial_z(4U_zU_r).\tag{D}
\]
先在 r∈[α,R]、z∈[−Z,Z] 积分，再令 R,Z→∞、α↓0。原实际 U 的轴展开及 Schwartz 衰减保证各极限、边界和绝对积分合法。轴端通量为 −2Uz(0,z)²，减去下端后成为正项。因此
\[
 \|L_5U\|^2=\|A_3U\|^2+8\|U_r/r\|^2
                   +2\int_{\mathbb R}U_z(0,z)^2dz.\tag{E}
\]
不是把 U_r(0)=0 误读为 U_z(0)=0。由 U=−yz、Ω=−L₅y 及混合导数交换，L₅U=Ωz。记原 O=∥Ωz∥，于是
\[
 \|U_r/r\|\le O/\sqrt8.\tag{El}
\]
此外本实际构造在轴上 Y(0,z)=A(z)，所以 Uz(0,z)=H(z)；(E) 还给 O²≥2m>0。这是本轮对实际非零分母的一种直接复核，与原五维能量论证相容，不更改物理范数。

(D)—(El) 是本轮解析分部积分，不在 G/R/H 的冻结命题内。G/R/H 验收不自动认证全空间椭圆恒等式。这里也未重做 Hankel 全类迹上界或证明新的 NS 时间命题。

## 5 另一方向项 E 的独立预算

在 r>0 有精确恒等式
\[
 u^\theta J_zU_r=\Gamma J_z(U_r/r).
\]
由 Γ 有界、J_z,W∈L²，乘积属于 L¹，Cauchy–Schwarz 给
\[
 |E|\le M\|J_z\|\|U_r/r\|
 \le\gamma^2\frac{2C_0C_{Jz}O}{\sqrt8}
 =\gamma^2 C_T.\tag{E1}
\]
这里 C_T 与原显式补充完全同式，先由 (B)(M)(El) 独立支付，再进入极化。没有假定 T 的符号、残差饱和或主项结论来估计 E。

## 6 完整 T 的双侧加性误差和符号

设
\[
 a_j=\|j\|/\gamma,\quad a_h=\|h\|/\gamma,\quad
 R=\gamma^{-2}\|j+\sigma h\|^2\in[0,C_R],\quad
 P=-\sigma\langle j,h\rangle/\gamma^2.
\]
真实 Hilbert 空间极化给
\[
 P=(a_j^2+a_h^2-R)/2,
\quad
 mS-\tfrac12(C_j+C_h+C_R)\le P
 \le mS+\tfrac12(C_j+C_h).
\]
结合 (T0)(E1)，得到完整消费者的
\[
 \boxed{\left|\frac{\sigma T}{\gamma^2}-mS\right|
 \le C_{\rm full}:=\tfrac12(C_j+C_h+C_R)+C_T.}\tag{T}
\]
特别地，保留原
\[
 S_0=\max\{1,\log4,2\max(C_j,C_h)/m,
                    (C_j+C_h+C_R+2C_T)/m\}.
\]
S≥S₀ 时，a_j²,a_h²≥mS/2>0，且
\[
 \sigma T/\gamma^2\ge mS-C_{\rm full}\ge mS/2>0.\tag{T1}
\]
因而 T 的符号恰为 σ。近饱和分母 ∥j∥∥h∥ 及原
\[
 D_\varepsilon=\varepsilon(\|j\|+\|J_z\|)O
\]
在 ε>0、γ=c₀ε 时都严格为正。这个正性不能只由 J_z 的上界或残差界推出。

## 7 近饱和、原 η 量词和 H 的前件支付

由 (a_j−a_h)²≥0，P≥a_ja_h−C_R/2。又 a_j,a_h≥√(mS/2)，所以 a_ja_h≥mS/2。再用绝对值和 Cauchy–Schwarz，
\[
 1-\frac{C_R}{mS}
 \le \frac{|\langle j,h\rangle|}{\|j\|\|h\|}\le1.\tag{CS}
\]
对任意 η>0，S≥max(S₀,C_R/(mη)) 即使比值≥1−η；沿同一 δ=e^{−S} 见证令 S→∞，比值趋于1。Q∞=∥h∥²，所以这正是原消费者的分母。保留“先任意 η>0、固定 0<ε≤1，再取见证序列”的原陈述；没有用 ε→0 替代固定 ε。

本轮 H 的通用目标适用于任意实 Hilbert 空间，包含原 S₀、双侧完整 T 误差、两个正范数、完整 T 下界、(CS) 和任意 η 阈值。具体实例为
\[
 x=\gamma^{-1}j\in L^2(\mu),\quad
 y=\gamma^{-1}h\in L^2(\mu),\quad e=\gamma^{-2}E.
\]
其 norm 前件由 (N) 支付，残差前件由 (N) 的第三式支付，|e|≤CT 由 (E1) 支付，m>0、Cj/Ch/C_R/CT≥0 由原常数定义支付，σ=±1 与 S≥S₀ 为原参数条件。Lp 代表的加法、缩放、内积同实际积分一致。此具体实例化在本文解析层完成，未在 H 中导入原实际 q/Y/场定义或跨证书自动组合。

## 8 对全部 ε 的原 K 阈值

保持原
\[
 C_*=\max\{0,\tfrac23\log(c_0C_\lambda)\},\quad
 K_0=\exp\max\{\tfrac32(S_0+C_*),3C_*\}.
\]
I>0、C₀≥1 保证 CF、CJ、Cλ>0，故对数合法。任给 0<ε≤1、K≥K₀，取 S=(2/3)logK−C_*、δ=e^{−S}、γ=c₀ε。则 S≥S₀≥log4，故 δ≤a；又 S≥(1/3)logK。按 c₀Cλ≤1 和 >1 两种情况，
\[
 c_0C_\lambda e^{-3C_*/2}\le1.
\]
因而 (B) 给 λ≤εK，(M) 给 M≤ε。原支撑及无散度 Schwartz 条件由同一个构造支付，Dε 正性已在上节给出，所以实际见证仍属于原 X_(ε,K)。

还可保留原归一化下界：因 S≥1，
\[
 D_\varepsilon\le\varepsilon\gamma O
          [\sqrt{m+C_j}+C_{Jz}]\sqrt S,
\]
结合 (T1) 及 S≥logK/3，
\[
 |C_\varepsilon|\ge
 \frac{c_0m}{2\sqrt3\,O[\sqrt{m+C_j}+C_{Jz}]}
 \sqrt{\log K}.\tag{K}
\]
这些常数先固定，与 ε,K 无关。固定 ε 的近饱和序列可取 K_S=exp[(3/2)(S+C_*)]→∞；若要求同样位于 K≥K₀，再令 S≥max(S₀,C_*) 即可。

## 9 完成范围和未结接口

本轮完成原完整 T 的有限解析接续：另一方向项的独立预算、原 CJz/CJ/CF/Cλ/CT、原 S₀ 的完整 T 符号及正分母、原 η 近饱和阈值和对全部 ε 的 K 阈值。没有发现需改动原这些常数的数学数值；新增双侧 C_full 只是把原已给下界补写成明确误差形式。

G/R 为实际函数分件，H 为条件 Hilbert 接口；完整实际 J_z/F/J 的正交积分、椭圆 (E)、E 的 Cauchy–Schwarz、原场实例化、K 参数拼接尚未作为一个完整 Lean 命题验收。前轮两个完整范数的同类形式缺口也仍保留。

本轮未重新认证同记录反射／平移的全 Pi/Pi_Q 字段或三个 minimax 的完整形式接口；(K) 可按原逻辑接入它们。没有 abs+Pi_Q 下界、真实同父 NS 历史或固定 ε 下统一物理能量下界。旧127、旧 Gaussian 收据保持原身份；独立子命题不结清根五债务、不建立生产绑定。未宣称独立同行评审、原创性确认或整篇 Lean 认证；保留并发 Ξ v0.51 和 CloudLab。
