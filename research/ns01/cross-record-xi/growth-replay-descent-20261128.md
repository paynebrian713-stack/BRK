# XI-NS-GROWTH-01：原源复核与固定记录上的 replay 协变桥

日期：2026-11-28（Asia/Shanghai）。初始 Git 基准：`2c5f5f47763b8a8a0e99689cb7211100dd5b4c3b`；整合时对齐并发更新 `5c187d043b9b3ea68f7667d8c4201456d56bb441` 的 [Ξ v0.3](README.md)。本篇延续倒数和／层析积分消费者，只补一个固定记录族上的条件性换图引理；不更换消费者，不宣布增长目标完成。

## 1. 本轮实际恢复的原源

以下是私有恢复包原件的实际字节指纹；原件没有公开迁入本仓库。它们记录此前聊天论证，`CHAT-EXACT/R0` 和门卡 PASS 标签都不是独立数学证书。

| 原源 | 字节／行数 | SHA-256 | 本轮直接核对位置 |
| --- | --- | --- | --- |
| REC-AH-08A_AH51-56.md | 30261／1056 | `0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c` | AH55，700–800 行：换图公式、global-regularity 的适用域及 record covariance 未付义务 |
| REC-AH-08B_AH57-62.md | 29244／769 | `9c561589315fd6c1db5541c4b8624fd99505ecac5abc7dd12e406ba3322dcbdb` | AH62，660–720 行：weak preparation、two-copy pair ancestry 与未付前驱递推 |
| REC-AH-08D_AH69-74.md | 30834／634 | `91906f712fd2ba29d79e0e9e9cdf423c17ed27829033698b71d48c0b455376b0` | AH70，146–234 行：full marked root、pair residual、raw count 撤回及 future sufficiency 的边界 |
| REC-AH-08H_AH93-96.md | 26001／851 | `3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934` | AH95–96，386–746 行：真实 residual、固定间隙支付及跨记录增长仍未付 |

初始有限检索覆盖用户指定原源目录、当前 Codex 工程树、附件目录和可见 visualization 文本；没有找到 AH97 以后精确恢复包。原共享链接读取超时。初始因此请求用户补充路径；不能由摘要补写缺失定义。

提交前 main 已合入另一会话的 PR #11。本轮随即读取 [AH99 选择器审查](ah99-selector-audit-20261128.md)、[AH100–109／AH116 恢复审查](ah100-109-recovery-audit-20261128.md) 和 v0.3 README／STATUS。这些工件已登记 AH97–116 的私有历史线程、文本指纹和截断边界；不能继续宣称整个项目尚未恢复这些历史。本会话尚未直接取得其精确私有文本，本文不会把该会话的历史复核当成本会话重新证明了全部历史结果，也不会覆盖它窄化后的主任务。

## 2. 源复核纠正了什么

1. **AH70 不是可数原子生成器定义。** 它把未来相关性归到 marked root／pair residual，指出原始事件数或 genealogy BV 不是最终不变货币；它没有在本轮读到的段落中给出每条 physical collision 对应哪个离散原子、何时两个 occurrence 相同、如何规范选取全部原子的规则。
2. **AH55 的合法换图范围相对于消费者。** 全局光滑性／奇性在合适的完整授权换图下保持，不代表 frozen-root、record-max、first-hit 或定量支付自动协变。原文将后一项明确留为未付。
3. **AH62 的精确 pair ancestry 不产生计数递推。** 源可拉回同父 collision pair history，与该信息给出离散前驱、排除记录稀疏是不同命题；原文已经明确不从 weak preparation 推出稳定前驱。
4. **需要保持的首先是收敛类型。** Ξ 本身严格不变是一个充分但更强的要求。若原子和窗口有合法对应，统一可比的 Ξ 权重就足以保持当前倒数和发散消费者；不能只因某次换图改变 Ξ 数值便宣称消费者失败。

本篇下面证明第四点在一个真实 NSE 换图机制上的具体版本，仍不把缺失的离散生成器假定为已经存在。

