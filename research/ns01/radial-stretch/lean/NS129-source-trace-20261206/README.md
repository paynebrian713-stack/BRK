# NS-129：同源截面预算候选与验收恢复记录

2026-12-06（Asia/Shanghai）。来源 main `61b239280ba03e99d2011e59f09cee01e5412331`（#296），整合基准 `61b239280ba03e99d2011e59f09cee01e5412331`。**新 T 尚未通过 Formal，最新本地源码尚未运行。** 本包保存内部解析组合、修正候选及真实失败/连接阻塞证据，不是新的内核证书。

对任意实际复联合 Schwartz U、逐 z 的真实 U_r(0,z)=0，候选目标由同一 U 构造经典源 H_P=U_rr+3Q_ax+U_zz，轴值 4U_rr+U_zz，保留 S 的实际物理/谱 L² 和 Plancherel 输出；支付正半轴实际 Fourier 算子、真实 U_z 识别，并对每个 r≥0 得到 3‖U_z(r,·)‖²₂≤‖H_P‖²₂ 及 sqrt3/原 sqrt2 范数界。原物理测度 r dr dz、k=2pi xi 和全部零负频率保持。

旧源行与经典源行只在 r>0 相等，已在组合中逐行匹配。完整 S/O 目标和源码重放；R/F 只提取所需子结论并给出实际证明候选，未声称重放整个旧 C/F/B。R 的明确内部源 L² 条件由同一谱源的实际可积性经 Fubini 对几乎每个频率支付，T 外层未添加预算假设。数学组合见[导读](math-guide.md)，边界见[严格自审](self-audit.md)和[一手文献对照](literature-and-scope.md)。

已确认的执行仅为 1 准备、3 Explore：目标已准备；完整候选和 S/O/R 前缀各一次资源中止；R 独立前缀一次未通过，实际发现实平方转复数与复数平方非定义相等的类型问题。该处已统一表示，复源控制实虚部的 API 也按实际 mathlib 改为 MemLp.of_le；这两处本地修正尚未重新编译。诊断刻意 fail，不是证明。所有真实源/日志和阶段计量见[执行史](execution-history.json)。四个已确认 attempt 的已测完成 user CPU 182.633019 秒、charged CPU 182.633019 秒，未知 attempt []；网络/父进程/模型成本未测为 null。限额/SDK 不改，无宿主 Lean。

v4 保存响应超时，CAS 效果未知；随后只读恢复超时并返回 Session terminated。旧部署的只读 SSH 检查另遇 DNS 解析失败，没有重新部署或改动服务。精确工作区、请求 ID、最后确认修订和恢复步骤见[恢复记录](recovery.json)。**准备、旧证书快照和程序复算不能升级 T 为已验收。** 发布时 BRK 当前状态无法刷新；五个前驱证据仅记录接手时的真实 current 快照。

独立脚本直接求原函数导数和积分，65 精确式/15 具体错误对照通过；4 个多项式源、1 个耦合剖面、27 个几何点与16个截面数值诊断分别列出。两个缩放约定明确区分，不改变原论文两独立平方范数渐近。`python verify-export.py --output verification.json` 只核对字节、重放、目标准备和失败记录，**不检查 Lean 证明**；已有 SymPy 可运行 `python independent-audit.py --output rerun.json`。

下一步恢复同一工作区与未知保存，再在原限额下完成 Explore/Formal 并回读真实证据。原三维 U/轴条件/H=Omega_z、原 P02/W/全类上界/三个 minimax 形式链保持开放。eps/K/eta、三消费者/同记录、静态/固定 eps 非统一能量、NS127/Gaussian 和并发 Ξ/Pc 原门保持，本轮新生产支付0。不宣称整篇 Lean/NS、sqrt3 最优、原创性确认或外部同行评议。
