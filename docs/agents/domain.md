# 领域文档（Domain Docs）

各工程 skill 在探索代码库时应如何消费本仓库的领域文档。

## 探索前先读这些

- 仓库根目录的 **`GLOSSARY.md`**；或
- 如果存在仓库根目录的 **`GLOSSARY-MAP.md`**：它指向每个上下文各自的 `GLOSSARY.md`，读取与当前主题相关的那些文件。
- **`docs/adr/`**：读取与你即将改动的区域相关的 ADR。多上下文仓库还应检查 `src/<context>/docs/adr/` 中按上下文划分的决策。

这些文件不存在时**静默跳过**。不要提示缺失，也不要主动建议创建。`/domain-modeling` skill（经由 `/grill-with-docs` 和 `/improve-codebase-architecture` 使用）会在术语或决策真正确定时按需创建它们。

## 文件结构

单上下文仓库（绝大多数仓库）：

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── datapacks/
```

多上下文仓库（根目录存在 `GLOSSARY-MAP.md`）：

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← 系统级决策
└── datapacks/
    ├── map_all/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                  ← 上下文级决策
    └── map_game_2nd/
        ├── GLOSSARY.md
        └── docs/adr/
```

## 使用术语表中的词汇

当你的输出需要命名一个领域概念时（issue 标题、重构提案、假设、测试名称等），使用 `GLOSSARY.md` 中定义的术语，不要漂移到术语表明确避免的同义词。

如果你需要的概念还不在术语表中，这是一个信号：要么你在发明项目不使用的语言（重新考虑），要么存在真实的空缺（记录下来交给 `/domain-modeling`）。

## 标注 ADR 冲突

如果你的输出与现有 ADR 相矛盾，明确指出来，而不是悄悄覆盖：

> _与 ADR-0007（event-sourced orders）矛盾，但值得重新讨论，因为……_
