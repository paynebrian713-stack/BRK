# 实际 Gaussian 迭代导数平方积分的缩放证书

2026-11-29，提交基准 main 2e4885952eb4921007b4bd53f00e2f953d92fa67。接续[平方矩及正性](NS-128-gaussian-moment-accepted-20261129.md)。

## 精确接受命题

令 A(z)=exp(−z²)、A_l(z)=A(z/l)。实际接受所有 l>0、n∈ℕ：
```lean
∀ (l : ℝ), 0 < l → ∀ n : ℕ, (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) = (l / (l ^ n) ^ 2) * (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-(x ^ 2))) z) ^ 2)
```
导数使用真实 iteratedDeriv，积分使用实轴Lebesgue测度。因子 l/(l^n)^2=l^(1−2n)，n=0、1、2分别给 l、l⁻¹、l⁻³；l=δ⁻⁴时分别为δ⁻⁴、δ⁴、δ¹²。

证明先由Gaussian光滑性及 iteratedDeriv_comp_const_mul 得到 A_l^(n)(z)=l^(−n)A^(n)(z/l)，再对平方积分使用 integral_comp_div，正尺度消除绝对值。没有把导数公式作为假设，未假设待证范数界。

本目标仅认证实际平方积分恒等式，不含 MemLp 或真实 Lp.toLp 范数声明。Bochner integral 的全定义本身不能代替可积性认证；虽然解析上这些Gaussian导数平方可积，本轮没有将那项额外结论写成已获证书。后续须把L²归属及实际导数输入接入，才能称完整范数绑定完成。

## 实际核验链

workspace：ws_cdb32e71e41f411081026d911834eea9；prepare：lean_c3ca2166dc3948a5b6a7851f1c842d57。
首轮prepare在kernel-goal-data-check失败，日志为读取Projection.olean.private失败，日志SHA-256=b419bf7198fe87f0de5a26c09df3bb71433ba90d8032ae3f85a389748da4cb8b。本地随后读到该文件存在且当前只读capability ACL已列出，无法仅凭该失败确定其首次运行时的根因；本会话没有改ACL或改为宿主执行候选。同一目标一次重试后六个prepare阶段实际全部通过，goal-prepared；保留原失败事实。

首次explore lean_8a64572e943649d39524408744d6602c 因换元rewrite未能推断函数参数失败；读实际日志后显式提供平方函数及尺度参数，修订为 a0ed1a9bddfa7fb2ae120f9ccd95cdd7a2f14ac400f94f71ded6034c2d3b5e68。explore lean_8443e11530f74747ae5d1b1ded865581为exploration-compiled；它本身不是证书。

formal：lean_eba257dcd3aa46bfbc4632de85f56310；attempt：attempt_dce2a71fac924e0c82992f4f53a1c08b。实际回读verified-lemma/current=true、acceptance_committed=true、debt_settlement=false，五个正式阶段全部exit_code=0，diagnostics为空。范围仅为新独立数学命题，不替换生产消费者或根债务。

## 源码与证据指纹

已通过read_lean_artifact回读、base64解码并重新核对完整字节SHA-256：
- [Candidate.lean](evidence/gaussian-scaling-20261129/Candidate.lean)：78c09fc482d8c3138e585ab05fa58b3d3042145aec0f8338cb50d0b35cadfad0。
- [FrozenBase.lean](evidence/gaussian-scaling-20261129/FrozenBase.lean)：86f8eda3cc69ced6649d7b794a8142adf141effaf7b34770a1094a870808ad70。

checked_statement为BRKWorkspace.target；回读其冻结定义与上述全称目标一致，非抽象标量替代。
实际公理Classical.choice、Quot.sound、propext；无sorryAx及新增自定义数学公理。

- acceptance evidence identity：2f0ff82d463db06d727042a6dc96916bbe72be9494131520520d47895d068698。
- target digest：80b8ecdc8bdf4b04ea438b5d8e55c13c09a2138a9e546e1cee251e9a1df974b1。
- audit SHA-256（回执提供，未下载完整文件）：20f8cfeba19c9c2b03de3ed236c71e03bf4bfbcc4a8a01f73e51d7007dad38a0。
- verifier fingerprint：79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5。
- Lean4.36.0；Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。
- 正式五阶段日志SHA-256由实际回执返回：
- candidate-build：e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
- candidate-kernel-recheck：c0413d922d71625f4235f08c7186a5ab4b2dc46d0a3396c4dcd8dd64b450c399
- candidate-data-extract-untrusted：e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
- independent-environment-audit：4a6d4012ddc520f1baf0fc53a5d7e610f3e7ad9f95b374890caed8d7890a74dc
- trusted-artifact-kernel-recheck：9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38

formal实测wall=103.34399999999732s、user CPU=24.53125s，不是全部研发成本。只重放候选及冻结模块，未从头重验全部Mathlib；未声称依赖最小化。本轮只逐字节下载两个必要源码，日志阶段状态/哈希来自实际回执，不称完整日志均已下载。

## 范围与下一任务

本轮state/contract/frontier仍为NS_INTERACTION_DEV_V01 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，生产周期瞬时域不变，五根未结。平方矩任务lean_f338474ee9d24c09a6760b466912b4d2本轮回读仍verified-lemma/current=true；旧多项式MemLp证书仍须按现行指纹单独复核，不因本换元目标成功自动升级。

下一有限目标：在现行指纹下将具体A、A′、A″及缩放函数的MemLp2与实际平方积分绑定，再处理D_*、V_*、BV_*等实际包络及P03。不能将本证书称为完整128/129、全论文、独立同行评审、原创性或NS/Ξ债务结清。并发Ξ主轨以最新STATUS为准，本轮只追加静态子任务交接。
