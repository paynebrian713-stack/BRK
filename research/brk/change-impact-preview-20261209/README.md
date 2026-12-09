# BRK 只读变更影响预览 v0.1

发布前修订 v0.1.1：数值解析边界已补强，最终36项测试及17次CLI通过；初次35项记录原样保留。见 [修订验收](PARSER-HARDENING.md)。

2026-12-09。接续债务取消、维护、更新成本设计审核。**本交付是可实际运行的离线预览器，不是新证明内核、权限执行器或已部署的 MCP 接口。**

它回答：在给定的输入快照、已列依赖和显式用途说明下，哪些目标／用途／信任条件改变了，继续探索、引用旧记录、改变消费者或宣称当前验收分别缺什么依据。历史验收记录保持原样。

本次仅 BRK 工程；数学消费者、NS／BL 研究方向和契约不变。源码、控制案例、历史输入及实际结果均可在本目录复跑。新命令不需要模型 API、数据库、联网或 Lean。

## 使用

Python 3.9 或以上，仅标准库。在仓库根目录：

```bash
python research/brk/change-impact-preview-20261209/preview.py --case cases/02-real-S-to-joint-old-evidence.json --format markdown
python research/brk/change-impact-preview-20261209/preview.py --case cases/03-real-joint-own-evidence.json
python research/brk/change-impact-preview-20261209/preview.py --case cases/01-archival-conditional-target.json --context cases/later-context.json
python research/brk/change-impact-preview-20261209/test_preview.py
python research/brk/change-impact-preview-20261209/verify_package.py
```

默认 `--root` 为脚本所在目录。显式 `--root` 可读取另一份同格式的独立输入包；`--case`、`--context` 路径必须位于该 root 下。CLI 只读输入并输出 stdout；需要保存时，由调用者将 stdout 重定向到输入包外的新文件。它不执行所列动作，也不把 `suggested_route` 当作授权回执。

例如，旧 S 用于联合目标的实际输出见 [Markdown 预览](results/old-evidence.md)。初次实际验收见 [REPORT.md](REPORT.md)，发布前修订及最终验收见 [PARSER-HARDENING.md](PARSER-HARDENING.md)。

## 第一个真实变化

固定公开输入基准为 `cd5eb79f0d3fb1650bd34bfb7757c2ed512d7edd`，BL 对照另固定开放候选 `4d4e417196aae39597b35f2e4b98045c7b0d0f7e`。逐件 Git blob 和 SHA-256 已核对，来源见 [source-manifest.json](source-manifest.json)。

- 旧 S 目标证明实际径向输入的函数空间归属；新联合目标还组合背景输入与完整记录反射。二者的真实 `lean_goal` 目标直接取自既有公开工件。
- 用旧 S 的历史记录支持新联合目标时，程序报告目标不同、需要桥接或新证明；这不证明蕴含关系不存在，也不否定联合目标。
- 改用新联合目标自己的历史回执时，程序确认**给定映射中的目标相同**，保留归档 `verified-lemma/current=true`，而 `current_now` 仍为 `null`。
- 目标与回执的关联来自固定的原审计及本次手工适配；本工具没有重新提取 proof DAG 或重放 kernel。故输出用语为 `declared-evidence-target`，不把输入对应关系包装成新数学证书。

这些是已知历史变化的回顾检查，不是未知结果预测或独立盲评。新联合证书当时已真实通过；本次只复用其公开记录。

## 输出与权限边界

输出分别包含：

1. 输入依据与实际读取字节摘要；
2. 历史记录、目标差异、用途维度变化及未覆盖依赖；
3. 当前信任是否仍须刷新；
4. 各动作的建议路由、剩余条件及成本记录。

`EXECUTE/PROBE/DECIDE/BLOCK` 沿用原分流器的**动作级语义**。本预览中它们全部为建议，`permission_granted=false`、`formal_acceptance_granted=false`、`debt_settlement=false`。实际保存、执行和认证仍应走既有入口，并在提交时核对当前版本、精确授权、资源和证据。

已声明的授权必须绑定具体动作、目标、拟议用途、head 与授权版本，才避免重复提出 DECIDE；这仍只是对输入中授权描述的比较，不验证现实身份或签发权限。

## 有意保留的未知

- 依赖范围是调用者声明的覆盖，不是完整、最小化或自动提取的证明图。未发现影响只指所列对象；未列内容仍为未知。
- 不自动理解自然语言中的数学蕴含、同义改写、父历史相同、概率耦合或有符号抵消。NS／BL 用途注释经过人工定向绑定，并保持“解析、未形式验收”的级别。
- `bridges` 中的 `checked=true`、`actor=human` 等自述不产生验收。需要另取有依据的桥接与应用检查。
- 数学前件进入原样保存的冻结目标；完整条件定理不会因为带假设而被判作无效。
- 成本项分别保留 `measured/estimated/upper_bound/unknown` 及单位；上界在这里是输入的界和依据，本预览不证明它。实际费用未知不抹去上界，也不写成零。
- `continuous-research` 的有效累计上限 `null` 表示不封顶；其他语境的 `null` 不作此解释。旧累计封顶不会被重新启用；这里也没有执行预算预留。
- 所有当前证书状态都须从服务重新取得。本轮 state／contract／frontier 实际刷新均返回 `Session terminated`，见 [读取记录](results/live-refresh-attempt.json)；不能把 12 月 2 日记录当作 12 月 9 日在线验收。

## 复用与新增的范围

输入复用原证书、目标与审计。目标比较沿用原 NS129 审计对解析后完整目标的精确比较；字节 SHA-256 与 JSON canonical 约定沿用原实现。原四态分流器、独立 Formal、连续研究政策和权限检查不修改。程序没有导入或运行保存在 `sources/` 中的脚本。

新增的是用途／依赖变化的可解释报告，以及同一次变化对不同动作的分别提示。固定 `lean_goal` 只是本首轮支持的原生目标；解析结果通过精确引文与显式用途适配。这个局部输入格式不是新的全项目强制 schema。

首轮未证明比同证据直接检查更省人工或新增数学错误检出率。案例中目标是否相同与既有精确比较全部一致；其余多数是已知负例。下一步应由研究会话带来一个真实用途变更，用相同证据比较直接检查和预览的遗漏、错误拒绝、重验及注意力成本。具体语义不清时继续返回未知。
