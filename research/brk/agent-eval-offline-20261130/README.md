# BRK 离线评测发布审计 v0.1

按 [PR #129](https://github.com/paynebrian713-stack/BRK/pull/129) 实现的有限离线入口，连接真实原生评分、保存、导出和审计汇总。输入／规则／强基线已在新实验前冻结：[6963e18c](https://github.com/paynebrian713-stack/BRK/commit/6963e18c1a9d3fb3cc0908bdc4f96e9d97501489) 的 [freeze.json](freeze.json)。该文件保持原样。

本工具运行确定性 Retail 工具轨迹。非空 NL 断言使用明确标记的通过桩，只验传播路径，不评估真实模型能力。原生 `Results`、总分和提交 JSON 保留；补证／沿用／重评／重跑建议与派生统计另存。**这不是生产上线批准，也不是 Lean 或完整 NS 证书。** 结果、对照和限制见 [REPORT.md](REPORT.md)。

## 一条离线复跑命令

支持 Linux、Python 3.12 和 Docker。先取得本目录及固定源码环境。首次准备允许下载公开代码与锁定依赖，完全不需要模型 API Key：

```bash
bash prepare.sh /tmp/brk-audit-env
```

准备完成后，实际离线实验只需一条命令；结果目录必须为空：

```bash
bash reproduce.sh /tmp/brk-audit-env/tau2 /tmp/brk-audit-run-001
```

脚本在 `--network none`、无 capabilities、非 root、只读源码、2 CPU／8 GiB／1200 秒限制的容器中执行。模型凭据不传入；Python 还会拒绝 socket 和模型入口调用。环境安装与实验执行分开，执行阶段不访问网络。脚本将镜像标签解析成不可变镜像 ID，并保留环境记录和完整 stdout／stderr。输出目录非空时拒绝覆盖。

`prepare.sh` 使用 τ²-Bench **v2.0.0／989d3285…** 的干净 checkout、原 `uv.lock` 和 `uv==0.9.10`；只装核心及 dev 依赖。#580 组件以固定文件字节随目录提供，见 [来源声明](NOTICE.md)。本目录不需要 BRK 私有账本、服务凭据或 Lean SDK。重建 Dockerfile 时系统包可能变化，实际镜像 ID、Python 与包版本会写入结果；不承诺不同机器的字节一致或耗时一致。

## 实际执行路径

1. 校验 Git 提交、干净源码、锁文件及固定文件摘要。
2. 用原生 resolver 获取 `text-v1` 官方 frame，选择英语 Retail **17、64、105**，trial 0；保留官方 **900** 分母和请求范围 **3** 分母。
3. 用原生工具生成受控轨迹，分别调用原生评分器与仅替换 #580 环境评分器的版本。作用域内设置方法名兼容别名，退出即撤回。
4. 原生 `Results.save` 写真实运行元数据和消息，随后 `read_task_trials`、`export_submission` 和 `load_submission` 完成导出／回读。
5. 独立严格重放参考及候选，核对两种 DB 哈希。64 仅允许冻结的 `64_6` 修复；须证明合法参考无写入失败且目标不变。105 的无效目标不准入为证据。
6. `audit_release` 调用既有 [migration.py](migration.py)，输出逐项证据和派生 trial；复用原生聚合器生成官方覆盖、请求范围统计及明确的通过数。

`native`、`component580`、简单缺证 guard、使用同一证据的直接合取强基线、BRK 五组在同一冻结清单上比较。直接合取强基线不调用迁移核心；共享原生模型、事实提取和聚合方式。这是公平的同证据功能对照，不是独立科学复现。

## 输出与审计边界

| 文件 | 内容 |
| --- | --- |
| `native/en-retail/results.json`、`component580/en-retail/results.json` | 两组真实保存的原生评分、上下文及轨迹，含原始 `1.0` |
| 各组 `native-submission.json` | 实际原生导出及可重算汇总，按原样保留 |
| 各组 `release-audit.json` | 最新审计视图，含作用域、运行身份、证据依赖、原始／派生 trial、未解决原因和既有判定器的操作决定 |
| 各组 `audit-history/<identity>.json` | 不可变审计收据；后续审计另写新文件，不用最新投影抹掉旧结果 |
| `controls/observations.json`、`report.json` | 正负对照、版本、实际成本、无网络及模型调用计数、强基线比较 |

通过数沿用原生 `is_successful` 的 `1e-6` 容差，且只计 `SCORED`；不把 `scored_trials` 当通过数。必需项的有效 false 优先判失败，缺证是 `UNSCORED/None`；基础设施错误保持 `ERROR`。非空契约和事实准入由适配层负责，可选诊断不参与必需项合取。不能把缺证变成有效 0，也不把旧数字抹掉。

每次新生成的运行有独立 `execution_id`；来源、运行、任务、条件、轨迹及证据依赖共同约束复用。归档中同一次运行的证据丢失／恢复可只更新受影响项；不同运行即使内容相同也不复用。旧回执须与重新验证的事实相容，伪造旧 `pass` 不能覆盖新的 false。摘要提供引用身份，不独立证明第三方业务事实。

原生完整发布打包已经拒绝不完整的 900 次矩阵。本试验验证了真实导出和三题请求范围统计，**没有完成完整排行榜发布成功路径**。审计视图标明自身规则，不能冒充未经修改的原生提交；原生 `submit validate --results` 也不能代替新审计规则的验收。

## 单独审计现有记录

有限库入口为 `release_audit.audit_release(saved_root, frame_path, policy_path, previous=...)`；命令入口为 `audit_cli.py --source ... --saved-root ... --previous ...`，在上述相同离线容器环境内运行。只接收冻结的实验策略和受支持的英语 Retail 数据；不接收外部自报“已验证”的证明，不增加 MCP 接口，不修改线上 BRK 或数学债务。

本轮的所有重放仍会核验事实；`reuse` 标签并不等于已节省重放时间。若同证据强基线取得相同决定且节省未证实，按冻结停止条件保留回归案例，停止扩建通用框架。EvalScope、退款业务证据、全量真实模型评测及生产使用不在本轮范围。
