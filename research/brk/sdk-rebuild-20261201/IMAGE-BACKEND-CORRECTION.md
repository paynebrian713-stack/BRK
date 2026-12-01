# 镜像存储后端诊断更正

此文更正 PR #159 / f5c38ac2 的过早判断；原文保留以便审计。**原镜像归档没有缺少目标镜像。** 原包 index.json 明确指向 OCI manifest sha256:0ed2e409…，同包 manifest.json 指向配置对象 sha256:7361125f…。两者为不同类型的对象。

两次独立 daemon 启动使用 legacy vfs 存储，load 后以配置摘要暴露镜像；生产 Docker 使用 containerd snapshotter，按原 OCI manifest 摘要暴露镜像。与原验收器固定身份不符，故两次都在数学任务创建前停止。新导出包包含相同 OCI index，支持撤回“旧备份漏存镜像”归因。新增包留作调查材料，下一次重验仍使用原归档及原 SHA-256。

本提交在下一次启动前冻结：仅将独立 daemon 配置修正为与生产一致的 containerd-snapshotter；继续使用全新 socket/data/exec root，私有 mount namespace、新 SDK/venv，禁止 host fallback，原源码、目标、镜像身份和所有验收门保持不变。独立 daemon 使用自己管理的 containerd，必须核对其 socket/root 位于实验目录，不能连接生产 containerd。

目标仍为原计划的正例→移除 GaussianIntegral.olean 负例→恢复正例。当前尚未执行新的 Lean 证明，不预报成功。宿主工具、内核和一个工作区的归档 frozen context 仍属明示复用，非整机重建、非全库源码编译。

官方依据：[containerd image store](https://docs.docker.com/engine/storage/containerd/)、[多 daemon 独立目录要求](https://docs.docker.com/reference/cli/dockerd/)。具体摘要对应来自本轮实际 tar 索引与 daemon 检查。
