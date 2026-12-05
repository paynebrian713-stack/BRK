# 原见证子类、预算和实际记录像

2026-12-06（UTC+8），基准 main `85ac862bb0d20d3ee1a27e8913fb66b1efb3a123`。接续 #247 的原统一 K/归一化下界、#251 的实际三维场、#254 的完整记录反射；#258 平移衰减只作保留上下文。

## 对象和明确输入

固定原实 C∞ 偶 rho/chi、全部平台/支撑及原 C0/C1 界，不加剖面正性或单调性。原场在 E=((R×R)×R) 上，Rad(a,b)=sqrt(a²+b²)，Fc(F)=F(Rad,z)，

    Cart(F)=(-a y_z-b Fc, -b y_z+a Fc, 2y+Rad y_r).

背景和完整 Omega 保持同一对象，归一化测度仍为 mu=r dr dz。记录 Pi 仍含逐径向 W、完整 Omega、全部非负径向/实频率的单位化 Fourier 模和原八标量；PiQ 增加所有正 R 的 Q_R。energy 仍是三实际柱面分量平方和的积分；乘积最大范数没有代替它。

本包的外部数学输入是四个完整结论函数族 N/S/C/R，而非四个旧条件目标不加前件就能推出结论。N 保留原 K/O/j/Jz/T 五个实际输入及其原依赖；S/C 保留背景 Schwartz、axis、global-divcurl 等旧输入；R 保留 B/Sw/RF/IT/L。当前证书和精确目标可回读，条件链不被这次追加改成无前提整篇证明。

## G：同一真实三维场的几何条件

Geo(F) 显式要求：Cart(F) 及 Oc 为真实 SchwartzMap；真实偏导下散度为零；仅 Rad>0 时用实际 curl 恢复 omega^theta/r；Fc 的闭支撑在 Rad<=1/2、Oc 的闭支撑在 1<=Rad<=2；原轴值与任意角旋转等变；沿正半径截面 Cart(F)((r,0),z)=((br,rF),bz)。轴上不对 sqrt 求导，也不把 Rad>0 的恢复式延伸到除零点。

G 以原 S/C 的完整结论函数族为明确前件，对所有原合法 d、任意实 gamma/s 构造 Geo(FS d gamma s)，并支付原 Budget 中对所有 r>=0 的 Omega 支撑条件。S/C 的 L5 写成 iteratedDeriv 2，本记录写成两次 deriv；新证明显式支付二阶导数等价再运输 Omega、Schwartz 图像、恢复式、支撑和轴值。它们是同一个原 Omega，不能靠类型检查器强行展开便视为已对齐。

Omega 支撑的半轴条件由真正 Cartesian tsupport 推出：对 r>=0，Rad(r,0)=r；若 Omega(r,z)非零，则 ((r,0),z) 属 Oc 的闭支撑，与 r<1 或 2<r 矛盾。闭端点1、2保留；F在1/2端点的零值与闭支撑的端点归属不同。

## X：统一选择接入子类型

定义 XC_(eps,K)={F : Valid(F) and Geo(F) and Budget(eps,K,F)}。这是固定原背景、由旋流函数参数化的实际场子类，不是全体原 X 的重命名或满射断言。Valid 保留实际物理 L²、环量 L∞ 和 Fourier 切片 L¹；Budget 包含两种径向支撑、M<=eps、lambda<=eps K 及严格正 D_eps。

X 以完整 N/R 结论函数族及同一固定 rho/chi 上的完整 G 输出族为前件。G 的局部输入文本与本包 G 输出逐字匹配，Geo/FS 的定义也相同；这是明确的同参数外部条件组合，未登记单个扁平目标的整链验收。

原 N 的常数和量词保持。一次固定剖面/界后，csharp>0、K0>1 在 eps/K 之前选定。对所有0<eps<=1、K>=K0，沿用

    S=(2/3)log K-Cs, d=exp(-S), gamma=c0 eps=eps/(2C0), s=±1.

N 给同一真实 F 的 M/lambda 预算、正分母和 s C_eps(F)>=csharp sqrt(log K)。R 给真实 Valid，G 给真实几何和 Omega 支撑，chi 的原外支撑给 F 的半轴支撑。因此两个真实见证 Fp=FS(d,gamma,1)、Fm=FS(d,gamma,-1) 均得到 XC 的实际子类型值 xp/xm。这里没有把任意 gamma（尤其0）的 Valid 当作正分母，也没有另选 eps 相关的 csharp/K0。

## 实际记录像和两个带符号消费者

PX(u)=Pi(u.val)，PQX(u)=PiQ(u.val)，IX=range PX，IQX=range PQX，均使用真正 Set.range 子类型。ReadX(u) 与 ReadQX(u) 自带像归属证明，不增加相位、位置或见证标签。

原 R 给两个完整记录相同，Subtype.ext 将其运输到记录像；证明归属证据不同不会成为新的信息。R 同时给 C_eps(xm)=-C_eps(xp)，N 与 K>=K0>1 给 C_eps(xp)>0 及原 csharp 下界。

对任意实函数 G:IX→R，两个像点相同，所以只有一个报告 g。三角不等式的两方向给 max(|c-g|,|-c-g|)>=c>=csharp sqrt(log K)。IQX 上同理。G 不要求可测、有界、连续或全局风险有限。新目标直接输出两个点的 max 下界，不借实数 sSup 的总定义处理可能无界的风险。

这支付两个带符号消费者 (C_eps,Pi)、(C_eps,PiQ) 在明确原见证子类记录像上的同常数两点障碍；没有把这种下界自动登记为完整原 X 上 inf/sup 的全部上下界。绝对值消费者 (|C_eps|,Pi) 需要平移后 Cart/Geo 与子类型的接入；#258 的实际积分衰减已保留，但该三维拼接未包含在新输出中。仍不声明 (|C_eps|,PiQ) 下界。

原任意 eta>0 消费者、两个平方范数独立渐近、静态范畴及固定正 eps 非统一能量不变。独立脚本复算内平台能量因子 I3(d)*d^-4→∞，没有加入统一能量类。下一有限项是旋流平移后的真实 Geo/XC 连接，再接绝对值消费者与原全 X 的像包含和三种 minimax 组合。
