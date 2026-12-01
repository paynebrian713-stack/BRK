# BRK 单工作区备份恢复与重新验收

2026-12-01（Asia/Shanghai），BRK-01。事前计划先经 PR #150 合入，冻结提交为 **4af7b3a36169171abf004f7eca1ca163dbe783ab**；原 [PLAN.md](PLAN.md) 和 [freeze.json](freeze.json) 保持不变。

**验收通过：从固定备份恢复一个真实数学工作区，在生产数据及生产源码目录不可访问时，用归档验收器重新核验原证明。** 新接受只属于隔离恢复实例，不是生产账本新增数学成果。它没有完成空机器或整个服务灾难恢复。

## 实际对象及结果

选定工作区为 ws_6392368190f34ca78cdd2d18175744ed，原真实径向函数积分与 L² 预算任务为 lean_84c6c7bd5e79457e86e42b19c6c34c12，不是演示恒等式。两次不可变源码修订、原失败、Explore 和 Formal 历史均从备份保留。

| 项目 | 实际结果 |
| --- | --- |
| 固定 NFS 快照 | snapshot-20261201T152644Z |
| 备份数据库 | 三库解压 SHA-256 与 manifest 相符，SQLite 完整性通过 |
| 选定工作区证据 | 72 份，13,492,191 字节，逐项核对原 DB 与备份清单摘要后实复制 |
| 运行源码 | 从已有 node-source-final.tar.gz 恢复；原验收指纹与策略匹配 |
| 生产目录隔离 | 私有 mount namespace 将 /local/brk/data 和 /local/brk/src 覆盖为只读、mode 000；恢复进程降权，生产进程保持原 namespace |
| 容器探针 | 非 root、只读输入/SDK、宿主 canary 不可见、禁网络、禁 fork、允许线程、受保护计量检查通过 |
| 空缓存负向检查 | 旧准备上下文仍指向生产绝对路径；实际 PermissionError，unverified/current=false，未启动 Lean 阶段 |
| 补齐上下文 | 从归档准备任务证据按原 pin.files 恢复冻结上下文，旧回执未改写 |
| 原证明重新验收 | 五个真实独立核验阶段全部 exit_code=0，verified-lemma/current=true（仅恢复快照） |
| 源码／目标／公理 | 与原接受一致；实际公理 Classical.choice、Quot.sound、propext |
| 生产原回执 | 本轮通过插件实际回读，仍 verified-lemma/current=true |
| 服务 | 生产 broker、隧道、备份 timer 在演练后仍 active；无第二个 HTTP 服务或生产写入端 |

负向任务为 lean_2b545d5333ac4b7a9df08e0b523532ca，新接受任务为 lean_69cce8e7b6d541b7ad41cf5536c159d5。它们位于隔离恢复库，不能当成生产插件中可直接查询的新任务。

机器可读结果、各阶段真实退出码、日志摘要、公理、身份及资源测量见 [RESULTS.json](RESULTS.json)。公开导出不是签名证书；完整源码、目标、核验日志、原数据库及证据保留在私有存储，可供有权限者复核。

## 本次实际建设出的能力

仅复制数据库并能读取旧回执，不足以支持原证明重新执行：原准备记录保存了生产绝对目录。此次负向检查实证了这一点。

修复发生在恢复流程：根据备份中的准备证据，逐项核对 FrozenBase、Statements 及 complete.json，在恢复目录重建原验证器预期的缓存。没有改写旧接受结果，没有跳过候选内核复查、独立环境审计或最终 kernel 复查，也没有把编译成功直接当作证书。

因此本轮确认的是：**所选工作区具有不读取活跃生产数据/源码目录的恢复与重新验收能力。** 这项建设成果不需要结清 NS 债务，也不等于 BRK 相对其他工具已证明经济收益。

## 成本、失败与保存

- 恢复复制步骤实测 1.442 秒；恢复探针、负例、补缓存与正式重验的操作进程合计 75.273 秒。它们均不包含全部前期盘点、开发、SSH 传输及人工复核。
- 正式验收墙钟 **69.753 秒**，阶段用户 CPU **33.859 秒**、内核 CPU 合计 **15.888 秒**。暖 SDK 及当前宿主条件不代表新机器恢复耗时。
- 原正式负例在读取不可用上下文时失败闭合，stages=[]；它不是 Lean 驳倒数学命题。
- 另外保留两项操作脚本故障：初始盘点把结果误当任务表字段；首版操作脚本把有界摘要误当完整源码。二者均在新数学任务提交前修复，不能记作数学失败或删成“从未失败”。
- 完整选定演练材料已另存私有项目存储：压缩包 33,932,193 字节，SHA-256 为 3c7b5b8f10ea5031f4fa09ccc08d15f37139e968be5c9f3a8cce803cac1eb9bd。不公开原数据库、分页签名状态或服务凭据；该压缩包不是整机镜像。

## 可复跑命令

需要原授权 SSH 连接、该固定私有备份，以及已安装的原宿主工具环境。从仓库根目录执行；恢复目录和本地输出目录必须使用全新名称：

~~~console
python research/brk/workspace-recovery-20261201/run_recovery.py --ssh-config E:/mirrornet-repro/output/cloudlab/20261129-three-services/ssh-config --host brk-linux --backup-root /proj/NYU-NetSec/lvtao-brk/20261129 --restore-root /local/brk/experiments/recovery-replay-UNIQUE --freeze research/brk/workspace-recovery-20261201/freeze.json --freeze-commit 4af7b3a36169171abf004f7eca1ca163dbe783ab --out outputs/recovery-replay-UNIQUE
~~~

流程由 [prepare_restore.py](prepare_restore.py)、[run-isolated.sh](run-isolated.sh) 和 [run_recheck.py](run_recheck.py) 实现；[run_recovery.py](run_recovery.py) 只封装上传、执行和下载。底层同一流程已实际运行；便捷包装命令做了语法与帮助检查，未为包装器再重复一次完整证明演练。源码版本与摘要见 RESULTS。

操作入口属于已有授权的节点运维，不作为面向模型的新 MCP 工具。它不启动隧道，不加载生产 client/admin 凭据，不将隔离回执合入生产账本。

## 适用范围与下一项

本次仍显式复用：原主机内核、Docker daemon 与固定镜像、Lean 4.36.0 / mathlib fc4f59e 的只读 SDK、Python 环境。SDK 和容器镜像没有从空机器重新安装。重新验收复用了哈希绑定的冻结目标上下文，没有重新验证整个 mathlib。

三库分别用 SQLite backup 生成，不能声称跨三库原子事务；本次对选定工作区的 head、contract、目标、修订和准备/接受任务做了实际交叉核对。其余工作区的全部证据没有复制，因此恢复库不得直接升级为全量生产替代服务。

current=true 限于固定恢复快照，不能替代实时生产当前性。仅一次恢复也不证明长期自动备份、所有任务队列或无限次迁移已经验收。

本轮停止条件已满足。后续若需要解除整台节点依赖，再单独限定新环境中的 SDK/镜像安装、服务恢复和连接切换目标；本轮不据此启动通用迁移平台，不改变数学消费者、NS/PDE/Ξ 根义务或数学主轨。