**与最新历史去重。** v0.3 已把 AH97 的 temporal fan-in、AH98 的局部支付管、AH99 的 Gram/Bessel 边界和 AH105–107 的 generic D-packing stop 串起；AH116 再次明确 fresh-carrier 定理未付。因此本文的固定记录前件不能用来替换 first-singular fresh-carrier 生成。它也不推进 AH99 的仿射 selector／operator binding。以下引理只处理已经匹配好的记录，不能被记作第四次主增长结果或 AH107 stop 的解除。

## 3. 条件性桥引理：固定物理记录上的次主阶换图

### 3.1 精确前件

令 \(u,p\) 是一段预终止时间内的光滑不可压 NSE 解，\(\nu>0\)。取 **已经给定** 的可数带标记记录族；不声称这个记录族已经由 AH source atom 生成。第 n 条带有：

- 用于定义速度最大值的物理时间集合 \(K_n\)，以及 \(0<M_n=\sup_{t\in K_n,x\in\mathbb R^3}|u(x,t)|<\infty\)；
- 冻结的物理窗口 \(I_n=[s_n,t_n]\)，长度 \(\ell_n=t_n-s_n>0\)；
- 冻结的中心时间 \(t_{c,n}>t_n\) 和选定端点的物理热龄 \(\tau_n>0\)；
- 第一层时间缩放的准确绑定 \(B_n=M_n^2\tau_n\)、\(L_n=M_n^2\ell_n\)。例如可选 \(\tau_n=t_{c,n}-s_n\)，此时 B 是较大端点热龄。

设 \(h\in C^2\)，换图后这些时间标记指向 **同一物理记录和同一窗口**。令

\[
v(x,t)=u(x-h(t),t)+\dot h(t),\qquad
q(x,t)=p(x-h(t),t)-\ddot h(t)\cdot x.
\]

记 \(M'_n=\sup_{K_n\times\mathbb R^3}|v|>0\)，\(H_n=\sup_{K_n}|\dot h|<\infty\)，并假设

\[
\varepsilon_n:=H_n/M_n\longrightarrow0.
\]

用同一物理热龄和时长定义 \(B'_n=(M'_n)^2\tau_n\)、\(L'_n=(M'_n)^2\ell_n\)。这些是桥引理的显式前件，不是追加到 XI-NS-GROWTH-01 的已付假设。特别是“同一窗口”不等于对换图后的数据重新执行 first-hit 后自然得到同一窗口。

### 3.2 实际 PDE 与耗散的协变

令 \(y=x-h(t)\)。直接求导得到

\[
\partial_tv=(\partial_tu)(y,t)-\dot h\cdot\nabla u(y,t)+\ddot h,
\quad
(v\cdot\nabla)v=((u+\dot h)\cdot\nabla)u(y,t).
\]

两项中的 \(\dot h\cdot\nabla u\) 抵消，\(\nabla q=(\nabla p)(y,t)-\ddot h\)。因此

\[
\partial_tv+(v\cdot\nabla)v+\nabla q-\nu\Delta v
=(\partial_tu+(u\cdot\nabla)u+\nabla p-\nu\Delta u)(y,t)=0,
\qquad \nabla\cdot v=0.
\]

又有 \(\nabla v(x,t)=\nabla u(x-h(t),t)\)，空间平移的 Jacobian 为1，故对每个同一物理窗口

\[
\mu_v(I_n):=\int_{I_n}\!\int_{\mathbb R^3}|\nabla v|^2
=\mu_u(I_n).
\]

这是实际函数与实际积分的解析等式，不是把它们替换为自由实数后假设该关系。v 一般不在全空间 L²；它仅是同一物理父历史的坐标表示，不能据此构造第二个有限能量 Leray parent。也未证明任意 h 都属于未恢复的完整 authorized groupoid，尤其不自动涵盖终止时刻奇异的换图。

### 3.3 Ξ 权重的严格比较

由三角不等式和空间平移的双射性，

\[
|M'_n-M_n|\le H_n.
\]

由于尺度均为正，

\[
\Lambda_n=\frac{M_n}{\sqrt{B_n}}=\tau_n^{-1/2}=\Lambda'_n,
\qquad
\Xi_n=\Lambda_nL_n=\frac{M_n^2\ell_n}{\sqrt{\tau_n}},
\]

从而精确得到

