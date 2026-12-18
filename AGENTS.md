# MiniGames

本仓库的项目规则见 `rules.md`（开工前必读，路径均以该文件位置为基准）。

## Agent skills

### Issue tracker

问题以本地 markdown 文件记录在 `.scratch/<feature>/` 下，不使用在线仓库。见 `docs/agents/issue-tracker.md`。

### Triage labels

使用默认的五个 triage 角色字符串。见 `docs/agents/triage-labels.md`。

### Domain docs

单上下文（single-context）：仓库根目录 `GLOSSARY.md` + `docs/adr/`。见 `docs/agents/domain.md`。

### 编码问题
文件编码 `UTF-8 without BOM`，Windows 下默认使用 `CRLF`。
MC命令文本中换行使用 `\n`