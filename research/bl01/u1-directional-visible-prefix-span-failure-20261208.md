# BL-01｜固定回写概率下，长跨度使两位擦除证书失效

2026-12-08（Asia/Shanghai）。接手主线 b7ef0428fdeab01a6945c2ccad91c460dd3c6e9a。接续 #331，固定原定向 \(U(1)\) 仪器、原平方评分和最近两位的滚动覆盖，比较同一正激活率下的不同物理回写跨度。证明单窗位移可以任意小，三窗跨度仍可用原表，并给出一个长跨度区间，其中存在使原容差无法满足的实际可见前缀。[#331 的定向回写证书](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md)

## 1. 命题

取原零荷热浴、热参数 \(\beta=2\pi\)、读出幅度 \(\nu=1/2\)，原物理定向位移 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\) 截到 \(1\le\ell\le M\)。每窗回写独立以概率 \(p\) 激活。固定 \(p=1/16\)。对每个 \(0<\alpha\le1/500\)，两项结论同时成立。

1. 若 \(M=3\)，原四项报告表在任意有限运行的每个评分窗 \(t\ge3\)、每条可见前缀上的条件超额平方风险严格低于 \(1/72900\)。允许 #331 的原非评分窗选阶族。
2. 若 \(M\) 满足 \(7/10\le D_M\le 3/4\)，其中 \(D_M=\alpha\sum_{\ell=1}^M1/\ell\)，则全用原 \(N=24\) 读出的允许策略在 \(t=M\) 已经失效。每一对实际最近读数都兼容两条正概率前缀，二者的条件预测均值间隔大于 \(1/125\)。所以只读最近两位的任意报告在其中至少一条前缀上的条件超额平方风险大于 \(1/62500>1/72900\)。

第二项中的跨度总能取到。取达到 \(D_M\ge7/10\) 的最小整数 \(M\)，每次增加至多 \(\alpha\)，故 \(D_M<7/10+\alpha<3/4\)。调和和的积分界还给出 \(\exp(7/(10\alpha)-1)\le M<\exp(7/(10\alpha))\)。例如 \(\alpha=1/500\) 时，该见证的跨度在 \(e^{349}\) 与 \(e^{350}\) 之间。两个范围固定同一个 \((p,\alpha)\)。每种跨度中的评分都由各自的一次实际浴时序产生，基线也用同次协议的全可见前缀。

## 2. 可见前缀下的双向激活界

