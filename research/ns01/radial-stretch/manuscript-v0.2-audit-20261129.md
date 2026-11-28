# v0.2 逐项自审与文献对照

日期 2026-11-29。基准 main `67c09c6581c7bf150fda07332c1d1f982949a2af`；开始与写入前远程 main 相同，开放 PR 查询为空。交付 [独立稿](manuscript-v0.2-20261129.md)。本次由同一 AI 会话从定义重新推导，属于内部自审，不称独立同行评审。未使用子代理、未邀请外部审稿人。模型成本与全部人工时间未知。

## 来源与修订

已读 README、AGENTS、STATUS、Freeze 1.0、原 v0.1a、NS-128/129 解析闭合候选、工作流与项目衔接。原件不覆盖、不改历史收据。v0.1b/EN 原件仍缺，本稿明确是新修订重建。解析原文与两份直接来源可由同一基准提交定位。

支撑措辞的版本澄清：原 v0.1a §6 的紧支撑描述用于采用紧轴向 A、B 的旋流部分，在该构造中正确；不能移用于完整子午速度或 Gaussian 替代。完整子午速度只为 Schwartz；Gaussian 替代的旋流也只有径向紧支撑。v0.2 统一使用三维 Schwartz、径向支撑，绝对值平移证明用支配收敛，不再用紧轴向支撑。本轮未发现改变主定理的数学错误。原上界常数无需修改：自审曾误疑 1/sqrt(2)，随后重新算核积分确定原值成立；该误判没有写为数学勘误。定理2保留任给 eta、固定 eps 的原量词，并单列 Gaussian 见证的极限1加强。

## P01 至 P08 复算

| 项目 | 复算与裁定 | 稿中位置 |
| --- | --- | --- |
| P01 | curl 约定 omega^theta=partial_z u^r-partial_r u^z；流函数产生 -L5y，L5U=Omega_z；完整 T 分部积分交叉项消去。轴端 r² 因子消失。 | §1 几何段、§2 |
| P02 | 四倍交叉项 4 Re∫A_kv conjugate(v_r)dr 等于 4∫abs(v_r)²/r+2k²abs(v(0))²；再加直接平方项4，系数为8。Hankel核积分=1/(2k²)，得到 abs(kv)²<=abs(A_kv)范数²/2。轴向 Plancherel 给 1/sqrt(2)，轴导数给1/sqrt(8)。W 的 FTC 界和1/K分割合法。 | §6 |
| P03 | q 的二维 Laplace 为零；角积分权总质量1，分部积分端点 sin³=0，给 L5Y=0。r 偶解析展开为 r² 光滑函数，笛卡尔速度轴正则。截断后 Omega 支撑[1,2]，五维能量反证 Omega 非零，z衰减再排除 Omega_z=0。 | §2 |
| P04-a | 原函数 (log(r²+d²)+d²/(r²+d²))/2 的导数恰为 r³/(r²+d²)²；核心=S+log a-1/2+余项，余项在[0,d²/a²]。环带导数有统一界。 | §3 |
| P04-b | G 的第五项无 sigma：sigma h 中的 sigma²=1。第一包络delta²和delta^-2重新分配；轴向平方缩放分别 l、l^-1、l^-3。五乘积平方可积，有限和代价5。两个范数分别用奇偶消交叉、核心积分及r² Taylor误差复算，误差为O(1)。 | §2至4 |
| P04-c | -2sigma<j,h>=norm(j)²+norm(h)²-norm(j+sigma h)²；因此 -sigma<j,h>=gamma²(mS+O(1))，原完整 T 为正 sigma 主项。另一方向项须保留，O(eps gamma)=O(gamma²)，因为 c0 先固定。 | §5 |
| P05 | 固定子午场而只反射旋流。F^-为F^+(r,-z)，J^-=-J^+(r,-z)、J_z^-正、J_r^-负；U_r奇、V偶。W/Omega/Fourier模、八个标量及每个Q_R精确相同，T精确反号。平移只用于Pi。 | §6 |
| P06 | 同记录两值 a,b 对任何实函数G给误差至少abs(a-b)/2；反射得signed下界，平移后绝对值趋零得abs下界。无须可测、连续或可计算G。三类分别完成；未证明abs+Pi_Q。 | §1、6 |
| P07 | F范数O(gamma delta^-3)，J范数O(gamma)，lambda O(gamma delta^-3/2)。先剖面，再c0，再C_*，最后K0；S=(2/3)log K-C_*对全部eps统一。D>0来自Omega_z非零及j平方主项。 | §5、6 |
| P08 | G=0给全部上界，三种同纤维论证给各下界。两独立平方范数及有界残差保证近饱和正分母及1-O(1/S)。保留eta量词并给极限加强。 | §1、5、6 |

### 两个平方范数的独立检查

