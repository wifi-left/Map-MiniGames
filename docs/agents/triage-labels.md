# Triage 标签

各 skill 使用五个规范的 triage 角色。本文件把这些角色映射到本仓库实际使用的字符串。

| skill 中的角色      | 本仓库使用的字符串 | 含义                           |
| ------------------- | ------------------ | ------------------------------ |
| `needs-triage`      | `needs-triage`     | 需要维护者评估此 issue         |
| `needs-info`        | `needs-info`       | 等待报告者补充信息             |
| `ready-for-agent`   | `ready-for-agent`  | 已完整描述，可交给 agent 处理  |
| `ready-for-human`   | `ready-for-human`  | 需要人工实现                   |
| `wontfix`           | `wontfix`          | 不会处理                       |

本地 tracker 中，这些字符串记录为 issue 文件顶部的 `Status:` 值。

当某个 skill 提到某个角色（例如「打上 AFK-ready 的 triage 标签」）时，使用上表对应字符串。

如需换用其他词汇，直接修改「本仓库使用的字符串」一列。
