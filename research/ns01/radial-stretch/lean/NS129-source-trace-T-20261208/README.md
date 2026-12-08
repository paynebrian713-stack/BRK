# 同源截面迹 T：恢复分支中的精确验收

2026-12-08（Asia/Shanghai）。接手 main `419229c19c6f97e72355acd67f2bed9afcef6ae8`，承接[原 T 候选和失败记录](../NS129-source-trace-20261206/README.md)。本轮在恢复分支新建同一目标，旧工作区及未知写入保持原状。

## 1. 精确数学范围

令实际联合复 Schwartz 函数 \(U:\mathbb R^2\to\mathbb C\) 满足对全部 z 有 \(U_r(0,z)=0\)。定义经典轴商

\[
 Q_{\rm ax}(r,z)=\begin{cases}U_r(r,z)/r,&r\ne0,\\U_{rr}(0,z),&r=0,\end{cases}
 \qquad H_P=U_{rr}+3Q_{\rm ax}+U_{zz}.
\]

目标输出同一实际源的联合光滑性、可测性、\(L^2(r\,dr\,dz)\)、轴向 Fourier 的实际乘积平方可积及 Plancherel 等距，并对**每个 r≥0** 输出

\[
 3\|U_z(r,\cdot)\|_{L^2(dz)}^2
       \le\|H_P\|_{L^2(r\,dr\,dz)}^2,
 \qquad
 \|U_z(r,\cdot)\|_2\le\|H_P\|_2/\sqrt3
                         \le\|H_P\|_2/\sqrt2.
\]

外层仅有实际联合 Schwartz 与零轴导数两个前件，未加入 Gaussian、可分离性、输出范数或 Fourier 接口假设。\(k=2\pi\xi\)，零负频率保留；测度无额外角向2π。[冻结目标](T-target.json)的 term 为2214字节，八导入及目标逐字等同旧只读工作区。

完整 S/O 源重放，R/F 是原先已经明确的所需子结论。内部 R 的实际源 L² 前件由同一谱源可积经 Fubini 支付。旧总除法源只在 r>0 与经典源相等，再按实际径向测度传范数；经典轴值仍为 \(4U_{rr}+U_{zz}\)。详细解析见[原导读](../NS129-source-trace-20261206/math-guide.md)，本轮没有改写这些连续推导。

## 2. 本轮执行及修正

| 修订 | 实际变化与结果 |
| --- | --- |
| v1 | 原62421字节修正候选实际执行；完整日志发现 `MemLp.congr` 不存在，编译未通过，非资源中止 |
| v2 | 改用 `(MeasureTheory.memLp_congr_ae same).2 mh`，保留原几乎处处相等方向；本次编译触及阶段CPU限额，空日志不表示证明通过 |
| v3 | 用 Lean 内建 `as_aux_lemma` 将四个闭合子证明抽成辅助引理，避免重复展开；63392字节，完整 Explore 编译通过 |

唯一 API 修正对照固定 [mathlib Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean#L646)。辅助引理由 Lean 的[实际实现](https://github.com/leanprover/lean4/blob/611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9/src/Lean/Elab/Tactic/AsAuxLemma.lean)生成，并仍须经过后续纯表达式重建与内核检查；没有把辅助命题注册成公理。

v3 的 Formal `lean_5302f32bb2ba456d977da889fc923ed3` 已返回 **verified-lemma / current=true**。候选编译、候选内核复查、证明数据提取、独立环境审查及可信工件内核复查五阶段全部exit0；实际公理依赖恰为 `Classical.choice`、`Quot.sound`、`propext`。回读修订 `cc6a42fda848d6fe2a165e626d679605815bf5cfaff221c0463aab35bb5baf80` 与源码一致，冻结目标digest仍为 `6da9ff2dc5e4357f1b7c2732b1fcb765fb0544f8f677669ea885483e79145896`。

这使原 T 从修正候选推进为明确二维函数范围内的形式子定理。Formal user CPU为77.081255秒；本轮1准备、3 Explore、1 Formal共277.749205秒。五阶段和标准公理不能扩大其数学范围。

## 3. 证据、恢复历史与费用

精确版本、任务、哈希和阶段计量见[verification.json](verification.json)，实际回执见[Formal任务](evidence/T-formal-v3/task.json)和[工件索引](evidence/T-formal-v3/artifact-index.json)。源码和日志由服务端按页导出，再核对每页及整文件SHA-256；二进制仅保留索引哈希。失败源码、错误日志和空日志均保留。准备只证明目标准备，不计作证明。[verify-export.py](verify-export.py)可独立核对导出字节、目标/源码对应与回执元数据，不运行或替代Lean。

新工作区为 `ws_c44fc69d075b45bd84b00343995750c9`，位于 `recovery-20261207-d689c165`。旧 `ws_bedaf9ceea7c405785b0fd680506ab3b` 只读，v4保存效果未知；旧T已测182.633019秒CPU原样保留。新分支费用另计，完整历史CPU仍为null。

当前实际候选策略为命令心跳2000000，阶段CPU/OS限额由服务执行，源码上限65536字节。新旧执行策略分别记录，不将新回执冒充旧部署回执。本轮未改服务、策略、限额或SDK，没有宿主Lean，也没有重置费用。

## 4. 自审与下一项

检查了原目标/导入、同源构造、轴上不同延拓、真实范数前件、每个半径的量词与平方根方向。原数学复算仍为[前轮证据](../NS129-source-trace-20261206/self-audit.md)，本轮的代码组织修订不被描述成重新独立推导或新最优常数。Fourier/FTC/Fubini 的标准来源继续按[原文献范围](../NS129-source-trace-20261206/literature-and-scope.md)标注；未新增完整新颖性检索。

下一项是原真实三维场到联合 Schwartz U、零轴导数及 \(H_P=\Omega_z\) 的实际连接，继而完成原 P02、W 的FTC/对数预算、全类上界和三 minimax 组合。该二维引理不控制 #316 的高读取权、未付符号净额或原 \(P_c/256+C\)，并发 Ξ 及原消费者保留。

原ε/K/η、两独立平方范数、三指定消费者/同记录、静态与固定ε非统一能量、NS-127及Gaussian历史不变。生产scope仍是周期瞬时场，本轮不自动绑定消费者或支付五项根义务。不宣称整篇Lean、NS正则性、sqrt3最优、原创性确认或外部同行评议。
