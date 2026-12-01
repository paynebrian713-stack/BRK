# BRK 独立 SDK 重建演练：实际验收报告

**裁定：同一宿主上的独立 SDK/venv/容器存储重建及三项正式对照通过。生产版本、服务和原证据保留。** 不把它扩展为全新机器恢复或新的 NS 结论。

原材料、命题、源码、版本和停止条件先由 [PLAN.md](PLAN.md)、[freeze.json](freeze.json) 冻结于 main `11947e0fd150c0b0fdf8e9491afd8fef869406a6`。容器启动调查发生后，[后端更正](IMAGE-BACKEND-CORRECTION.md)及 [image-backend.json](image-backend.json)在任何新 Lean 证明运行前冻结于 `77ac953d6770c1c9750cae7122f3b401f6db53b4`。完整机器可读观测见 [RESULTS.json](RESULTS.json)。

## 1. 实际重建范围

| 项目 | 输入及实测结果 |
| --- | --- |
| Lean | 校验固定安装包后重新解包；4.36.0，commit 611c117b…；lean、leanchecker、lake 摘要已记录 |
| mathlib | 从官方仓库取得 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；锁文件未改变；按原八项导入取得 3,099 个依赖缓存，未运行 lake update |
| Python | 系统 Python 3.12.3 创建新 venv；新 wheelhouse 从 PyPI 下载；35 项实际部署版本逐项相同，随后从 wheelhouse 安装；无旧 site-packages 路径 |
| 容器 | 新 socket、Docker data/exec root、独立 containerd socket/root/state；初始镜像列表为空；只加载原归档，镜像身份保持 0ed2e409… |
| 证明上下文 | 归档中同一工作区的 frozen context，四文件按原 pin 摘要恢复；原回执不改写；候选及最终可信产物重新过完整五个验收阶段 |
| 生产屏蔽 | bootstrap 中原 data/src/sdk/venv 不可访问；Formal 中原 data/src/venv 屏蔽，规范 SDK 路径只读绑定新 SDK |
| 容器实际探针 | 子进程直接读取新 SDK 标记并校验摘要；非 root、禁网、不可 fork、允许线程、SDK/冻结依赖只读、测量文件不可写均通过 |

新 SDK 安装及依赖获取墙钟 **185.716 秒**。这是联网取得固定材料的重建；候选证明阶段仍禁止网络。使用缓存不等于从源码编译整个 mathlib。实验目录实测约 **7.11 GiB**，含保留的失败启动存储；低于计划 16 GiB。

## 2. 三项真实正式验收

复用真实 NS 径向积分/L² 工作区 `ws_6392368190f34ca78cdd2d18175744ed`，原修订 `c18b9d4e…`，原生产回执 `lean_84c6c7bd5e79457e86e42b19c6c34c12`。没有换成演示命题或增加积分公式假设。

| 对照 | 实际任务 | 状态 | 验收墙钟 | 已完成阶段 user CPU |
| --- | --- | --- | ---: | ---: |
| 新环境原证明 | lean_fa2d3d153aa94d108ebad59d0163e1cf | verified-lemma / current=true；5 阶段 exit 0 | 66.654s | 34.183s |
| 移除 GaussianIntegral.olean | lean_c41434259cfb4e1cb34b71e9561cb921 | unverified / current=false；candidate-build exit 1 | 3.912s | 0.407s |
| 原字节恢复后重验 | lean_6a23faa7f51f444d85e6ca6d3fd59ff3 | verified-lemma / current=true；5 阶段 exit 0 | 66.121s | 34.403s |

负例将文件移至 SDK 和容器挂载范围之外，实际编译报告指定 GaussianIntegral.olean 不存在，见 [原始诊断](negative-candidate-build.log)，摘要 `8311fc2dcfd828b07447702cbe854f743c0348697dab241a2920b91273e51dad`。它没有因超时、资源不足或无关异常拒绝；也没有从旧 SDK 回退。finally 恢复原文件并校验摘要 `f4cbd706…` 后，再独立运行五阶段验收。

两份成功证据的生成源码摘要保持 `f5bd665881e57b80e8c24ffa1562c5de23b854507210945316b845c66a3907f7`；目标摘要保持 `615124bec749fd68b2ebe7af86da22123cdf23039b36f75a091aba9df55e247e`；实际公理仍仅 Classical.choice、Quot.sound、propext。验证器、验收策略、执行策略和编译策略指纹均与原版本相同。完整阶段、退出码、资源测量、日志摘要、checked_statement、证据身份及版本在 RESULTS.json，未模拟 Lean 证书。

