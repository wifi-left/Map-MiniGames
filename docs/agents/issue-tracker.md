# 问题跟踪：本地 Markdown

本仓库的 issue 与 spec 以 markdown 文件的形式保存在 `.scratch/` 目录中，不使用任何在线仓库。

## 约定

- 每个功能一个目录：`.scratch/<feature-slug>/`
- spec 文件：`.scratch/<feature-slug>/spec.md`
- 每张工单一个文件：`.scratch/<feature-slug>/issues/<NN>-<slug>.md`，从 `01` 开始编号；不要把多张工单合并进同一个文件
- 每个 issue 文件顶部附近用 `Status:` 行记录 triage 状态（角色字符串见 `triage-labels.md`）
- 评论和讨论记录追加到文件末尾的 `## Comments` 标题下

## 当 skill 要求「发布到 issue tracker」

在 `.scratch/<feature-slug>/` 下创建新文件（目录不存在则创建）。

## 当 skill 要求「读取相关工单」

直接读取对应路径的文件。用户通常会直接给出路径或工单编号。

## Wayfinding 操作

供 `/wayfinder` 使用。**map** 是一个文件，每张票对应一个 **child** 文件。

- **Map**：`.scratch/<effort>/map.md`（Notes / Decisions-so-far / Fog 主体）。
- **Child ticket**：`.scratch/<effort>/issues/NN-<slug>.md`，从 `01` 开始编号，正文写问题。`Type:` 行记录工单类型（`research`/`prototype`/`grilling`/`task`）；`Status:` 行记录 `claimed`/`resolved`。
- **Blocking**：顶部附近的 `Blocked by: NN, NN` 行。列出的文件全部 `resolved` 时该工单才算解除阻塞。
- **Frontier**：扫描 `.scratch/<effort>/issues/`，找出未关闭、未阻塞、未认领的文件；编号最小者优先。
- **Claim**：动手前先写 `Status: claimed` 并保存。
- **Resolve**：在 `## Answer` 标题下追加答案，写 `Status: resolved`，然后在 `map.md` 的 `## Decisions so far` 标题下补一条上下文索引（要点 + 链接）。
