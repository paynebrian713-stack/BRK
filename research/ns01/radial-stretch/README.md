# 径向／伸展主轨冻结交接（Freeze 1.0）

本目录为 2026-11-28 的研究交接快照，归入 NS-01 候选池，不激活新主任务。先读 [FREEZE.md](FREEZE.md)，再读 [证据索引](EVIDENCE_INDEX.md) 和 [接续前沿](frontier.json)。

本次 Git 发布保留原冻结主文档、证据索引、69个历史文件、七份实际回读 Lean 回执及其源码日志。机器可读前沿重新生成，非原 ZIP 字节镜像。证据索引列明未取得原件。当前性以 BRK 实际回读为准，不自动结清任何全局 NS 或 Gate P 义务。

遵守仓库 AGENTS 和 STATUS。若激活径向路线，从 NS-127 开始。AH51—192 待另一主轨冻结。

原 ZIP 的 MANIFEST.sha256 和 verify_evidence.py 未直接迁入；可使用 [核验脚本](verify_evidence.py) 对七份现代证据及63份历史提取文件做摘要检查，不运行 Lean。

## 径向动力学接续

- [NS-130：真实伸展对齐动力学](NS-130-dynamic-alignment-20261128.md) — 手工解析，保留修订式130.3R。
- [NS-1—132 复盘与临界预算桥](NS-132-route-audit-20261128.md) — NS-127 当前回读通过；132 是已知加权框架特例；新增条件性 B² 桥和瞬时压缩 no-go。下一径向候选为 NS-133 时间反馈（以 STATUS 与用户选择为准）。

- [NS-133：临界二次源压缩的时间记忆与反对称障碍](NS-133-source-memory-skew-20261128.md) — 真实 NS 余额；正黏性全空间指定源线性反例（不是 NS）；下一候选 NS-134 为热演化约束下的源反馈符号。

- [NS-134：真实纯旋流初值的累计临界压缩符号反转](NS-134-pure-swirl-compression-reversal-20261128.md) — 热约束高频记忆正例及小幅度真实 NS 恢复，解析、未 Lean；不证明净能量增长。下一候选 NS-135 为独立净收益支付。

- [NS-135：临界源记忆的耗散预算及全部未来响应](NS-135-heat-memory-dissipation-budget-20261128.md) — 统一热-Hodge (L^1_t L^\infty_x) 响应由同源临界耗散控制；按互斥源集合计入未来记忆；真实热分解的条件吸收。NS-136 只查 transport-Hodge 剩余项；解析、未 Lean，不是无条件正则性。

- [NS-136：真实输运-Hodge 多尺度支付障碍](NS-136-transport-hodge-multiscale-obstruction-20261128.md) — 固定动能、真实有限多尺度无旋流父解及小非零旋流扰动否定全空间累计负部统一预算；不否定实际接收者。NS-137 保留带符号接收者；解析、未 Lean。

- [NS-137：真实旋流接收者的跨尺度接替](NS-137-receiver-succession-net-compression-20261128.md) — 固定能量、小旋流和小绝对临界耗散下，真实带符号累计压缩无统一上界；可伴随终端质量下降。改进扣除部分相对耗散的条件吸收，NS-138 检验补偿量上确界。解析、未 Lean。

- [NS-138：局部临界压缩吸收与接替补偿收益](NS-138-local-compensated-compression-20261128.md) — 弱剖面接替相对耗散成本、真实局部吸收及完整单事件 J(xi) 判别；NS-139 查强背景符号，正 J 未实现。手工解析、未 Lean；不改变 Ξ 主目标。

- [NS-139：强压缩完整事件与部分补偿支付障碍](NS-139-strong-compression-complete-event-20261128.md) — Hill 近轴应变的光滑 Euler/正黏性恢复、完整正 J、真实有限接替否定任意固定部分耗散补偿的基本预算统一控制；全扣除的完整接替增量非正。NS-140 查真实净质量，解析未 Lean。

- [NS-140：真实净临界质量膨胀及其局部集中分离](NS-140-critical-swirl-mass-inflation-20261128.md) — 固定能量和指定 N0 的绝对暂态 N 膨胀，可同时保持小环量、小旋流 L³、局部质量与短时耗散；依赖有限复制及 Hill 光滑近轴恢复，解析待独立复核。NS-141 查局部 carrier 与自生成再生；不改变 Ξ 主目标。

- [NS-141：局部自源热响应与分离窗口联合预算](NS-141-local-source-receiver-budget-20261128.md) — 精确局部质量/边界余额、实际同源输运修正、首次跨阈值必要输入、距离三次方交叉热预算及截断核算；NS-142 只查实际同源输运修正。解析未 Lean，不支付 AH source-fibre 或全局 NS。

- [NS-142：实际同源变形形式吸收及自作用闭合](NS-142-actual-source-deformation-absorption-20261128.md) — 真实生成速度的两端点插值、完整同源吸收、仅外部形式前件的联合小阈值；全空间形式预算的基本能量 no-go。NS-143 查源相关外场/局域化。解析未 Lean，不支付全局 NS 或 AH source-fibre。

- [NS-143：外部变形的源相关局域化](NS-143-source-exterior-localization-20261128.md) — 固定轴心球内的无散度外场延拓、实际过渡带与距离加权 Stokes 远场反馈、速度/旋度双端点及条件同源吸收；局部形式、真实 exterior error 的独立支付仍开放。NS-144 查生成涡量尾部与返流支付。手工解析、未 Lean；不改变 Ξ 主目标。

- [NS-144：实际生成涡量截面总变差与 Hardy 径向形式](NS-144-conservative-vorticity-hardy-20261128.md) — 实际守恒型 L¹(dr dz) 源预算、显式三维 Hardy 形式、完整同源绝对功 ≤6√3 Pχ²/ν² 及首次阈值；对原二次消费者去掉外部变形与 E_R 前件（不恢复全速度），附实际外泄/瞬时 Hodge 返流界。NS-145 查旧/外源与 cutoff 直接输入。手工解析、未 Lean；不改变 Ξ 主目标。

- [NS-1—144 阶段复盘](NS-1-144-route-review-20261128.md) — 承重计算重核、Liu／Shahmurov 先例、实际回执当前性纠正、历史重置不免费；NS-145 优先实际外源跨窗口及 cutoff 输入。不改变 Ξ v0.8 主目标，不是新步号或债务结清。
