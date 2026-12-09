# 可交给 CloudLab 平台支持的事实材料

本文件为可转交的草稿，尚未发送。无需附加 API token、PEM、私钥、密码、数据库或数学证明。

项目：NYU-NetSec。目的：在一台 Ubuntu 24.04 裸机上恢复受控证明验证服务。旧节点租约已结束。REST 读取、profile 创建和实验创建接口可以认证成功，但即时实例随后失败，没有分配出可登录节点。

本轮具体对照：

- profile `brk-utah-d710-1209`，版本 `fcd4b66e-e118-468c-860a-e601d5f6048b`；明确 Emulab/d710，一个 raw 节点，Ubuntu 24.04，无启动服务或数据链路。
- experiment `4a0fcdbf-9fd8-4d76-8861-af7b2f773196`，名称 `brk-fix-1209`；2026-12-09 10:17 UTC 创建返回 201，10:18 UTC 回查 failed；之后 Emulab aggregate 状态 failed、nodes 为空，node0 404、manifest 为空。
- 已保存状态后清理该空分配：DELETE 204，随后 GET 404。原 profile 和其他实验不变。
- 先前两项同项目即时申请也未获节点，UUID 及结果见 [前一份报告](https://github.com/paynebrian713-stack/BRK/blob/fb678abaef191f8f2ad5b183d658c84750165d99/research/brk/preview-read-integration-20261209/REPORT.md)。尚不确定三次是否同一原因。

预约搜索返回 Emulab/d710、1 台、4 小时的最早窗口为 UTC 2026-12-10 17:00–21:00。已通过 REST 提交预约组 `223a857c-2227-4ad1-a608-7fa4c32d5f48`，底层 reservation `74a66154-f3be-11f1-90d9-e4434b2381fc`。最后复查 `approved_at=null`、无错误／取消／删除值，尚未批准。没有启动未来实验。

需要平台核对两项：

1. 上述即时分配的具体 aggregate／调度拒绝原因，以及用户可读的日志获取方式。当前 REST 返回的状态字段没有给出错误文本，不能据此确认资源不足或账户权限不足。
2. 新预约是否能够批准；若不可批准，请返回具体原因和可申请的单节点时段。

旧 XML-RPC 查询在保持 TLS 校验时未能验证其证书链；账户证书存在，但提供者安装的 CA 文件不在该账户可读权限内。若需通过此接口取日志，请提供可验证、可读取的公共 CA 或受认证的替代接口。无需扩大 shell、账户或证明验收权限。