三次新 Formal 共 11 个实际阶段，控制流程墙钟 143.700 秒；阶段测量不含容器管理器、broker 或本轮人工调查开销，不将这些数值冒充整次工程总成本。bootstrap 的 CPU 未单独测量。

**限额边界：**原执行回执实际为 continuous-research / cumulative_limits_enforced=false；本次按要求保留原策略，没有改成累计封顶。各次实际墙钟和 user CPU 均低于计划中 240s/180s，但本轮不能证明这两个累计上限会强制执行。每阶段隔离和资源门保留，未触发超时或资源限制。原 PLAN/freeze 的文字不据结果追改。

## 3. 保留的三次启动失败与更正

1. 启动 a：legacy vfs 后端将同包配置摘要 7361125f…暴露为镜像 ID，原验收器要求 OCI manifest 摘要 0ed2e409…，身份检查拒绝；零证明任务。
2. 启动 b：按当时判断导出原镜像，仍使用 legacy 后端，重复同类拒绝；零证明任务。[PR #159 的初步归因](IMAGE-REPAIR.md)保留，但已由后续实际索引检查更正。新增导出包未用于最终验收。
3. 启动 c：改为 containerd 后端时，自动连接了宿主 containerd；“初始镜像列表必须为空”检查阻止继续，未加载或运行证明。没有把这个污染环境算作成功样本。

最终启动 d 显式启动独立 containerd，指定独立 root/state/socket，再将该 socket 交给独立 dockerd；通过空存储检查，加载**原**归档并得到固定 OCI manifest 身份。原归档 SHA-256 `9d09f2bb…` 未改变。后端目录和 socket 是重建依赖的一部分，不能只固定 Docker 版本和压缩包摘要。

另保留一次只读磁盘统计因 root 所有目录权限失败的操作日志；用 sudo 读取后完成统计，没有因此修改证明或服务。三个启动失败、过早归因及调查记录均保留，不计成 Lean 数学失败，也不从报告删除。

## 4. 生产与证据保存

生产 broker、私有 tunnel、备份 timer 在观测点均 active；broker/tunnel PID 仍为 105876/105878，重启计数均为 0。生产 Lean 4.36.0 和 mathlib fc4f59e…未变。实验 daemon 已停止，无切换生产。

实际通过 BRK 插件回读原生产证书，仍 verified-lemma / current=true、same-policy、原源码摘要及验证器指纹不变；state、contract、frontier 同一 head `945c0429…`。隔离任务 ID 在生产查询中被拒绝。生产契约仍 revision 1、19 个候选、五项核心义务未单独认证、正式结果为空；未建立消费者绑定或结清任何 PDE/NS/Ξ 债务。

公开文件仅含本次脚本、固定输入、诊断与精选观测。私有完整证据另存原 NFS 授权目录；包含归档源码、三库快照、原失败/验收记录、新尝试及逐阶段产物、构建日志、wheelhouse 和启动日志。具体归档位置、摘要、字节数见 RESULTS.json 的 private_evidence_archive；不把原始数据库、签名密钥或服务凭据放入 Git。

## 5. 复跑命令

在包含本目录与相邻 workspace-recovery-20261201 的仓库副本中，用已有授权 SSH 配置运行：

```powershell
python research/brk/sdk-rebuild-20261201/run_drill.py --ssh-config E:/mirrornet-repro/output/cloudlab/20261129-three-services/ssh-config --restore-root /local/brk/experiments/sdk-rebuild-replay-01 --out outputs/sdk-rebuild-replay-01
```

远端目录必须不存在；需要 BRK 专用节点、sudo 权限、现有 NFS 固定归档、联网访问官方仓库/缓存/PyPI 及可用空间。不会调用模型 API，不启动第二个 MCP 或 tunnel，不复用原 venv/SDK/镜像存储。主入口先检查恢复材料，使用系统 Python 恢复源码/证据，然后执行安装与三项正式对照；失败立即停止并保留日志。

`bootstrap.py`、`run_rebuild.py`、`run-isolated.sh` 的实际阶段已按上述流程执行；便利入口 run_drill.py 完成语法及 --help 检查，**未额外进行一次从头到尾的完整复跑**。不得把本轮分阶段实测说成该包装命令已被独立复现。

## 6. 本次完成边界

完成的是一个真实工作区在原版本上的新 SDK、新 venv 和独立容器存储重建、验收、缺依赖拒绝及恢复。仍共享宿主内核、操作系统、系统 Python/容器工具及归档 frozen context；未从空操作系统安装，也未重新检验全部 mathlib、全部工作区或进行生产切换。服务观测不构成持续可用性 SLA。

下一项若要扩大恢复承诺，应在另一台干净节点按同一固定材料复跑，并先冻结系统包和镜像后端配置；本次不为此新增插件接口或修改数学消费者。
