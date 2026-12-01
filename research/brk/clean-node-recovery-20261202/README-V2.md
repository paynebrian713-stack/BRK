# 干净物理节点恢复验收 v2：通过，临时节点已释放

**本轮已在另一台刚分配的 CloudLab 裸机上完成原工作区恢复、固定依赖重建及三项真实 Lean 对照。生产 BRK 未切换，临时节点已在证据归档和跨机器回读后释放。**

本报告接续 [原冻结计划](PLAN.md)、[原申请阻塞报告](README.md) 与 [名称修订 v2](NAME-REVISION-V2.md)。原 RESULTS.json 和失败记录保持不变；本次机器可读结果见 [RESULTS-V2.json](RESULTS-V2.json)，创建排错见 [PROVISIONING-V2.json](PROVISIONING-V2.json)。

## 1. 创建阻塞如何解除

原名称 brk-recovery-1202 长17字符。官方[实际启动程序](https://gitlab.flux.utah.edu/emulab/emulab-devel/-/blob/7bda55390c5061cbff99f8d26ebd4cf47c69394d/apt/start-experiment.in#L210)限制名称不超过16字符；OpenAPI 未表达这一限制。缩短为11字符 brk-dr-1202 后，携带空 bindings 的请求仍返回500。该 Profile 的 parameters 为 null；启动程序又会拒绝给非参数化 Profile 传入 bindings（同文件约430行）。省略 bindings 后，实际返回新实验ID并在列表中回读成功。

累计保留六次旧名称失败、一次短名称加空 bindings 失败、一次短名称且省略 bindings 的成功。官方 REST 源码还显示，命令行的 fatal(-1) 可经退出码转换被压成通用500；这是与观测一致的源码解释，**未独立取得平台内部日志或确认其部署 commit**。不再把通用500当作平台整体不可用的证据。

一次申请前后回查及本地校验已接入 [provision_once.mjs](provision_once.mjs)。名称16/17边界、非法字符、缺少参数、固定 Profile 的无 bindings 请求均有[实际校验记录](name-validation-tests-v2.json)，校验分支不加载认证适配器或访问网络。

## 2. 独立机器与固定输入

| 项目 | 实际结果 |
| --- | --- |
| 新实验 | ee0ee2a3-2abf-4fbf-9706-579f51c3f769，brk-dr-1202，四小时租期 |
| 物理身份 | 新机 pc743；生产 pc612，两个不同物理节点 |
| 新机基线 | 32核，约62.8 GiB内存，Ubuntu24.04.5；无已有 BRK/Lean/venv/镜像存储；固定 NFS 备份可读 |
| 事前冻结 | 原输入 b75d32b3…；新名称在5991c18a…冻结后才申请 |
| 系统组件 | 六项要求的 Docker/containerd/runc/venv/zstd/git 包版本逐项匹配 |
| SDK | 重新解包校验过的 Lean4.36.0；mathlib固定 fc4f59e577feb1a4956671bc04ac18aaaf8cd842，锁文件未改，取得3,099个依赖缓存 |
| Python | 新建venv、下载wheelhouse并安装，35项包版本逐项相同 |
| 隔离 | 显式独立 Docker/containerd 根目录和socket、空镜像存储；原归档镜像；实际探针确认新SDK及原隔离限制 |

系统组件安装墙钟34.475秒，SDK重建108.906秒。Python3.12.3的Ubuntu发行修订在新机为 .18，原库存为 .17；已保存完整包清单，不宣称操作系统逐包逐字节相同。系统盘实测占用增量约7.35 GiB，低于20 GiB预算。

## 3. 三项真实正式验收

仍使用原真实径向积分/L²工作区 ws_6392368190f34ca78cdd2d18175744ed、修订 c18b9d4e…及原证书 lean_84c6c7bd5e79457e86e42b19c6c34c12。没有更换为演示命题或新增目标等式假设。

| 对照 | 实际 task_id | 状态 | 核验墙钟 | 已完成阶段 user CPU |
| --- | --- | --- | ---: | ---: |
| 新机原证明 | lean_f56a5aabaa8d4a369870f52a5011cd70 | verified-lemma / current=true | 40.537s | 24.580s |
| 移除 GaussianIntegral.olean | lean_5b7dedf30ae740118168583f359d2305 | unverified / current=false | 1.612s | 0.261s |
| 恢复原字节后复验 | lean_f6d646f219c24b2697a3c7f4352776d0 | verified-lemma / current=true | 39.451s | 23.683s |

两次成功各完成五阶段，退出码均为0；负例在实际编译阶段因指定模块缺失退出1。没有超时或资源限制触发，也没有旧SDK回退。源码摘要仍 f5bd6658…，目标仍615124be…，实际公理仍为 Classical.choice、Quot.sound、propext。验证器、验收策略、执行策略、编译策略四项指纹与原版本相同；完整 checked_statement、各阶段日志摘要、退出码和资源测量已保存。

复用原冻结上下文的归档证明和四文件pin，并实际重编译、抽取和独立重验原证明；不是重新从源码编译并核验全部 mathlib。Formal控制流程墙钟84.233秒，不含申请、启动、人工排错和全部系统安装成本；阶段CPU不含broker/容器管理器开销。不同硬件的这些耗时不构成性能提升实验。

原 continuous-research 的累计封顶仍未启用；每阶段门及隔离保留，不能把实际低于阈值说成累计限额强制生效。内层复用脚本保留旧 shared-host 标签，原回执未改写；本轮跨物理机器身份另由外层租约、manifest及准入记录佐证。

## 4. 证据、生产与释放

完整私有归档包含实际源码、原始数据库快照、上下文、原失败和新任务产物、系统包/wheelhouse及日志。归档137,608,220字节，SHA-256为83fa68624e9253741c9e050a5213ddcbbe84db9c5ae37d7cf0d2ea91647cdae4；40项关键报告、阶段日志、审计文件、系统包和原库摘要校验通过。随后从生产物理机pc612再次回读，确认同一归档摘要和三项结果。位置仅记录在RESULTS-V2.json的私有NFS字段，不公开原始数据库或凭据。

此后才对本次新实验执行DELETE；实际成功响应，最终列表不再包含该ID，其余四个既有实验仍ready。释放请求之后没有再SSH访问该节点。

生产broker/tunnel仍是PID105876/105878、重启计数0。实际BRK回读原证书仍verified-lemma/current=true；state/contract/frontier在相同原head，19候选、五项核心义务未单独认证、正式结果为空。新任务只在隔离恢复账本验收，生产查询该ID被拒绝；没有回写生产或建立消费者绑定，没有结清PDE/NS/Ξ债务。模型API调用为0。

## 5. 复跑与保留的操作记录

在保持仓库 research/brk 目录布局的副本中，使用现代Node和既有授权CloudLab适配器：

```powershell
& 'C:/Users/lvtao/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin/node.exe' research/brk/clean-node-recovery-20261202/provision_once.mjs --out outputs/clean-node-next-request
```

取得新实验及其manifest、核对SSH主机密钥和别名后：

```powershell
python research/brk/clean-node-recovery-20261202/run_clean_node.py --ssh-config <新节点SSH配置> --host <新节点别名> --out outputs/clean-node-next-run
```

本轮实际执行了[完整入口](run_clean_node.py)，覆盖[准入](preflight.py)、[系统安装](install_system.py)及相邻SDK重建入口的全部阶段。首次从outputs中的非仓库布局调用，被入口检查拒绝；按仓库布局组织已有材料后成功。保留该失败、启动前SSH探测失败，以及一次只读监测的Windows换行错误；均未记作数学失败，也没有修改可信验收器或跳过验收门。

下一次复跑会申请新的资源，不能继续使用本次已释放节点的SSH配置。仍依赖授权NFS、固定安装包、官方源/缓存及标准Ubuntu镜像；不包含NFS本身丢失的恢复、全部研究工作区恢复或生产自动切换。本轮停止在这一已验收边界，不增加插件接口。
