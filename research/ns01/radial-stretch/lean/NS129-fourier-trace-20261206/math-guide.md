# 实际 Fourier/Plancherel 与条件截面预算

2026-12-06（Asia/Shanghai）。来源main `91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7`（#282），直接问题是将一般Schwartz频率界接到真实轴向L²截面。原NS128/129解析闭合候选地位不变，本文只记录本轮有限形式范围。

## F：实际一维变换

任意真实复Schwartz函数f，p是实际deriv f的Schwartz表示，fh、ph由mathlib的实际Fourier连续线性映射作用于f、p定义。原生规范是

\[
\mathcal F f(\xi)=\int_{\mathbb R}e^{-2\pi i\xi z}f(z)\,dz,\quad
\omega(\xi)=2\pi\xi,\quad M(\xi)=\omega(\xi)\mathcal Ff(\xi).
\]

F证明ph=iM、M的实际MemLp与平方可积、ph/M的平方积分等于实际f'的平方积分、fh的平方积分等于f的平方积分，并给出实际eLpNorm.toReal的相应等值。没有导数乘子、变换可积性或Plancherel前件，也没有Gaussian限制。

原稿单位化角频率变换对应 \(\widehat f(k)=(2\pi)^{-1/2}\mathcal Ff(k/(2\pi))\)。本轮形式目标直接使用原生xi与k=omega(xi)；幅度和Jacobian对应另以精确Gaussian复算核对，没有把k直接当xi。物理测度保持r dr dz，不引入角向2pi。

## B：精确条件接口

B目标的两个首要前件是本轮**完整F结论族**和#282**完整C结论族**，逐字保留实际目标。两份证据分别刷新并比对；B是实际内核检查的条件连接，没有在同一源内重放完整旧C和F证明，`unconditional_combined_replay=false`。

其余输入是实际函数接口：

- U、H是以r为参数的轴向Schwartz行函数；q_xi是径向Schwartz函数。
- 对每个r、xi，q_xi(r)等于实际Fourier(U(r,·))(xi)，且实际径向导数q'_xi(0)=0。
- 只对r>0要求实际Fourier(H(r,·))(xi)=L_omega q_xi(r)，其中L_k=v''+3v'/r−k²v。
- HP(r,z)=H_r(z)、HS(r,xi)=Fourier(H_r)(xi)联合可测；HP在原mu=(r dr).prod dz上实际MemLp 2。

这里H是源场名称，不是NS中的子午漂移b。上述接口尚未从原三维速度恢复的U与H=Omega_z全部形式支付；它们不是对原全类定理新增的隐含假设。本轮没有把输出U_z截面界、HS可积性或谱等距当作输入。

只在r>0识别算子非常必要。以q=e^{-r²}为例，r→0时3q'/r的经典极限为−6，而Lean除零总定义给0。轴上物理L的经典值与总定义可差6；规范化轴向Gaussian在xi=0时对应差6sqrt(pi)。径向测度在轴上为零，证明以正半轴的a.e.等式传递真实L²范数，最终截面结论仍量化所有r≥0。

## 实际证明与消费者

先对每个H(r,·)用F得到行Plancherel。HP的实际平方可积性、HS联合可测和各行平方可积性，经实际`integrable_prod_iff`证明HS在mu上的平方可积与MemLp。实际Fubini给

\[
\int |HS|^2r\,dr\,d\xi=\int |HP|^2r\,dr\,dz,
\qquad \|HS\|_{L^2(\mu)}=\|HP\|_{L^2(\mu)}.
\]

固定r≥0。F把实际Fourier(deriv U(r,·))识别为i omega q_xi(r)；C在频率k=omega(xi)给

\[
3|\mathcal F(\partial_zU(r,\cdot))(\xi)|^2
\le\int_0^\infty |\mathcal F(H(s,\cdot))(\xi)|^2s\,ds.
\]

双方实际可积性已经支付，积分xi并用真实Fubini/Plancherel，得到对每个r≥0的

\[
3\|\partial_zU(r,\cdot)\|_{L^2_z}^2\le\|H\|_{L^2(\mu)}^2,
\quad
\|\partial_zU(r,\cdot)\|_{L^2_z}\le\frac{\|H\|}{\sqrt3},
\quad
\|\partial_zU(r,\cdot)\|_{L^2_z}\le\frac{\|H\|}{\sqrt2}.
\]

没有将sup与积分交换为等号；目标直接量化每个r且使用同一源范数。k=0与负频率都保留，没有除以频率。转换toReal之前有相应实际MemLp，避免用无穷范数的总定义默认值充当预算。

## 复核与剩余工作

F、B的实际任务/版本/目标/公理/五阶段状态在形式索引及各模块真实文件中。完整源、准备和Explore/Formal失败日志及真实成本均保留，限额/SDK/累计用量不改，无宿主Lean。独立脚本不读候选/回执：39精确式、15具体错误对照、4组实/复剖面通过，28点80位诊断另列；这些算例不替代一般性证明或外部同行评议。

下一有限项从一般联合Schwartz U构造并核验本节的实际部分Fourier接口，优先径向Schwartz正则、轴导数与算子/导数交换；再连接原三维U与H=Omega_z。W全类FTC/对数预算、原全类上界/三类minimax的完整形式组合仍开放。原eps/K/eta、两独立平方范数、三消费者/同记录、静态非统一能量、NS127/Gaussian历史及并发Xi/Pc/有符号功原门保持。新支付0、五根生产消费者未结，不宣称整篇Lean/NS、sqrt3最优、原创性确认或独立同行评审。
