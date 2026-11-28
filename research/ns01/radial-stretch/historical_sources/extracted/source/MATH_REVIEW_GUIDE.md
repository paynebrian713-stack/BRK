# 数学会话审核与本地复现指南

先读结果包中的 RELEASE_TEST_REPORT.md 和 MATHEMATICAL_EVIDENCE.json，再按需要追溯解析文档、冻结 Lean 源和实际日志。不要仅凭通过数量判断数学覆盖范围。

## 本地统一复现

已安装固定依赖的项目目录中运行：

```powershell
python -m review.accept --out artifacts/new-review-run
python -m review.report --results artifacts/new-review-run
python -m review.package --results artifacts/new-review-run --out BRK-review.zip
python -m review.package --verify BRK-review.zip
```

输出目录和 ZIP 文件必须尚不存在。入口构造独立账本，不读取生产账本。可显式加 --guard-ledger data/brk.sqlite3 对现有账本作只读逻辑摘要保护。--unit-results 仅接受源码指纹与日志哈希匹配的已完成测试，用于同一修复流程的分阶段验收；普通完整复现无需该参数。

Python 3.11+，本次实际环境为 Windows；先在独立环境安装 requirements-mcp-lock.txt 和 requirements-intuition.txt。数学核心本身只依赖标准库，但服务和符号案例有额外依赖。机器上须已有 Lean 4.36.0 与 analysis_case/lake-manifest.json 指定的 mathlib；审核脚本不自动联网安装它们。

首次准备 mathlib 时，在 analysis_case 目录按其 README 的固定 lake update 和定向 cache get 步骤准备 Occupation/积分及 tactic 依赖。归档不含 .lake、Lean 二进制、账户密钥、隧道配置或生产数据库；首次准备依赖可能需要网络。未在其他系统重新实测前，不声明跨平台验收。

隔离 NS 账本只导入一份冻结快照和未核验历史说明 #13，再按顺序重新产生本次 #14—20。编号仅为离线依赖兼容，不赋予外部证据权限。周期分流使用另一份隔离账本；所有 NS 候选结束后，核心 verified_results 仍应为空。

## 建议给数学审核会话的任务

请审核当前冻结范围，而不是证明完整 NS。按“接受范围明确／需补证明／发现错误”逐项回复，并给出公式、假设、文件和证据位置：

1. 有限逻辑结清是否被错误外推到连续 PDE；预算与上下文变化是否仍隔离。
2. 径向 Green 核是否使用正确的 L2(r dr) 源测度；Q_R<=24 M_R 的假设、常数与零频处理是否完整。
3. 固定低频与移动频带是否混淆；B_R 的 L1 时间预算是否被误用成 B_R^2 的预算。
4. 实际带符号 T、乘积 Q、包络 M 的关系是否仅被当作单向充分控制；投影碰撞是否只否定精确恢复。
5. 全空间压力的 Poisson 源、Newton 表示、混合导数、边界通量及反向配对是否正确；Stokes 与 NS 一阶数据是否分清。
6. 一般旋流势 chi 的压力重写与 Tonelli 质量界是否成立；该低阶质量是否尚不足以支付非局部 R_chi。
7. 纯旋流二阶生成 Q''(0)>0 的函数空间、积分求导、局部存在与 Taylor 假设是否披露充分；它是否只否定无源齐次 Q 传播，而非原联合消费者。
8. Lean 实际证明的子引理是否被夸大；数值收敛是否被误称严格区间验证；原消费者绑定及剩余支付是否仍开放。

本次源码作者/执行器没有独立性优势。数学 AI 会话的复核是模型意见，不自动成为人类专家认证或 Lean 证书。请不要用审核意见直接修改冻结消费者或把候选标记为结清。
