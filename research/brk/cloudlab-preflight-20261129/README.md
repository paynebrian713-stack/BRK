# BRK CloudLab 迁移：前置实查与实施入口

2026-11-29（Asia/Shanghai）。用户要求参考绿电会话，将 BRK 服务迁到 CloudLab。本记录属于 BRK-01 工程，不推进数学研究目标。

**架构可迁移；本轮尚未部署到 CloudLab。当前缺少可成功登录的目标节点；Linux隔离验收后端也尚未完成移植或验收。现有Windows服务继续运行。**

## 实查结果

1. 从绿电项目的本地配置读取了原CloudLab入口，不打印或复制令牌。原Emulab API在NYU-NetSec筛选下返回0个活动实验；取消项目筛选后也返回空列表。这只描述该配置的查询结果，不能推出所有CloudLab站点都没有可用资源。
2. 从用户指定的绿电历史中恢复了用户提供的SSH地址：`lvtao@c220g5-110916.wisc.cloudlab.us`。没有把整段私有会话复制进仓库。
3. 该主机SSH可达。初次严格主机密钥检查因本地没有该主机记录而拒绝；随后只做只读首次连接，在独立候选known_hosts中记录首次见到的密钥，拒绝后续密钥变化。该指纹没有被冒充为已有独立信任证明。
4. 本机配置中的id_ed25519、现有KeyPair-b84a.pem、CloudLab配置目录中的PEM，以及默认SSH agent连接，全部返回`Permission denied (publickey)`。未取得远程shell，无法核对实际系统、当前实验归属、租期、Docker或可用内存／磁盘。
5. 未上传研究账本、私钥或隧道凭据，未创建／终止实验，未操作绿电容器。当前缺失项是有效SSH别名／私钥路径或可用实验链接，不是新增模型API Key。
6. 云端BRK连接当次返回外部MCP 429；改为连接已有本机受认证MCP端口，实际读取了capabilities、研究状态、契约和前沿，三者head一致：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。

本机工具数仍33；研究revision 1、19项候选、五项根义务开放。数学验证器仍79db2a2c…，连续执行策略仍0fd4f92a…；最新有限命令级编译策略032088dc…已经存在，迁移应包含其candidate-build的有限heartbeat选项，不能退回旧的低限制或改成无限。

## 目标部署形态

CloudLab承载MCP入口、持久研究账本和真正的Linux Lean验证后端；本机保留切换前备份和回滚材料。33个接口和候选／验收分离继续沿用，不为数学公式新增接口。

现有后端使用Windows AppContainer、Win32 Job、SDK ACL及msvcrt锁，不能把当前目录复制到Ubuntu就宣称迁移完成。Linux端需要独立实现和测试执行隔离／资源计量／进程锁／路径处理；复用已审查的Lean纯数据提取、独立内核重建、冻结目标匹配和实际公理审计。

拟用无网络、非root、只读SDK和输入挂载、受限可写输出、去除capabilities、no-new-privileges、seccomp及cgroup的独立容器执行每一阶段。没有实际隔离后端时返回不可用，禁止在普通宿主进程执行候选作为替代。最终使用哪种容器实现须依据节点实际内核和权限核验，而不是仅凭配置写着isolated=true。

Lean保持4.36.0、mathlib保持fc4f59e577feb1a4956671bc04ac18aaaf8cd842；Linux原生工具和缓存必须实际安装并核验。保持连续研究模式：累计执行次数／时间及正常历史数量不重新封顶；单次资源保护和完整用量继续保留。

Linux后端具有新验证策略和指纹。旧Windows回执、源码、日志及实际公理审计原样保留；不能自动继承Linux下的current。重要工作区应在Linux实际重新准备和验收，并给出新旧证据绑定。不能仅检查旧task_id存在，也不能用模拟证书代替真实Lean运行。

## 实施次序与停止条件

1. 取得有效SSH入口，按当前实验身份与主机密钥核对归属，运行本目录的只读preflight；识别可供BRK使用的独立目录、端口及资源，不覆盖绿电目录和服务。
2. 在独立候选环境安装固定版本Lean／mathlib及Linux隔离验证器，保留命令级heartbeat策略。用真实进程核验只读边界、网络禁用、内存／CPU／超时、宿主文件不可见、子进程及后台进程清理。
3. 跑新工作区Prepare→Explore→Formal真实闭环；正确证明通过，sorry／错误目标／未授权公理／伪造日志均拒绝；撤销、依赖和当前版本隔离按原核心规则回归。
4. 选择持久化存储与备份位置；在最终同步时短暂停止新增写入、等待执行完成，再对SQLite、源码修订和证据产物制作一致快照。保持ID、原成本及原始证据不变，验证摘要和依赖，不静默重写历史。
5. 在候选端完成回读、关键工作区重验和重启恢复测试，登记新旧策略差异；再切换原有私有MCP隧道。隧道凭据只通过获准的加密连接及受保护文件配置，候选执行器看不到它们。
6. 切换后，从云端实际提交／验收／跨连接回读；本机关闭后服务仍可使用，恢复后的head、账本、证书和用量一致，才宣告远程部署完成。保留回滚入口。

CloudLab实验有到期时间；节点本地盘不能作为长期研究账本的唯一副本。正式切换须配置持久化数据集及独立备份，处理租期而非假设永久在线。依据：[CloudLab基本概念](https://docs.cloudlab.us/basic-concepts.html)、[存储机制](https://docs.cloudlab.us/advanced-storage.html)。容器候选的具体保护可参考[Docker seccomp文档](https://docs.docker.com/engine/security/seccomp/)，但文档或Docker存在本身不构成BRK隔离验收。

## 已交付、可执行的检查工具

[cloudlab_preflight.py](cloudlab_preflight.py) 只运行固定只读脚本，要求显式私钥路径和主机密钥文件、严格主机密钥检查、禁用agent forwarding与密码交互，输出身份、资源、Docker、目标端口和Lean可用性。不会安装、上传、重启或清理任何服务。

```powershell
python cloudlab_preflight.py --host <当前节点> --user <用户名> --identity <私钥文件路径> --known-hosts <已核对的主机密钥文件> --output preflight.json
```

[test_preflight.py](test_preflight.py) 的6项实际测试全部通过，覆盖SSH选项注入、必需主机密钥／私钥、端口合法性、固定只读脚本及argv边界。它们是检查脚本测试，不是Linux隔离或Lean证书测试；没有把未安装／未运行的部分写成通过。

源版本与实测摘录见[readiness.json](readiness.json)和[test-results.json](test-results.json)。完整私有配置、会话、数据库、私钥及令牌均不在交付中。

下一动作：提供可用SSH别名、私钥文件路径或实验链接后，重新核验主机及实验身份并运行preflight，随后实施Linux验证器与持久账本迁移。本轮没有产生新数学证书、消费者变更、债务结清或已完成部署的声明。
