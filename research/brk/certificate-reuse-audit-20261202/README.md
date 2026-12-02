# NS129 证书复用审计

2026-12-02，Asia/Shanghai。本次核对 [NS-129 原实际输入](../../ns01/radial-stretch/NS-129-actual-inputs-accepted-20261201.md) 的 B、S 两份证书，验收仓库目标、源码修订、在线冻结对象和真实工件能否相互追溯。数据固定于 `a045098843ddf4d0faf22b6c45a1f694cd46db68`，其直接依赖固定于原 provenance 的 `cb92cbcc28480c622fe87a62a068f0ff0005e5b6`。

**结论：两份原命题的证据复用链在本次读取时通过；原输入与完整记录反射定理的联合 Lean 组合仍未由这两份证书覆盖。** 本轮执行导出复核、实际符号复算和受控负例，没有新跑 Lean，没有新数学证书或根债结清。

## 实际运行结果

| 检查 | 实际结果 |
| --- | --- |
| 固定文件取证 | 47 个文件的 Git blob 与适用 SHA-256 全部一致；另取得本次 main 的 STATUS 作为错版本负例输入 |
| 原有 verify-export.py，带原版本 prior-repo | 143 项通过，exit 0 |
| 在线目标与修订 | B、S 的 kind、imports、term、workspace、revision 和接受身份逐项一致 |
| 在线工件 | 两份 Candidate、两份 FrozenBase、十份阶段日志，共 14 份实际字节／摘要吻合 |
| 本轮复用核对脚本 | 含在线快照时 92 项通过；不含快照的离线模式 38 项通过 |
| 原有 SymPy 程序重新执行 | 24 项符号检查通过；不是只读取旧的 passed 字段 |
| 原始输入不变 | 原证明包及 prior 快照复核前后字节一致 |
| 新 Lean 执行／模型 API 调用 | 0／0 |

不同检查之间有重叠，不相加作为独立证据数量。脚本最终使用既有独立环境 Python 3.11.0、SymPy 1.14.0、mpmath 1.3.0。含快照运行的本地墙钟 2.321 秒，离线运行 2.322 秒；两模式同时执行，此数值仅覆盖本地脚本，不包含网络取证、原 Lean 任务或人工审查，CPU 用量保持 null。详见 [RESULTS.json](RESULTS.json)。

### 四个负例

均只修改本地副本，调用原有导出检查器；它们是已知构造的完整性／版本对照，不是新数学反例。

| 副本改动 | 原有检查实际拒绝原因 |
| --- | --- |
| S 候选源码末尾追加注释 | S exact generated source |
| S 目标的径向密度由 r 改为 r² | S exact frozen term |
| 用 S 的 current=true 回执替换 B 回执 | B exact generated source |
| 将 prior 的 STATUS 换成本次真实 main 版本 | prior bytes STATUS.md |

即使另一份回执 current=true，也必须与本次命题、源码和冻结身份对应。以上四个拒绝由既有直接检查器同样完成，不能作为 BRK 相对强基线的新增检出收益。STATUS 对照只验证 prior 输入是否等于其固定 provenance 版本；状态文档更新不会因此使原 Lean 证书失效，也不构成要求数学任务重跑的依据。

## 两份证书究竟证明什么

| 分件 | 实际前件与函数 | 实际覆盖 |
| --- | --- | --- |
| B | 光滑偶 rho、内区为 1／外区为 0；原 q=Re exp((s+iz)²)、sin² 角平均 Y、y=rho Y；br=rU，bz=2y+r∂ry | br、bz 属于原 radial.prod Lebesgue 的 L²，且其平方和可积 |
| S | 原 C¹ chi/Hyp、a=1/4、b=1/2、0<d≤a、ell=d⁻⁴，任意实 gamma、sigma；原 f、g、A、B 与实际导数 J、jr、jz | 五项 L²、Gamma 的 L∞、所有固定半径切片的 L1，以及原逐点环量上界 |

