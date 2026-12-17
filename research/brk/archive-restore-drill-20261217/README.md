# 历史 Lean 工作区的单案恢复演练

2026-12-17，北京时间。选取账本与轨迹保真研究登记在演示契约下的真实 Formal 工作区。恢复目标是该工作区的冻结目标、唯一源码修订、三次已登记尝试及全部索引文件。原证书覆盖轨迹继承的四项逻辑结论，具体数学范围见原稿。演练接续 [#415 复盘](https://github.com/paynebrian713-stack/BRK/blob/4f87bd5a523113463274bfcb1f10c5bde7ab96d6/research/brk/review-20261216/README.md) 的第一项任务。 [原证书与证明范围](https://github.com/paynebrian713-stack/BRK/blob/4f87bd5a523113463274bfcb1f10c5bde7ab96d6/research/brk/trace-fidelity-audit-20261206/README.md)

## 从冻结快照取回 62 份原件

工作区 `ws_5668785d7b1849da84a27c19e5af5613` 的准备、探索和 Formal 分别有 27、11 和 24 个索引文件，共 516,028 字节。旧项目备份 `snapshot-20261207T092849Z` 的清单 SHA-256 为 `efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27`。先核对冻结版任务库，再从备份按原路径取回全部 62 份文件，逐份对照索引和清单的字节数与 SHA-256。传输与初验实测 11.766 秒。 [原恢复分支与备份范围](https://github.com/paynebrian713-stack/BRK/blob/4f87bd5a523113463274bfcb1f10c5bde7ab96d6/research/brk/platform-recovery-20261207/README.md)

对三库的私有副本复核了冻结目标、源码修订、任务行、尝试、阶段和索引。读取端复用现有 M5 查询和历史标记代码，使用独立回环端口、独立凭据和只读 SQLite 连接。演练进程只开放八个读取工具。 [实测摘要](results.json)

## 启动与重启测试

生产在线时重跑四种情形。四个服务进程依次启动和关闭，重启后从 MCP 按原任务读取全部工件并重新计算摘要。

| 工件情形 | 原回执完整性 | 历史回执状态 | 实际读取 |
| --- | --- | --- | --- |
| 工件目录缺失 | `false` | `historical-verified-lemma` | 请求被拒 |
| 恢复后启动 | `true` | `historical-verified-lemma` | 回执、源码和已核验模块共 7 份 |
| 关闭并启动新进程 | `true` | `historical-verified-lemma` | 62/62 份，516,028 字节 |
| 测试副本中一份源码被改成同长度内容 | `false` | `historical-verified-lemma` | 校验拒绝 |

四次均回读同一冻结契约、内核准备目标和源码修订。受损测试结束后再次对比副本文件，62 份均与索引一致。无凭据、错误凭据、跨任务读工件、尝试重试历史任务和直接写入演练库均按预期拒绝。原服务已有一份 DEMO 回执在四轮均保持 `verified-lemma / current=true`，可区分完整历史证据和当前策略已接受的证据。

旧 Formal 任务 `lean_9ffc0bca2a804d2a9657fe9995a71957` 的原验收身份为 `4333df103c1dadbd299ad68920cd516ee44711813f1c44256406ebe971c66445`，实际公理依赖为空。恢复后其 `current=false`，策略状态为 `reassessment-required`。此次 Lean 执行次数为零，恢复判定依据为原件、索引、回执和当前读取策略。测试没有触发债务结清。 [验收与原策略数据](results.json)

## 生产服务回读

演练前检查时，本地服务在 Windows 再次开机后无法连接。先完成独立演练，随后沿用既有本地启动入口及私有隧道恢复服务。恢复后实测发现 33 个工具，5 个写工具均在原生产端。隔离复跑前后，生产进程身份、工具目录、三库摘要及恢复范围数据一致。插件回读 NS 状态、契约和前沿得到同一 head，另回读一条真实当前证书。原 NS 契约仍是 revision 1，五项核心义务开放。 [两轮演练和上线实测](results.json)

**本次验收范围为单个工作区的原件恢复和只读进程重启。** 私有原件继续存于隔离目录。全量历史、旧 T 的未记录尾部、Windows 开机自动恢复和跨主机重新验收仍待处理。下一项研究验收沿用 #415 的同证据对照，以一个尚未判定的真实用途变化比较误判、重验与总工时。