用 \(U_i=(-1)^iY_i\)、\(G_i=(-1)^iW_i\) 记号去掉物理位移的交错符号。它只在证明中对每窗的符号作已知翻转，均值间隔的绝对值与平方风险保持相同。热谱边缘是标准高斯，协方差绝对值仍满足原 #180 区间给出的 \(\lvert\operatorname{Cov}(G_i,G_j)\rvert\le (1/50)(1/7)^{|i-j|-1}\) 对 \(i\ne j\)。令 \(Z_i\) 为回写的未读激活位。每个固定热谱上的实际顺序律为
\[
 \phi_i=-\sum_{\ell=1}^{\min(i,M)}
       \frac{\alpha}{\ell}Z_{i-\ell}U_{i-\ell},
 \qquad
 \Pr(U_i=u\mid G,U_{<i},Z_{<i})
    =\tfrac12(1+u\psi_{N_i}(G_i+\phi_i)).
\]
其中 \(Z_i\) 在当窗读出后由新的独立辅助系统产生。原 \(\psi_N\) 为奇响应，\(|\psi_N|,|\psi'_N|\le1/2\)。任意有限可见字串都有正概率，因为每一次读出任一符号的条件概率至少为 \(1/4\)。[原定向符号和共同热谱](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5-L16) · [原标量协方差区间](https://github.com/paynebrian713-stack/BRK/blob/977937dbfe1ddd7a1f5027ba88890989172026f4/research/bl01/u1-independent-score-20261202.md#L53)

记 \(h=(u_0,\ldots,u_{t-1})\)，\(D=D_M\)。先给定共同热谱及除 \(Z_j\) 外的其他未读激活位。在同一字串 \(h\) 上切换 \(Z_j\) 时，第 \(j+\ell\) 个已读窗的输入相移改变至多 \(\alpha/\ell\)，其余已读窗的相移和选阶不变。每项似然的对数导数绝对值至多 \(1\)，因为因子为 \(1+u_i\psi_{N_i}\)。因此两种激活状态的前缀似然比落在 \([e^{-D},e^D]\)。Bayes 公式后再积分所有给定的热谱与分支，得到在每条实际可见前缀上
\[
 q_-:=\frac{p}{p+(1-p)e^D}
 \ \le\ \Pr(Z_j=1\mid h)\ \le\
 q_+:=\frac{pe^D}{1-p+pe^D}
 \qquad(j<t).
 \tag{1}
\]
于是 \(\mathbb E[|\phi_i|\mid h]\le D q_+\) 对 \(0\le i\le t\)。当较早的可见符号使其同向叠加时，同一推导也给出旧相移和的条件下界。式 (1) 已在实际可见律上积分，允许未读激活位在给定可见历史后相互依赖。[先前的逐配置障碍 #272](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L147) · [未读分支的平均后验 #290](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L48)

在短跨度 \(M=3\)，\(D\le11/3000\)。用 \(p=1/16\) 及 \(e^D\le(1-D)^{-1}\)，有 \(Dq_+\le 11/47835<1/4000\)。#331 的有效相移和为 \(D\)，其较紧的逐前缀后验上界至多 \(q_+\)。原表的逐前缀证书遂适用。此证明也覆盖 \(D_M\le11/3000\) 的其他有限跨度。[原表的充分条件](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md#L54)

## 3. 评分对同向旧位移的响应

以下全窗固定 \(N=24\)。固定前缀 \(h\) 和全部评分前激活位 \(z\)，令 \(\nu_{h,z}\) 为条件热谱，它由原共同高斯谱乘以前缀中的移相似然得到。定义 \(F_{h,z}(s)=\int\psi_{24}(G_t+s)\,d\nu_{h,z}\)。实际下一均值是 \(\mu_p(h)=\mathbb E[F_{h,Z}(\phi_t)\mid h]\)，零回写均值函数记作 \(\mu_0(h)\)。

设 \(A\) 是有限热谱的协方差绝对值在非对角上的矩阵，\(P=A(I-\tfrac52 A)^{-1}\)。记 \(a_0=0,\ a_{\pm k}=(1/50)(1/7)^{k-1}\)。对称卷积级数 \(\mathcal P=\sum_{n\ge1}(5/2)^{n-1}a^{*n}\) 逐项控制 \(P\)，总质量至多 \(14/265\)，所以 \(\sum_{i<t}P_{ti}\le7/265\)。用原单坐标删除系数 \(3/4\) 逐处去掉移相似然，比较两边第 \(t\) 坐标的 \(W_1\) 距离。每个移相后的因子仍可用同一个删除系数，因为一维估计对所有高斯条件均值统一。目标坐标无似然因子，两边条件高斯在相同方差下的 \(W_1\) 距离即均值差的绝对值。因此
\[
 W_1\big((\nu_{h,z})_t,N(0,1)\big)
 \le (3/4)\sum_{i<t}P_{ti}\le 21/1060 .
 \tag{2}
\]
这里使用原局部比较的再耦合步骤。具体地，若 \(a_i\) 为最小总坐标距离耦合的各坐标距离，则 \(a\le\tfrac32 B a+b\)，其中 \(B=A(I-A)^{-1}\)，\(b_i=3/4\) 对 \(i<t\)，\(b_t=0\)。在目标坐标用 \(a_t\le (Ba)_t\)，迭代即给 \((P b)_t\)。同一比较也给
\[
 \left|\mathbb E[F_{h,Z}(0)\mid h]-\mu_0(h)\right|
 \le \frac5{12}\sum_{i<t}P_{ti}\mathbb E[|\phi_i|\mid h]
 \le \frac7{636}D q_+ .
 \tag{3}
\]
式 (3) 只比较评分前的似然相移，沿用 #331 的单站相移系数 \(5/4\) 与目标平滑系数 \(1/3\)。[原一维删除与相关传播](https://github.com/paynebrian713-stack/BRK/blob/95f419519b2ec61f20fb6b044a1a20e8dc48edda/research/bl01/u1-adaptive-rolling-fixed-score-risk-20261206.md#L77) · [定向相移比较](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md#L58)

原有限响应一致逼近 \(\tfrac12\sin x\)，误差至多 \(\epsilon_{24}=1/(3\cdot2^{49})\)。给定 \(0\le a\le3/4\) 及 \(\sigma\in\{-1,1\}\)，函数 \(x\mapsto\sigma[\sin(x+\sigma a)-\sin x]/2\) 的 Lipschitz 常数至多 \(a/2\)，在标准高斯下的平均值为 \(e^{-1/2}\sin(a)/2\)。由 (2) 得
\[
 \sigma\,[F_{h,z}(\sigma a)-F_{h,z}(0)]
 \ \ge\ \tfrac12 e^{-1/2}\sin a-\tfrac{21}{2120}a-2\epsilon_{24}
 \ \ge\ \tfrac{13}{50}a-2\epsilon_{24}.
 \tag{4}
\]
最后一步用 \(\sin a\ge a-a^3/6\) 和 \(e^{-1/2}>3/5\)，因 \(87/320-21/2120>13/50\)。这一步直接控制真实有限读出的移相响应，避免对很长前缀作线性化近似。

## 4. 同一个两位格的两条实际前缀

取 \(t=M\)、\(7/10\le D\le3/4\)。固定任意共同的最后两位 \(u_{t-2},u_{t-1}\)。对 \(\sigma=\pm1\) 定义 \(h^\sigma\)，令它的每个更早符号 \(u_0,\dots,u_{t-3}\) 都等于 \(-\sigma\)。对每组未读分支，评分相移可写成
\[
 \phi_t=\sigma S_{\rm old}+r,\qquad
 S_{\rm old}=\sum_{\ell=3}^{M}\frac{\alpha}{\ell}Z_{t-\ell},\qquad
 |r|\le\alpha Z_{t-1}+\tfrac{\alpha}{2}Z_{t-2}.
\]
由 (1)，在实际前缀 \(h^\sigma\) 下，\(\mathbb E[S_{\rm old}\mid h^\sigma]\ge q_-(D-\tfrac32\alpha)\)，而 \(\mathbb E[|r|\mid h^\sigma]\le q_+\tfrac32\alpha\)。特别地，即使已积分掉所有激活位，旧段的相移仍沿给定可见字串确定的方向累积。

由 (4) 和 \(\|\psi_{24}'\|_\infty\le1/2\)，再支付 (3) 的似然后验变化，得到
\[
 \sigma[\mu_p(h^\sigma)-\mu_0(h^\sigma)]
 \ \ge\ \frac{13}{50}q_-(D-\tfrac32\alpha)
       -\frac34\alpha q_+-\frac7{636}Dq_+-2\epsilon_{24}
 =:\Gamma .
 \tag{5}
\]
同一两位格里的零回写均值 \(\mu_0(h^\pm)\)，各自偏离同一个零回写短后验均值至多 \(1/3800\)。用 #327 的删旧项即可，因为全用 \(24\) 阶。因而
\[
 \mu_p(h^+)-\mu_p(h^-)\ \ge\ 2\Gamma-1/1900.
\]
用 \(e^{3/4}<17/8\) 得 \(q_-\ge8/263,\ q_+\le17/137\)。再用 \(D-\tfrac32\alpha\ge697/1000\) 和 \(\tfrac32\alpha\le3/1000\)，得到
\[
 2\Gamma-\frac1{1900}
 \ \ge\
 2\left[
 \frac{13}{50}\frac8{263}\frac{697}{1000}
 -\frac12\frac{17}{137}\frac3{1000}
 -\frac7{636}\frac{17}{137}\frac34-2\epsilon_{24}
 \right]-\frac1{1900}
 >\frac1{125}.
\]
同一两位报告在两条历史上必须取相同预测。至少一条历史的该预测与全史均值相差超过 \(1/250\)，故条件超额平方风险大于 \(1/62500\)。这个论证允许任意依赖已知时钟的最近两位报告。若改为其他两位编码，兼容前缀集合需要再检验。[原删旧误差及均值宽度判据 #327](https://github.com/paynebrian713-stack/BRK/blob/63f3f243b291e7afa9d0d59e4fd6113c2ea4fb49/research/bl01/bl01-causal-erase-certificate-20261208.md)

## 5. 资源、复核和范围

每窗仍只用两位持久预测记录。先用旧表报告，复位老槽后经实际耦合取得并写入新读出，再触发定向回写。每次回写鲜备并当窗弃置一只辅助位。原读出和回写的积分控制范数上界分别为 \(\pi/12,\arcsin\sqrt p\)，每次回写需要在下一读出前控制其后 \(M\) 窗的局域支撑。两个跨度的区别落在这个物理控制范围和读出前沿。长跨度见证的两条前缀各有正概率，证明使用的直接概率下界仅为 \(4^{-M}\)。所以逐前缀证书的失效和平均风险的大小仍需按各自的量词评价。[原资源计数](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md#L120)

在导入 #180 标量协方差区间的前提下，完成手工解析和有理数复核。短跨度相移预算上界约 \(0.000229957144\)，长跨度均值间隔的可用下界约 \(0.008077596418\)。另用有理离散响应枚举了 8 种短可见字串，核对旧段和最近位移分解在条件化后的等式。长跨度结果来自解析证明。BRK 服务返回研究记录不可读，独立形式验收和实测待做。

本轮证明固定 \(p=1/16\) 时的逐前缀失败，给出了每个 \(0<\alpha\le1/500\) 的有限跨度见证。实际起始失效跨度、任意更小 \(p\) 下是否仍有见证、超阈前缀的实际概率上界和其他两位编码能力仍待检验。下一项可沿原可见历史律估计超阈事件概率，把逐前缀反例接到同容差下的失败概率保证。原 §5.4 义务保留。
