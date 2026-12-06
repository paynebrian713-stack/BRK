# BRK 最新快照完整性与 T 尾部缺口实测

2026-12-06（Asia/Shanghai）；基准 main `d474cd3750c35d33caaccca4261da6c86e196839`（[#300](https://github.com/paynebrian713-stack/BRK/pull/300)）。这是已发生操作的事后审计，不是事前实验预测。

**已完成快照的字节完整性通过；原生产服务恢复尚未通过。** 本轮获准的单节点恢复暴露了两个不同阻塞：新节点仍在平台初始化锁中，且最新完整持久快照早于一份已由客户端取得的 T 失败回执。没有将旧快照切换成生产账本，没有清零历史计量，没有运行新的 Lean 或 Formal。

## 1. 实际取得与核验

旧实例的认证只读查询实际返回 404；这不证明持久备份或原节点上的全部数据已经丢失。用户随后明确批准原项目最多一台、四小时、备份先只读、保持原 SDK/限额的恢复方案。只创建了一台 `brk-tfix-1206`，创建 HTTP 201 后按实例 UUID 对账；未修改其他实验，未延长租约。批准的租约截止 **2026-12-07 02:01:51 北京时间**。物理分配仍为原来的 pc612，不构成另一物理机器上的独立复现。

初始化期间，认证 API 报告 experiment=`provisioned`，node=`created/stopped/PXEWAIT`；两次实际到达平台的普通 start 请求均返回 HTTP 400「Experiment is busy, cannot lock it」。没有强制解锁、重启、重装或第二次节点分配。节点 SSH 尚未认证，未执行节点准入。恢复节点上的旧 `/local/brk/data` 是否仍有可恢复内容尚未知。

使用原账户通过项目文件服务器取得最新持久目录 `snapshot-20261206T123013Z`，清单 SHA-256：

```text
deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac
```

对持久源只读；数据库仅解压到权限受限的临时目录，再以 SQLite `mode=ro` 检查。三库原字节哈希、解压长度、`integrity_check`、各表计数全部相符：

| 数据库 | 原字节 SHA-256 | 字节数 |
| --- | --- | ---: |
| research.sqlite3 | `35c409efcffb756786c3884572ebf07f6e6459ee51fb05875b39d55991d67fff` | 425984 |
| tasks.db | `4f767c88f8079665b80f8f8e08d50dd13246421d4d88ee3da47a1bc81e903f16` | 87953408 |
| legacy.sqlite3 | `ccd3f21ebf9e8207d105e913d841f366cf7d986ba7e99d3551281709825ef2dc` | 237568 |

清单全部 **12,881 文件／1,378,960,759 字节**逐件核对哈希和长度，无缺失或不符，实测 132.773612 秒。数据库 12,841 条 M3 工件登记与清单的路径、长度、哈希绑定也全部一致。清单还登记 134 工作区、613 修订、893 任务和 902 attempts。这里的检查同在原项目存储上进行，不是独立第三方保存或新的内核验证。

## 2. 精确的 T 连续性缺口

快照中的 workspace、head、contract 和原目标均相符。目标正文 2,214 字节、八个 imports，正文 SHA-256 `215c14ff15b65c09e52fdb00bd3650de460e927f8ab99bd83633535dd8f15ff1`，与 [T 原始目标](../../ns01/radial-stretch/lean/NS129-source-trace-20261206/T-target.json) 的 JSON 对象逐项一致。

但是实际 SQL 查询的最新 CAS 只有 v2：

```text
workspace ws_bedaf9ceea7c405785b0fd680506ab3b
v2        73c630b783abbacbe82dd23bfe4d2c916d45bbbaae03f45f1398b630278f80d3
v3        4a7a682d2301903f91a85267e585b313f27f3583fd5b2726101146e5e5e81190
v3 task   lean_929d01c0735c467199bf3805715d7184
v3 attempt attempt_52d0584885a5457589a70c85f6bd87c5
```

v3 修订和失败 attempt 不在该快照中，但原客户端完整导出已保存，参见 [原执行历史](../../ns01/radial-stretch/lean/NS129-source-trace-20261206/execution-history.json)。v3 当时为 `unverified`，不是证书；修订的内容地址已按原规范重新计算匹配。最新快照标签是备份开始时间，不能视作所有数据库共享的原子提交时刻；上述包含关系以实际查表为准。对该日更晚的完整或未完成快照目录检查未找到补充副本。

| 已知 T 计量 | CPU 秒 |
| --- | ---: |
| 快照内：准备 + v1、v2 Explore | 151.292793 |
| 快照外：客户端已取得的 v3 Explore | 31.340226 |
| 四次已确认尝试合计 | **182.633019** |

v3 已计费墙钟 36.12531669798773 秒，其计量完整标记为真。失败、资源超限和已发生费用继续保留；未重新执行它来掩盖旧费用。快照的 NS 研究共有 861 attempts，其中另有一项 `measurement_complete=0`；其记录的费用和后来全局尾部的完整性不能升级为已知的真实总费用。

原 `NS129-source-trace-T-v4-save` 在断线前超时。它不在这份更早的快照中，**不能据此断言断线前保存未生效**。已核对提交源 SHA-256 `44d4c5648b2654b4c0bbd0fcd144fa3e142a136decfdcd7b9738aaf90d10875b`，由原 workspace/parent/format/source 算得的条件内容地址为 `3c81675dd3070e6ef54fc86bf0646baeeb7ccd9c18b1c9d6e4661a98ce7e4037`；这个计算只说明“若已提交，应对应什么”，不证明提交存在，也不产生证明 attempt。

## 3. 本次停止边界与下一动作

原方案要求历史完整性核对失败时停止生产切换。本轮按此执行：不把 v2 快照称为故障前最新账本，不重建一个空服务冒充恢复成功，不将客户端历史回执批量升级为当前证书。原生产状态、v4 最终效果和尾部恢复保持未决。

先排查这一个已批准实例的初始化锁，若能登录，先只读检查原数据是否存留；联系平台支持的草稿已在操作侧准备，发送消息须取得单独明确授权，审计导出时尚未发送。保留最新完整快照、客户端尾部回执和未知保存标记。若只能恢复旧快照，应另行明确其历史范围；不能绕过原连续性要求直接生产切换。

只有实际历史/计量、原 workspace/CAS、research head/contract、三项指纹与固定 SDK 均核对通过后，才恢复最新正确 T 候选的 Explore/Formal。该候选仍为 62,421 字节、SHA-256 `8a83cb87a8a813764c3daba4910b18e05709a986051c129f7ab78e15019cae12`，本轮未保存或执行。不能拿已知有错的旧 R-only 诊断代替它。

本轮不修改原 eps/K/eta、两独立平方范数、三类消费者及同记录证据、静态范畴和固定 eps 下非统一能量边界；NS-127/Gaussian 历史及 Ξ 的有符号原 Pc 预算保留。原三维识别、P02/W、全类上界和三 minimax 形式整链仍开放；不新增 abs-C 加 PiQ 的下界。本轮新生产债务支付 **0**，不宣称完成 Lean 整链、独立同行评议或原创性确认。

## 4. 可复核材料

[audit.json](audit.json) 保存白名单化身份、哈希、查表结果、已知尾部费用与边界。三个脚本为本轮在项目文件服务器实际执行的字节，仅需原存储的已授权读取权限；不执行 Lean，不修改归档、账本或服务。

```sh
python3.9 check-archives.py
python3.9 check-bindings.py
python3.9 check-artifacts.py
```

[check-archives.py](check-archives.py) 核对三库、表计数及工作区；[check-bindings.py](check-bindings.py) 核对 T、工件登记和费用；[check-artifacts.py](check-artifacts.py) 在三 GiB／150 秒预算内核对文件字节。重复执行需要同一授权存储，不承诺公开仓库本身包含私有数据库。完整数据库、清单、SSH 私钥、API/隧道凭据及其他项目成员列表未上传。