精确全称量词、截断条件、定义及导入以固定版本的 [B/target.json](https://github.com/paynebrian713-stack/BRK/blob/a045098843ddf4d0faf22b6c45a1f694cd46db68/research/ns01/radial-stretch/lean/NS129-actual-inputs-20261201/B/target.json) 和 [S/target.json](https://github.com/paynebrian713-stack/BRK/blob/a045098843ddf4d0faf22b6c45a1f694cd46db68/research/ns01/radial-stretch/lean/NS129-actual-inputs-20261201/S/target.json) 为准。Python 比较使用解析后的对象，忽略 JSON 对象键的排列，保留目标正文和导入列表的精确对应。

本次实际回读：

- B：`lean_c90a26e881494f23bb86bdf42fa427c6`，workspace `ws_299bd6d31a6f42c8ba8465107df3d8fb`。
- S：`lean_d1b8dee41120423aae4949a5c2b0e0b0`，workspace `ws_66635fd048cb4ba98b93b9d4754a7988`。

两者均为 verified-lemma/current=true；实际公理是 Classical.choice、Quot.sound、propext，consumer_binding=not-established、debt_settlement=false。修订、目标／源码摘要、接受身份和工件索引见 [LIVE_EVIDENCE.json](LIVE_EVIDENCE.json)。

本轮重新读取了工作区目标、不可变源码、耐久 attempt 列表以及上述 14 个真实工件。没有下载并重建完整证明 DAG 或重新进行 kernel 验收；在此范围内，复用身份通过不等于消费者已绑定。固定 d 的有限性也不等于能量对全部 d 一致有界。

## 可复跑入口

[replay.py](replay.py) 包装原有 verify-export.py、运行原 SymPy 程序，并在独立副本中生成四个负例。它不执行 Lean、访问模型 API、操作生产服务或写回原证明包；输出目录必须在输入目录外且尚不存在。

下面的 PowerShell 命令从公开仓库准备固定版本，复跑不含在线快照的离线模式。数据来源与本轮经 GitHub 工具逐文件核验的版本相同。

```powershell
git clone https://github.com/paynebrian713-stack/BRK.git BRK-review
git -C BRK-review archive --format=tar --output=../brk-current.tar a045098843ddf4d0faf22b6c45a1f694cd46db68
git -C BRK-review archive --format=tar --output=../brk-prior.tar cb92cbcc28480c622fe87a62a068f0ff0005e5b6
py -3.11 -m tarfile -e brk-current.tar brk-current
py -3.11 -m tarfile -e brk-prior.tar brk-prior
py -3.11 -m venv brk-audit-venv
& ./brk-audit-venv/Scripts/python.exe -m pip install sympy==1.14.0 mpmath==1.3.0
& ./brk-audit-venv/Scripts/python.exe BRK-review/research/brk/certificate-reuse-audit-20261202/replay.py --repo brk-current --prior-repo brk-prior --output brk-reuse-result
```

可选 `--online-dir` 接受实际工具回读的目录：每个 B/S 子目录包含 task.json、workspace.json、revision.json、attempts.json，以及 artifacts 下的 Candidate.lean、FrozenBase.lean 和五份阶段日志。本轮此模式已经执行。新会话通过 get_lean_task、get_lean_workspace、get_lean_revision、get_lean_attempts、read_lean_artifact 取得这些输入，再运行核对即可。

**保存的快照只能复算保存时的对应关系。** 再次依赖证书时仍须通过 BRK 实际刷新 current、head 和策略；离线脚本不会发现之后的撤销，也不能签发证书。本轮没有执行真实撤销或并发提交测试。

## 失败保留与下一项

[HISTORY.json](HISTORY.json) 保留首轮核对脚本把精简导出误当完整任务响应的字段错误，以及默认 Python 3.9 缺少 SymPy 的实际失败。随后按实际导出 schema 核对 candidate／接受身份，并从耐久列表追溯当前 attempt；使用既有 Python 3.11 环境完成复算。未修改原源码、目标、导出回执或生产验证策略。

原数学报告的下一项仍是：**在同一冻结目标中，实际组合原输入归属与完整记录反射定理。** 之后还需分别绑定三维场类、原记录像、定量预算及正分母、近饱和实例化和大平移极限。这些内容未由本轮字节复核、SymPy 或现有 B/S 两份目标证明。

本轮不认领 Ξ 的新推导、不改变消费者或历史裁剪，不扩充插件接口。数学组合可继续使用现有工作区；如实际出现依赖导入、源码大小或验收阶段阻塞，以真实 task/attempt/日志为依据交回工程处理，不把潜在限制提前记为已经发生的故障。