\[
\boxed{\frac{\Xi'_n}{\Xi_n}=\left(\frac{M'_n}{M_n}\right)^2\longrightarrow1.}
\]

对充分大的 n，\(\varepsilon_n\le1/2\)，故

\[
\frac14\Xi_n\le\Xi'_n\le\frac94\Xi_n,
\qquad
\frac4{9\Xi_n}\le\frac1{\Xi'_n}\le\frac4{\Xi_n}.
\]

有限个非退化正有限首项不改变可和性，因此

\[
\boxed{\sum_n\Xi_n^{-1}=\infty\iff\sum_n(\Xi'_n)^{-1}=\infty.}
\]

结合已经写出的层析公式，同一合法记录对应下两边的 source-count 层析积分也具有相同的收敛／发散类型。这里没有得到计数下界，没有得到任一侧发散。

**具体充分情形。** 若 \(M_n\to\infty\) 且 \(\sup_nH_n<\infty\)，则前件成立。特别是固定有限 Galilean boost \(h(t)=ct\) 对固定记录族不能仅靠改变最大值就把一个可和倒数族变成发散族。

**数值不变与消费者不变应分开。** 对某个固定窗口，用任意大的常速度 boost 可以任意增大其原始速度最大值；Ξ 未必逐项严格不变。但一个固定 boost 在 \(M_n\to\infty\) 的尾部只产生相对 o(1) 的变化。不能用前一句制造“整个当前消费者不变性失败”的反例；更不能偷偷让 boost 随记录独立选择而不核对统一合法 replay。

## 4. 它没有支付什么

本引理的记录族、端点、中心和尺度绑定是前件。以下仍须由原 AH 机制给出，不能据本引理自动采用或让工具自选：

1. physical collision occurrence 到 pair-provenance source atom 的映射与等价关系；特别是不同时间 occurrence 不是只因 full-root future 等价就自动合并。
2. 合法 replay 是否带着完整物理标签作用；如果重新选择 first-hit／record-max，如何对应新旧窗口及阈值、gap、admissible cone。
3. 与真实 AH 原定义一致的 M、B、L，而非事后自由选择的参数。
4. 是否有 \(H_n/M_n\to0\) 或另一条足以保持消费者的统一估计；该条件没有从“global-regularity-null”一句推出。
5. 去重后可数性、canonical selection、不交／余终和 bounded participation。
6. 最终从真实 NS 动态推出倒数和发散，或给出同父真实 NS 超稀疏实现。

若以后原源已明确使用固定 physical parent gauge 并随记录携带 owner-normalizer，那么上述 raw-norm 换图问题可能已由定义消除，应直接核对并复用，不能另造障碍。若原源证明窗口在 replay 下稳定，再把本引理接上；不能把条件性桥写成已完成的生成定理。

## 5. 本轮验收与停止点

- 证据等级：原源逐项核对 + 上述完整手工解析证明；没有 Lean 证书、没有新的计算实验、没有 source atom 或 PDE 消费者绑定。
- 没有再构造标量账本，没有把径向 NS-127 证书用于此增长目标，没有运行无关 Lean 任务。
- 已刷新 BRK state／contract／frontier，三者 head 均为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。原 scope 仍为 normalized periodic instantaneous fields，不能冒充此处整段同父轨迹的冻结契约。五项根义务未单独认证，没有任何结清或消费者修改。
- XI-NS-GROWTH-01 的成功标准 **尚未达到**。当前主前沿按 v0.3 为 `XI-FIRST-SINGULAR-FRESH-CARRIER-01`：genuine first-singular genealogy 强迫新鲜物理载体，或真实同父 first-singular dense-fan-in 实现。没有新的 first-singular PDE 输入时，遵守 AH107／AH116 的 generic method stop，不继续改良普通 packing，不声称缺失命题已被证伪。
- 下一步：仅在有新的首次奇性 PDE 输入或实际同父构造时继续主增长目标。若要使用本附属引理，先取得对应精确原源，核对固定物理标签／owner-normalizer、实际 source-data cocycle 及窗口选择协变；未付的这些前件不自动成为新的主攻任务。保持既有层析积分消费者，不引入新模板或研究方向。
