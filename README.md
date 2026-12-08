# ArxivFetch-RL · Qwen3.5-2B-Base 工具调用后训练

我在 arXiv 论文助手上研究一个具体问题：模型学会生成工具调用后，能否根据上一步的执行结果，选对下一步？例如，用户要求核实论文图表并下载另一篇论文时，模型需要按顺序完成两个子任务，还要根据缓存状态判断是否需要下载。

## 实验路线

1. 以 `Qwen/Qwen3.5-2B-Base` 为基座，用多轮工具调用轨迹训练 SFT v2，检查训练数据分布，并用冻结的探针任务观察模型在哪些步骤出错。[数据审计](reports/native_sft_v2/data_audit.md) · [SFT 评测](reports/native_sft_v2/evaluation_report.md)
2. 从 SFT v2 出发比较 GRPO 和 DAPO。除整条轨迹是否成功外，还记录正确的工具调用前缀与已完成的子目标。[训练与评测报告](reports/e2_repair/final/experiment.md)
3. 在相同任务和试次上逐条配对，统计后训练修复了多少次失败，又引入了多少次回退。[评测结果](reports/e2_repair/final/results.json)

## 主要结果

| 模型 | 原任务集严格成功 / 试次 | 新留出集严格成功 / 可评分试次 |
| --- | ---: | ---: |
| SFT v2 | 83/93 | 1/33 |
| GRPO-25 | 78/93 | 2/30 |
| DAPO-25 | 84/93 | 2/36 |
| DAPO-72 | 82/93 | 3/36 |

新留出集包含 12 道题，每题重复 3 次。SFT v2 和 DAPO-72 共同可评分的 33 个试次中，DAPO-72 修复了 2 次失败，回退 0 次。在原任务集上，DAPO-72 比 SFT v2 少成功 1 次。改善集中在少数工作流。

实验环境基于 [AgenticArXiv-RL](https://github.com/Algorineko/AgenticArXiv-RL)。上游代码的版权与许可见 [LICENSE](LICENSE)。

公开版本保留实验配置、评测汇总和逐项指标。原始运行归档保存在本地，报告中的归档校验值对应原始实验文件。
