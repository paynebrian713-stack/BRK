# BL-01｜从 U(1) 温度和控制偏差到功效保证

日期 2026-12-05（Asia/Shanghai）。接手基准 4e9f2608225323f842724a9ff315cae4e7ad37a5。把 PR #235 的审计位统计箱追溯到实际模型参数。使用原零荷 U(1) 热谱、同一组局域涂抹和共同交换谱、\(N=24\) 有限旋转及原两位更新。每份浴从同一参数制备，跨浴独立。控制参数可在窗间预定变化，浴内的逆温度固定，初始两槽保持独立公平。实际查看使用 PR #235 的 456,500 倒数第二批查看。[原统计箱及查看日程](https://github.com/paynebrian713-stack/BRK/blob/4a30498d3b01ecf6095cfe6c06abe72d3d8e717d/research/bl01/u1-power-sensitivity-20261205.md)

## 1. 物理参数的同时容许范围

令 \(\beta_0=2\pi\)，\(\lambda_0=v_{\beta_0}^{-1/2}\)，其中 \(v_{\beta_0}\) 是原单窗场方差。以下偏差可同时存在。翻转反馈保持 \(\theta_j(R)=\tau_{0,j}+\tau_{R,j}R\)，每槽边缘翻转率为 \(\epsilon_j\)，同时翻转概率为 \(\epsilon_j(1+R\theta_j(R))/2\)。

| 参数 | 同时容许范围 |
| --- | --- |
| 逆温度 \(\beta\) | \(|\beta-2\pi|\le 2.5\times10^{-5}\) |
| 局域读出频率 | \(|\lambda_j/\lambda_0-1|\le10^{-7}\) |
| 读出强度 | \(1/2-10^{-7}\le\nu_j\le1/2\) |
| 复位残留 | \(1/2\le a_j\le1/2+10^{-7}\) |
| 边缘翻转率 | \(|\epsilon_j-1/16|\le10^{-7}\) |
| 翻转反馈常数和方向系数 | \(|\tau_{0,j}-5/8|\le5\times10^{-7}\)，\(|\tau_{R,j}-1/4|\le10^{-7}\) |