记 I2=∫r(g')²、I3=∫r³f²。两者在[0,a]恰有同一个核心积分，但环带各自估计，不从I2-I3小反推主项。j 的背景平方 norm(f')² norm(A_l')²=O(delta^-4 delta^4)=O(1)，交叉因 A_l'奇、H偶严格为零。

h 的背景项轴向积分与 m 之差至多 C r²+C delta^8。乘r³f²后分别用∫r⁵f²=O(1)与delta^8 I3=O(1)。扰动平方由 norm(rg)² norm(BV_*)²=O(1)；交叉因 A_l,V 偶、B奇消失。这两个独立证明均不调用 norm(j+sigma h) 界，避免循环。

Gaussian平方矩由 I_n=(2n-1)I_(n-1)/4 得 I1=I0/4、I2=3I0/16，m=4I0-16I1+16I2=3I0。包络所需导数为 exp(w²) 的2、3、4阶多项式。D_*虽非最优但确实覆盖二阶Taylor余项。轴向偶性来自对 cos(2sz) 的实际构造，不是额外假设。

### 尺度与预算

奇偶性还给实际速度能量 norm(u)²=norm(b)²+gamma²[I3*l*I0+norm(rg)²*norm(B)²]，故统一地 asy 1+eps²e^(4S)S。norm(J)+norm(Omega) asy 1，M1 asy norm(u)，从而 M0 asy (1+eps²e^(4S)S)^(3/2)。固定eps下不统一有界，固定K每一对的预算则精确相同。没有同父时间历史或能量约束类的偷偷扩张。

## 有针对性的文献核查

2026-11-29 实际读取下列 arXiv 原文网页，并以“axisymmetric vortex stretching logarithmic sharpness phase retrieval minimax Palasek”及 Wei/swirl/logarithmic 组合检索。检索未确认同一完整定理的先例，也不足以排除先例或确认原创性。

| 原始来源 | 核对位置与关系 |
| --- | --- |
| [Palasek 2610.29012v1](https://arxiv.org/html/2610.29012v1) | Lemma 3.2 柱面迹、Lemma 4.1 伸展 sqrt(log K) 上界直接先行。本稿旋流紧径向支撑消去其外区项；上界不主张原创。其正则性定理不能反向解释为本文的静态最优性结论。 |
| [Zhou 2610.31435v1](https://arxiv.org/html/2610.31435v1) | §2 Lemma 3 全空间迹、§4 专门平方旋流界。它自标研究草稿；与本稿相关的是上界技术，不是三个指定记录的恢复下界。 |
| [Bendory–Beinert–Eldar 1705.09590v3](https://arxiv.org/html/1705.09590v3) | §3.1 经典平移及共轭反射歧义；该综述主要用离散信号。连续逐径向公式在本稿直接证明，不将离散定理无条件搬运到PDE。 |
| [Wei 1508.03318v1](https://arxiv.org/html/1508.03318) | Lemma 2.1 U 椭圆控制及初始量的背景。本文记录保留M0但不固定其统一上界，故不构成其动态正则性判据的反例。 |

候选新增内容限于：实际轴正则、无散度、支撑分离场中的三类全记录定量恢复障碍，与Gaussian构造下实际Cauchy–Schwarz极限1。没有做穷尽数据库/引用网络审查，未认定首次发现；没有将公开预印本当作本稿同行验收。

## 当前 BRK 证据与未结义务

本轮实际 get_research_state/get_record(contract)/get_frontier 一致：NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；五根未单独认证，verified_results/consumers/payments为空。生产scope为归一化周期光滑瞬时场，非本文整空间域。

实际回读 lean_be87643e2483405aa942262b831b4add：verified-lemma/current=true，五径向预算，实际公理 Classical.choice/Quot.sound/propext，debt_settlement=false。未将其扩展为Gaussian或完整PDE认证。实际回读两次失败任务 lean_3fb398508a1541728d5fc3ef4c5655ae 与 lean_7edcf4022d974e2dba252d38f059a15d：均 unverified/current=false，frozen-base-build 缺预编译依赖，未得到128/129形式接受。本轮不重试、不改目标、不创建新Lean任务；原有阻塞状态保留。

本次给出P01–P08内部解析自审及可独立审阅新稿，未取得独立专家验收。下一有限动作是外部数学审阅（先P02规范化、P03轴正则与P04独立渐近），以及补充最近文献查重；形式路线先修复Gaussian依赖，再按原冻结目标验收。v0.1b/EN来源恢复仍独立开放。

并发 Ξ 主轨按当前 STATUS 的 v0.14 与 XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01 保留，不从128/129旧文恢复过时的v0.13为当前状态；不动 Ξ 工件、不增加动态NS-156步骤、不修改契约/消费者/历史/预算、不结清根债务。

## 实际辅助检查

本轮用 Python 标准库 Fraction 在12个有理点复算径向原函数导数等式，并以有理递推核对 m/I0=3；S=2,4,8,12,20 的核心积分公式及余项范围通过浮点诊断。相对链接全部存在，git diff --check通过。这些检查辅助发现算术或抄写错误，不替代上文全称解析推导，也不是Lean或区间证书。
