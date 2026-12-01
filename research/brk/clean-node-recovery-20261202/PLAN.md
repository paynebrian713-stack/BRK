# 干净节点恢复演练：事前冻结

本轮只验证现有真实径向积分/L² 工作区能否在另一台刚分配的 CloudLab 裸机上，用固定材料恢复及独立验收。前置为 PR #163 的同宿主 SDK 重建；不扩建插件接口，不切换生产，不修改消费者或 NS 数学债务。

已知库存：现有节点均属 BRK/绿电/摄像头任务；其状态与现有系统包版本已观察。API 可用且已取得原 raw Ubuntu24 profile 的精确版本。旧 Node16 客户端缺少 fetch 的本地调用失败已记录，改用现有现代运行时进行只读库存；这不是数学试验。

此提交先冻结 freeze.json，再申请唯一一台四小时节点。新节点必须具有不同物理身份，运行前记录操作系统、硬件、挂载、安装包清单、空 SDK/应用/镜像状态；最少4CPU、10GiB内存、25GiB可用磁盘。未满足即停，不占用既有任务节点。Ubuntu标准镜像标识不等于其字节被冻结，实际镜像/系统状态另行记录。

安装精确 Docker/containerd/runc/Python venv 等版本；记录软件包与下载材料的摘要。用已固定的 NFS 快照、运行源码及 frozen context，新建 Lean/mathlib/venv，再按原命题执行正例—缺少 Gaussian 模块负例—恢复正例。原 proof policy 与 continuous-research 的累计限额语义保持，不能把实测低于阈值说成累计强制封顶。原源码/目标/公理/指纹是硬性验收条件。

容器必须显式使用独立 containerd 和 Docker 根目录、socket及空镜像存储，复用原镜像归档，不用宿主回退。不会复制已有 SDK 或虚拟环境。NFS、用户身份及归档 frozen context 是明示外部依赖；验收覆盖选定工作区的实际重新编译和五阶段内核检查，不是所有依赖从零证明。

预算、停止条件、版本与身份见 freeze.json。新节点只做此项演练；完成后先将原始私有证据归档、回读校验，再释放该新节点。失败如实保留，不能将未运行改写成数学否定。生产 BRK 的在线读回与原证书状态另行核查。

依据：[CloudLab 手册](https://docs.cloudlab.us/cloudlab-manual.html)的 raw experiment/profile 与 Portal API；具体创建参数来自本机既有用户 CloudLab 适配器及本轮实际 profile 回读，不依赖本文推测接口。