该幅度下 \(N=24\) 的实际奇多项式旋转保留原局域范数上限 \(\pi/12\)。复位取 \(a=\exp(-\Gamma T/2)\)，若速率与时长都在原值的 \(1-10^{-7}\) 至 1 倍，便落在表中范围。两者都可同时减少。下节的方差比较还给出实际无量纲频率 \(\lambda_j\sqrt{v_\beta}\in[0.999,1.001]\)。原联合标定域中独立评分与报告的前件随同使用；此处扰动保持原共同谱与奇偶结构。[有限脉冲及原联合标定域](https://github.com/paynebrian713-stack/BRK/blob/df36c68aefff93c9ead6588e03f285e0dda58325/research/bl01/u1-calibration-box-20261202.md) · [反馈与平方风险判据](https://github.com/paynebrian713-stack/BRK/blob/448256b288ea7e0d1b19b3d462015b8a00bdb5dc/research/bl01/u1-observable-flag-moments-20261204.md)

## 2. 同一有限历史的热谱耦合

零荷热谱的正二次型按频率的权重正比于 \(q_\beta(p)=|p|\coth(\beta|p|/2)\)，常数因子对比较无影响。有

\[
|\partial_\beta\log q_\beta(p)|=\frac{|p|}{\sinh(\beta|p|)}\le \frac1\beta .
\]

记 \(d_\beta=|\beta-2\pi|\) 的容许上端和 \(b=d_\beta/6\)。由于 \(\beta\ge6\)，每个有限历史的协方差满足 \((1+b)^{-1}\Sigma_0\preceq\Sigma_\beta\preceq(1+b)\Sigma_0\)。用同一个标准正态向量 \(G\) 定义两份潜在谱

\[
X_0=\Sigma_0^{1/2}G,\qquad
X_\beta=\Sigma_0^{1/2}\bigl(\Sigma_0^{-1/2}\Sigma_\beta\Sigma_0^{-1/2}\bigr)^{1/2}G .
\]

这在每个给定前缀保留对应的完整协方差，包括同时变化的跨窗项。取平方根后，任一窗的名义标准化谱差的 \(L^2\) 范数至多 \(b/2\)，不随前缀长增加。频率仍按名义 \(\lambda_0\) 比较，有

\[
\|\lambda_j X_{\beta,j}-\lambda_0 X_{0,j}\|_2
\le b/2+\delta_\lambda(1+b/2).
\]

同一温度范围还保持当前谱与整个过去的最大 Gaussian 相关 \(K_1\le0.0184\)。具体用分离核 \(k_\beta(d)=\pi\,\operatorname{csch}^{2}(\pi d/\beta)/(2\beta^2)\)。相邻窗 \(d\le3\) 给 \(\partial_\beta\log k_\beta\le 11/21\)，所以 \(|C_\beta(2)|\le0.001562766/(1-11d_\beta/21)\)。方差下界为 \(0.09/(1+b)\)。记两者之比的上界为 \(x\)。每多隔一窗，分离核绝对值比至少衰减到原来的 \(1/4\) 以下，因为 \(\beta<2.01\pi\) 且 \(e^{400/201}>4\)。过去相关矩阵最小特征值至少为 \(1-8x/3\)，当前与过去各坐标相关的平方之和至多 \(16x^2/15\)。由此得到所用最大相关界。方差与滞后二窗的原平方风险标定条件由原 \(|\beta-2\pi|\le5\times10^{-5}\) 传递范围覆盖。[U(1) 热态的构造](https://arxiv.org/abs/1109.2064) · [场协方差包围](https://github.com/paynebrian713-stack/BRK/blob/977937dbfe1ddd7a1f5027ba88890989172026f4/research/bl01/u1-scalar-covariance-bounds-20261202.json)

## 3. 从谱与控制偏差到审计位

原写入条件均值为 \(m_j+d_jU_j\)，其中 \(m_j=(1-a_j^2)b_{j,N}\)、\(d_j=a_jc_{j,N}\)。对有限角的输入 \(z=\nu_j\sin(\lambda_j X_{\beta,j})\)，在 \(|z|\le1/2\) 内，有限正弦响应的导数绝对值至多 \(7/6\)，余弦响应的导数绝对值至多 \(7/12\)。这来自 \(\arcsin\) 截断系数非负，以及 \(|b_{j,N}|\le|z|\)。据此付 \(e_m=\|m_j-m_j^0\|_2\) 和 \(e_d=\|d_j-d_j^0\|_2\) 的统一界。

写 \(h_j=1-2\epsilon_j\)、\(\kappa_j=1-2\epsilon_j(1-\tau_{R,j})\)、\(\eta_j=2\epsilon_j\tau_{0,j}\)。单槽条件均值在整体谱反号下仍为奇函数，所以 \(\mathbb E R_j=0\)。混合位有精确关系

\[
p_{X,j}=\tfrac12+\epsilon_j\tau_{0,j}.
\]

温度、强度、频率和复位在此结构内不进入这个边缘式。全表对混合位给 \(d_X\le9.375005\times10^{-8}\)。

给定谱，设 \(W_j=\mathbb E[S_j\mid T]\)、\(V_j^\circ=\mathbb E[V_j\mid T]\)，\(J_j^E\) 为更新前槽积条件均值的偶部。原递推逐窗成立

\[
\begin{aligned}
W_j &= m_j+d_jh_{j-1}h_{j-2}W_{j-2},\\
V_j^\circ &= h_{j-1}W_{j-1},\\
J_{j+1}^E &= \kappa_j(m_j V_j^\circ+d_jJ_j^E).
\end{aligned}
\]

在同一 Gaussian 耦合上逐项相减。\(W\) 的差在 \(L^2\) 中以 \(a_+h_+^2<1\) 收缩，旧槽条件均值再乘 \(h\)。槽积偶部的差在 \(L^1\) 中以 \(\kappa_+a_+<1\) 收缩。源项乘积差支付 \(e_m(\|V^0\|_2+e_V)+\|m^0\|_2 e_V\)，传播系数差支付 \((\kappa_+ e_d+\tfrac12 e_\kappa)\|J^{E,0}\|_2\)。脚本还计入 \(\kappa\) 对名义源项的乘法偏差。原单槽和槽积范数给最终统一的 \(L^1\) 槽积偶部差上界 \(1.724305\times10^{-6}\)。槽积位成功率的变化至多一半，故 \(d_Z<8.622\times10^{-7}\)。不需要把 65 次写入的误差逐次相加。[名义递推及初始奇偶矩](https://github.com/paynebrian713-stack/BRK/blob/24bea7056e6d071cd2afe024e542da7befa98ffe/research/bl01/u1-signed-product-budget-20261204.md)

原跨窗恒等式同样允许各窗反馈参数预定变化。令 \(A_j=R_jH_jK_j\)，\(D_j=U_{j+1}V_{j+1}\)。隔窗混合符号协方差为 \(\kappa_{j+2}h_{j+1}(\mathbb E[A_jm_{j+1}]+h_j\mathbb E d_{j+1})\)。相邻槽积符号的乘积期望为 \(\kappa_{j+1}\mathbb E[d_{j+1}+m_{j+1}U_{j+1}]+\eta_{j+1}\mathbb E[m_{j+1}D_j+d_{j+1}V_{j+1}]\)，其中末项 \(d_{j+1}V_{j+1}\) 由奇偶性平均为零。用 \(K_1\|m\|_2\) 控制当前谱与过去的乘积，用前面的 \(e_d\) 和槽积均值差支撑其余项，得到深窗隔二步 \(X\) Pearson 相关至少 \(0.3229138\)，相邻深窗槽积符号协方差至少 \(0.4225208\)。因此从物理箱传递到统计箱时，两条原保守相关下界都可保留。[跨窗恒等式的名义版本](https://github.com/paynebrian713-stack/BRK/blob/65f66825de8559dedb3fc4bba1abb73b061521fc/research/bl01/u1-joint-window-budget-20261204.md)

## 4. 接回实际查看日程

这个同时物理箱落在 PR #235 的联合扰动箱内。用上述更紧的统计端点复算，制备上限仍为 **467,000**、计划写入上限仍为 **30,278,000**。双段通过率至少 **95.1032333%**，条件扩窗率至少 **96.3138084%**。每次实际查看折合 100,000 次写入时，合计期望上界为 **26,624,905**。原平方风险判据和任一前缀 **1%** 误发上界沿用。

温度单独变化时还核查了 \(|\beta-2\pi|\le3.9\times10^{-5}\) 的例子，混合位成功率保持原值，槽积位成功率变化小于 \(9.864\times10^{-7}\)，同样覆盖到原稳健日程。归档另列物理箱各坐标单独变化时的转换结果。同时变化的保证由整套递推直接计算。

证据为热谱解析比较、有限前缀的 Gaussian 耦合、条件矩递推和有理端点复算。装置实测与独立形式验收待完成，BRK 服务未返回 BL-01 契约和前沿。复算时将 PR #234、#235 的归档与其脚本依赖放在同一目录，再运行本轮脚本。[复算脚本](verify_u1_physical_power_box.py) · [物理区间与功效归档](u1-physical-power-box-check-20261205.json) · [PR #235 工件](https://github.com/paynebrian713-stack/BRK/pull/235/files) · [PR #234 工件](https://github.com/paynebrian713-stack/BRK/pull/234/files)

下一项沿两个槽积相关源项直接估计温度及脉冲导数，检验能否在同一计划预算下扩大联合物理箱。原 §5.4 与非交换评分仍分别待证。
