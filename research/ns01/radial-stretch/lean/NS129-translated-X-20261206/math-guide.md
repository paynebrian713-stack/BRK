# 固定背景平移、实际子类与绝对值恢复障碍

2026-12-06（UTC+8），来源 main `20865a9691dcca9c6e7f5e7da56142f61e94c9ab`。接续 #262 的实际 Geo/XC 与带符号消费者、#254 的完整 Pi 平移、#258 的真实 T/Q 衰减。本包仍是明确前件下的有限数学连接。

## T：只平移旋流的真实三维闭合

令 S_L(a,b,z)=(a,b,z-L)、Z(r,z)=0。原背景固定，实际全速度满足

    Cart(Tau_L F)=Cart(Z)+(Cart(F)-Cart(Z)) composed with S_L.

这是背景加平移后的旋流，不是将全速度一起平移。T 以 #262 的完整 G 结论函数族为明确前件；G 对 gamma=0 的实例支付 Geo(Z)，对原任意合法 d、任意实 gamma/s 支付 Geo(FS)。没有新添未支付的背景正则性前件。

从 Geo 提供的两份真实 SchwartzMap 构造 sz+shift(sf-sz)。S_L 具有真实 temperate growth，且由三角不等式有 ||x||<=(1+||c||)(1+||S_L x||)，c=((0,0),L)。mathlib compCLM 因而支付完整 Fréchet Schwartz 性。权重常数可以依赖 L；没有声称所有 L 的 Schwartz 半范数统一有界。

对三分量逐一支付全部九个真实 Cartesian 偏导：

    partial_i Cart(Tau_L F)(x)
      =partial_i Cart(Z)(x)+partial_i Cart(F)(S_L x)-partial_i Cart(Z)(S_L x).

z-L 的导数链系数为正一。由此散度为零；角涡量的两个移位背景项严格抵消，留下同一个 Oc(x)。角涡量除法只在 Rad>0 使用，轴上的 curl 分量单独由原轴值运输，第三分量为2F(0,z-L)。

S_L 不改半径，闭支撑仍为 Fc 在 Rad<=1/2、Oc 在1<=Rad<=2。旋转和 S_L 交换，旋转算子对向量加减线性，所以原任意角旋转等变保留。正半轴截面仍是((br,r Tau_L F),bz)。全阶光滑、轴正则、支撑和几何均由实际函数证明，没有换成有限轴端 jet。

## B：所有实平移的 XC 与同一记录像

B 以原完整 N/R 结论及同一 rho/chi 上的完整 T 输出族为明确前件。沿用原剖面、C0/C1和全部常数，在 eps/K 前固定 csharp>0、K0>1；对全部0<eps<=1、K>=K0及s=±1，仍取

    S=(2/3)log K-Cs, d=exp(-S), gamma=c0 eps=eps/(2C0).

原 N 支付 d 的范围、gamma>0、M/lambda预算、D_eps>0以及 s C_eps(FS)>=csharp sqrt(log K)。这里的带符号下界只属于原校准基点，不宣称每个平移都保持此下界。

T 的 L=0 实例给基点 Geo，所有实 L 实例给平移 Geo；R 给两侧 Valid、Budget 等价、完整 Pi、真实能量、八标量 N 和 D 保持。于是基点 u0 和每个实 L 的 uL 均成为真正 XC_(eps,K)={F:Valid F and Geo F and Budget eps K F} 成员，并且 ReadX(uL)=ReadX(u0)。记录仍含原完整 W/Omega/Fourier模/八标量；没有相位、位置或见证标签。

mu=r dr dz及三实际柱面分量平方和的能量保持，乘积最大范数不替代物理能量。固定 d 后能量对 L 相同，不意味着固定正 eps 下对 d→0或K→∞统一有界。

## A：绝对值消费者的原四分之一常数

A 以 #258 完整 D 衰减结论和同参数完整 B 输出族为明确前件。取 s=1，B 和 K>=K0>1 给实际 u0 的正分母、C_eps(u0)>0及原 csharp下界。无需新加 C非零或 Q_1>0 前件。

先固定 eps/K及其 d/gamma，再在原归一化衰减中取 eta=|C_eps(u0)|/2，得到一个 L0，使所有实 L>=L0 的实际 XC 平移成员满足同 Pi 像、|C_eps(uL)|<|C_eps(u0)|/2。

对记录像 IX=range(Pi|XC) 上任意实函数 G，相同像点只能给同一报告 g。令 c=|C_eps(u0)|、q=|C_eps(uL)|，则 c-q>c/2，故

    max(|c-g|,|q-g|) >= c/4 >= (csharp/4)sqrt(log K).

预测器不要求可测、有界、连续或有限全局风险；输出直接是两个点的 max，不依赖实数 sSup 对无界集合的总定义。四分之一系数保持原绝对值消费者论证，没有提高成缺乏依据的二分之一。

加上 #262，同一 XC/记录像上三种指定消费者的条件两点下界现已分别接入：(C,Pi)、(C,PiQ)、(abs C,Pi)。平移未保持 PiQ，因此不新增(abs C,PiQ)下界。全体原 X 的形式包含、记录像限制、原 inf/sup 与全部上下界组合仍待完成。

## 组合边界

T到B、B到A按同一固定参数作外部条件组合，局部输入体和 Geo/FS/XC 定义逐字核对。原 G/N/R/D 各自的 S/C、实际 K/O/j/Jz/T、B/Sw/RF/IT/L、J/E/支配收敛等依赖保持；未在一个无前提目标里重放整链。XC仍是固定背景的原实际场子类。

原 eta、两个平方范数独立渐近、静态范畴、固定正eps非统一能量、NS127/Gaussian历史和并发Xi/Pc原门保持。新支付0，五根及生产消费者未结，不据此宣称实际NS历史、首次奇异排除、同行评审或整篇认证。下一项核对并形式化 XC 到原 X 的实际包含和记录像限制，再连接三种原 minimax 表述。
