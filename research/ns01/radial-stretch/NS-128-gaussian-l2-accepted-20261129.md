# Gaussian 依赖恢复与多项式 L² 子引理正式接受

2026-11-29。基准 main a834aca201cac6fa34a3ede5ad79b7519f784b43。用户告知 Gaussian 依赖修复完成；本轮没有重复安装或修改 Mathlib，而是实际重跑原失败命题的目标准备、证明编译与独立形式验收。依据实际返回，GaussianIntegral 与 L2Space 的导入阻塞已解除。不是仅凭 .olean 文件存在作判断。

## 精确接受范围

```lean
∀ n : ℕ, MeasureTheory.MemLp
  (fun z : ℝ => z ^ n * Real.exp (-(z ^ 2)))
  2 MeasureTheory.volume
```

无新增数学假设。数学证明用已有 Gaussian 加权幂可积性，将平方改写为 z^(2n) exp(-2z²)，再用真实 memLp_two_iff_integrable_sq 得出实际函数 L² 归属。定理覆盖所有自然数 n，而非有限样本。该结果是 NS-128 原 Gaussian 轴向目标的基础子引理，不是完整 NS-128 或 NS-129。

## 实际运行链

- workspace：ws_d7dab86c04534203b525e9f09d5be1db。
- prepare：lean_5a91f8cbd81b42a6a63784d66a52cbf7，goal-prepared；包括 frozen-base-build 的六阶段全部 exit_code=0。原 lean_3fb398508a1541728d5fc3ef4c5655ae 与 lean_7edcf4022d974e2dba252d38f059a15d 的失败记录保留，不改写为成功。
- 首份 proof revision fa08e1508ac2fa83ef60a8377385d3b01e235b1c4b2422fc08a3cd3e41473c20；explore lean_69b937be50d544899c7ee4cb46b3b5aa 因 positivity 不能处理 -1<s 的目标失败。不是依赖错误或数学反例。
- 修订为显式使用自然数转实数非负性，命题未变。revision ac1bfda4a6f3eceebbe93c64e5e8594f485ee24dcfed792d9b8fa202704d7b69；explore lean_dcdb4734caec4415a6faa3b7642e3c7c，exploration-compiled。该步本身不是证书。
- formal：lean_c58dd4411f1f4c7fb3467a45d6803dd2；attempt_d6ace7f166dc437db689b1fd2874dc42；实际回读 verified-lemma/current=true，acceptance_committed=true，debt_settlement=false。
- 五个正式阶段 candidate-build、candidate-kernel-recheck、candidate-data-extract-untrusted、independent-environment-audit、trusted-artifact-kernel-recheck 均 exit_code=0。日志有 tactic linter 提示；未以 stdout 的提示文字替代实际内核裁定。

实际公理依赖：Classical.choice、Quot.sound、propext。没有 sorryAx 或额外自定义数学公理。checked_statement 为 BRKWorkspace.target；本轮回读 FrozenBase.lean 及此前内核冻结目标的定义，确认展开恰为上面的全称 MemLp 命题，而非假设式标量替代。

## 可复核源码与指纹

已通过 read_lean_artifact 回读并 base64 解码 [FrozenBase.lean](evidence/gaussian-l2-20261129/FrozenBase.lean)、[Candidate.lean](evidence/gaussian-l2-20261129/Candidate.lean)、Statements.lean，以及四份实际构建/重放/审计日志；每份完整字节 SHA-256 与服务端工件哈希重新比较一致。公开只保存两个必要 Lean 源及下列指纹，不批量上传宿主路径、运行目录或完整大审计文件。

- FrozenBase.lean：0c7bc115c0384a6c4207204865dff40e3a33a9f6f628f7f2eb00e413a433ffce。
- Candidate.lean：0efb141c90b0b6bbbd73d9eee06aa50150189ef42a992829574874fec1ca41e6。
- Statements.lean：8d160491dac3602cb53a46453d9554869e7b82b504833cd7334fcdc29623645b。
- candidate-build.log：23fd58cf581564e7fa2b691766419b8120e649eadde1ba8ae81f9375c4b11025。
- candidate-kernel-recheck.log：c0413d922d71625f4235f08c7186a5ab4b2dc46d0a3396c4dcd8dd64b450c399。
- independent-environment-audit.log：4a6d4012ddc520f1baf0fc53a5d7e610f3e7ad9f95b374890caed8d7890a74dc。
- trusted-artifact-kernel-recheck.log：9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38。
- audit artifact SHA-256（由正式回执提供，未下载完整约4.9MB文件）：b6163e775f3cb93fc0f2d081fb679c5649e85cd9a5e5951679f263aba4f4e8fd。
- acceptance evidence identity：1458aae6238004192a6301bfcd0db432ee6cb1ff3db398ded7aaf3bd57e8970d。
- target digest：f6349aa64dfd2595e5a0dd386cbbf6c973cf6ac2169f39b4b69d53c85104b1f1。
- verifier fingerprint：34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b。
- Lean 4.36.0；Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。

formal 实测 wall=64.563s、user CPU=17.5s；只反映该次正式运行，不是全部研发成本。当前导入依赖被信任；检查器重放候选和冻结模块，不是从头重验全部 Mathlib。完整 proof dependency graph 未在摘要响应中返回，未称依赖最小化。

## 未完成义务与下一有限目标

本轮 state/contract/frontier 仍一致于 NS_INTERACTION_DEV_V01 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；正式接受范围仅为新独立数学命题，没有替换现有消费者、根债务或预算。生产域仍是归一化周期光滑瞬时场，论文为整空间静态对象，不作自动跨域绑定。

已解除的是上述两个明确导入模块在实际隔离工作区中的构建阻塞，不表示所有 Mathlib 导入均已安装。NS-127 五径向证书边界不变。NS-128 的具体 m=3√(π/2)、轴向缩放、实际包络/调和场，NS-129 完整五项残差及两个独立范数仍需各自正式认证；P01–P08 全论文、同行审阅、原创性、NS 和 Ξ 根义务均未由本子引理完成。

下一有限任务：在同一工具链上冻结并验收 Gaussian 平方矩 m 的精确值及正性，再处理实际缩放/包络；不能把本 MemLp 证书记作完整128/129。并发 Ξ 主轨以当前 STATUS 为准，本轮保留已读 v0.18，未推进或改写其动力学结论。

并发整合：提交期间 main 更新至1619d96142e9205b4256c6050ab0d761d4eae24e（Ξ v0.19）。已读取新增符号审计与交接改动，保留其全部内容；本轮不改写该主轨。
