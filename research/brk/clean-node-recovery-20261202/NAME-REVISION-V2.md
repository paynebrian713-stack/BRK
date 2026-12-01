# 新节点名称修订 v2：在再次申请之前冻结

已确认原实验名 brk-recovery-1202 长17字符。CloudLab 的[官方创建后端](https://gitlab.flux.utah.edu/emulab/emulab-devel/-/blob/7bda55390c5061cbff99f8d26ebd4cf47c69394d/www/aptui/instantiate.ajax#L896)明确拒绝超过16字符的名称；服务端 OpenAPI 未标出 maxLength。此前只核对 OpenAPI 的检查不足，旧请求记录保持原样。

改用11字符的 brk-dr-1202，并在读取认证材料、加载适配器和网络调用之前校验名称。16/17字符边界、新名称、空格及路径字符已实际验证。原SQL表的32字符容量不能替代创建入口的16字符限制。

此提交先冻结新名称，再进行有效名称的真实申请。只覆盖原freeze.json中的 cloudlab.name；Profile版本、四小时租期、单节点约束、软件版本、原源码/目标、验收指纹、生产隔离、证据归档和释放条件全部沿用 b75d32b3。旧名违例已确认；能否据此消除HTTP500仍需下一次真实创建确认，不预报结果。若成功，再核对返回的Profile和物理节点并续跑原数学任务。
