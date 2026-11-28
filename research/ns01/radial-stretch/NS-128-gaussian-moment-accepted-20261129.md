# Gaussian 平方矩及正性的当前形式证书

2026-11-29。本轮恢复原工作区 ws_e35786f807c446a49af261908051724f；原 prepare lean_2dd2ed2035954ad08f82855b572e7dd2 已由操作者补额后完成 goal-prepared，没有新建替代命题。接续[此前预算阻塞记录](NS-128-gaussian-moment-budget-blocked-20261129.md)，该记录保留为历史现场。

## 精确接受范围

令 H(z)=(2−4z²)exp(−z²)，本轮接受整实轴 Lebesgue 积分的两个实际结论：
```lean
(∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
  = 3 * Real.sqrt (Real.pi / 2) ∧
0 < (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
```
这是原 NS-128 中 m 的精确积分及正性，无新增数学前件。证明使用 P=(z−4z³)exp(−2z²) 的真实导数、P和P′可积、整轴导数积分为零及基础Gaussian积分。没有用符号数值作为形式证据，也没有把积分等式当作假设。

## 实际运行与源码

最终 revision：9a7b91ed21a53c88d5fbb75559c9f5b97609d978a751635bcf9daf80cc944518。
explore：lean_8abef101a3da407ba94d2ded0f453160，exploration-compiled。
formal：lean_f338474ee9d24c09a6760b466912b4d2；attempt：attempt_0333c96a8837443486cde96e4176f249。
实际回读 verified-lemma/current=true，acceptance_committed=true，debt_settlement=false。五个 formal 阶段均 exit_code=0，日志有多项 unused tactic/simp 提示，未修改已接受源码来追求无警告。

失败过程保留：前两份修订因本会话源码截取/缩进处理错误，编译失败；第三份完整候选未展开函数上的逐点运算，第四份仍有相应等式及无进展simp错误。读取实际日志后，第五份显式处理函数外延与逐点运算，成功编译并正式接受。失败 explore task 依次为 lean_281784989e594e489267966d8efd25a8、lean_17386c8dd88c471d83841f57add2d981、lean_57429cf36a1748e7bb0789cb672b91a3、lean_1aacec6341584f69a902b096d6806a95。这些是实现错误，不是数学反例；未隐去失败成本。

已通过 read_lean_artifact 回读、解码并完整字节核对[冻结目标](evidence/gaussian-moment-accepted-20261129/FrozenBase.lean)、[实际候选源](evidence/gaussian-moment-accepted-20261129/Candidate.lean)及两份内核重放日志。checked_statement 为 BRKWorkspace.target，其定义已回读为以上实际积分合取命题。

- Candidate.lean SHA-256：06d1a47d4aacd4b0c20c48f0ed67ae9df9a2adc966ca5f1337ed2c4dfc193ec1。
- FrozenBase.lean SHA-256：c86b57ed05cf3b218c708ea495f4f7ccd89b468c33ae78c89aa852967343cc6e。
- candidate-kernel-recheck.log：c0413d922d71625f4235f08c7186a5ab4b2dc46d0a3396c4dcd8dd64b450c399。
- trusted-artifact-kernel-recheck.log：9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38。
- acceptance evidence identity：b4c31aace5714a37ad047537955129a0e9e611073673c1956b994a0c2254511d。
- audit SHA-256（回执提供，未下载完整审计文件）：5ace3dc477df8a70ae609c3cd96af275559b2a43706e59bc46bac47600c62a9b。
- verifier fingerprint：79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5。
- 实际公理：Classical.choice、Quot.sound、propext；无 sorryAx 或新增自定义数学公理。
- Lean4.36.0；Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。
- formal实测 wall=61.64100000000326s、user CPU=17.453125s；不是总研发成本，未从头重验全部Mathlib。

## 执行补额与证据版本

实际预算回读含 operator_execution_grant，grant_id=f9f6471f1300dc01f6f7be4f37b05e06d3d9f62fceef2beda9f7cb75e91d913a；同一批次尝试上限从12增加到24，累计原使用量保留。操作者只恢复原未运行prepare；本会话未改预算配置、未更换research或绕过额度。

核验器指纹已由34b441bb…变为79db2a2c…。本轮实际回读前一多项式MemLp证书 lean_c58dd4411f1f4c7fb3467a45d6803dd2 显示 historical-verified-lemma/current=false；保留原成功事实，不能再将它称为本指纹下当前证书。NS-127旧证书也不因本轮平方矩成功而自动变成当前，后续复用时须逐项刷新。本平方矩证明直接调用已安装Mathlib重证所需可积性，不依赖旧task ID。

## 范围与下一目标

state/contract/frontier 仍同 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，五根未单独认证；生产周期瞬时场域、消费者和预算映射未改。此为独立数学子命题的形式接受，非完整NS-128/129、P03调和场、全论文、同行审阅、原创性或NS/Ξ债务结算。

下一有限目标：实际 Gaussian 轴向缩放及其平方范数公式（ℓ>0 的真实换元），并列明若需当前MemLp输入则在现行指纹下复核。保留当前 Ξ 主轨，提交时读取最新 STATUS 后只追加本项交接。
