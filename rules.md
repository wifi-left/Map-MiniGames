# MiniGames 项目规则（开工前必读）

> 本文件中的路径均以本文件所在目录（仓库根目录）为基准。有不确定的请一定询问用户，不要自行决定。

## 一、文档与资料

1. 本项目比较大，阅读时请优先只阅读相关文件。

2. 本项目对应的 MC 版本写在 `./mcversion.txt` 中（以此为**唯一**标准）。

3. 命令与游戏机制先查 `./wiki_cache` 是否已有缓存；没有则查 Minecraft Wiki，查到后可写入 `./wiki_cache` 方便以后使用：
   - **MCP 工具**：若当前环境提供 `mc-java-command-query` 的 MCP 工具（仅在工具可用时使用，不可用就按下面的方式直接查 wiki），可用它查询命令语法和 wiki 条目；其数据同样来自 zh.minecraft.wiki，但只保证最新 Java 版，需以 `./mcversion.txt` 的版本为准。
   - 命令：`https://minecraft.wiki/w/Commands/<命令名称>`，例如 `https://minecraft.wiki/w/Commands/item`
   - 物品/方块/实体/进度/战利品等：`https://minecraft.wiki/w/<条目>`，例如 `https://minecraft.wiki/w/Villager`
   - Wiki 支持 MediaWiki API。

4. 实用工具脚本写入 `./debug/scripts/`；工具存放在 `./debug/tools/`。

5. 一些提示信息（包括通用 API 代码）见 `./note.md`；快速上手清单见 `docs/onboarding.md`。

6. 不要自动下载客户端/服务端进行测试；如需测试，可以告知用户让用户进行测试校验。

## 二、编码约定

7. 参考现有代码风格，尽量使用现成的 API（`utils:xxx`）。

8. 写注释使用中文。

9. 文件编码为 UTF-8 without BOM，Windows 下默认使用 CRLF；MC 命令文本中换行使用 `\n`。

10. **Macros 使用约束**：少用/不用 Macros，优先枚举展开；仅当枚举项目超过 20 项或无法实现时才使用 Macros。语法（`$` 宏行、`$(key)` 替换、`with` 传入 NBT、`/return`）详见 [`Commands/function`](https://minecraft.wiki/w/Commands/function)，英文原文缓存在 `./wiki_cache/macros.md`。

11. 通用入口：`tick.mcfunction` 每 tick 执行；`second.mcfunction` 每秒执行。`tick.mcfunction` 和 `second.mcfunction` 需要从 `main.mcfunction` 和 `seconds/x.tick`（x 可为 1-4）调用，仅在游戏活跃时才调用（参考这些文件中判断游戏状态调用对应函数的代码）。

12. 高版本的文本组件均使用 SNBT，不需要外加引号，例如 `{CustomName:{text:"你好"}}`。
13. 新游戏可参考代码：新游戏模板 `./debug/sample`、`elytra`（竞速，优先完成者获胜）、`fishing`（比分多少，分最高获胜）、`pigfight`与`jumpice`（最后留下的获胜）。请尽可能参考上述游戏的代码风格与逻辑。

## 三、命令与实现注意

1. `scoreboard players operation <name> <objective> <op> <name> <objective>` 必须有 objective，**不支持**纯数字。解决方法：使用临时计分板，例如：
    ```mcfunction
    scoreboard players set 20 temp 20
    scoreboard players operation bw.em.second board /= 20 temp
    ```

2. 命令 `/compute` 可以计算 sin/cos 等，详情：[`/compute`](https://zh.minecraft.wiki/w/%E5%91%BD%E4%BB%A4/compute) 和 [数值提供器](https://zh.minecraft.wiki/w/%E6%95%B0%E5%80%BC%E6%8F%90%E4%BE%9B%E5%99%A8)。

3. 玩家无法用 `/data` 修改 NBT，存储时间较长的数据仅能存储在计分板的**新计分板项目**上；临时使用（如获取玩家位置）可考虑使用函数 + 公共名字 + `temp` 计分板，例如获取坐标：
    ```mcfunction
    execute store result score temp.x temp run data get entity @s Pos[0]
    ```

4. **抗性提升 25 不免疫 `force_damage`**：玩家在抗性提升 25（resistance 25）状态下，使用 `/damage <目标> <数值> minecraft:force_damage` 仍然可以正常扣血。需要保护玩家免受伤但不影响模拟扣血时，可保留常驻抗性提升 25 并统一使用 `force_damage` 结算（不要误以为抗性 25 会让 force_damage 失效）。

5. 进度/物品谓词JSON中匹配 `minecraft:custom_data` 时，**JSON 中的数值与 NBT 中的数值不对等**（直接写 JSON 数字可能匹配不到物品上的 NBT 数值）；因此可以改用带引号的 NBT 字符串来匹配，例如：
    ```json
    "minecraft:custom_data": "{auction_bid: 10}"
    ```
    - JSON 的 `true` / `false` 能正确对等 NBT 的 `1b` / `0b`；
    - 字符串字段也没问题（如 `{"hide_use":"repair"}` 与 `"{hide_use:\"repair\"}"` 均可）；
    - 需要同时匹配多个字段时，把字段全部写进同一个带引号的 NBT 字符串中。

6. 展示实体问题：物品展示实体一般是中心对齐（但 y 坐标可能不是中心，取决于 Item Display 类型）。方块展示实体是角落对齐，推荐 `transform` 增加 `-0.5 -0.5 -0.5`（变成了中心位置）或者坐标 `align xyz`。文本展示实体一般也是中心对齐（文本条中心位置）。

7. 非玩家的生物数据可以存储在生物 NBT 的 `data` 路径下。

8. 不要用 `cleartags` 作为游戏清理钩子：其仅作为清理玩家标签和计分板使用，**禁止调用任何游戏流程函数**。请认为**只有玩家掉线且游戏已经结束后回到服务器**才会调用此，此仅作为 fallback 清理玩家多余数据。`cleartags` 中不放物品、药水效果清理，默认返回大厅会自动清理所有物品与药水效果。

## 四、计分板与数据

1. 公共计分板：
    - `state`：存储状态（记得加前缀，比如 `bw.xxx`）；
    - `board`：存储临时状态/数据；
    - `temp`：存放临时使用的数据（用后默认在本次父调用全部命令执行完毕后数值无效，不需要手动清理）；
    - `number`：公用单独小游戏排序/积分计分板，可用于该局的分数存储/排名等。默认情况下不要新增计分板，直接使用这个即可；注意：清除 `number` 分数时请只清除当前游戏队伍的，不要全部重置，**避免影响其他游戏**；此计分板会在**返回大厅自动清理**。此计分板一般不会与其他游戏冲突——只要各游戏只管自己队伍的数据即可（小游戏合集等会内嵌其他小游戏的情况除外）。

2. 游戏状态：计分板 `state`，对象 `<gameid>.state`，比如 `bw.state`。

3. **少或者不增加新的计分板**；也可以考虑**临时计分板**：只在游戏启动后添加，结束后删除。询问用户怎么处理需要的计分板数据，一定要重新询问，让用户决定是否添加计分板/复用某个已有计分板。`state` 和 `board` 禁存玩家和实体数据（实体请考虑用实体自身的data属性存储）

4. 对于生物（**非玩家**）计分板，使用后记得在生物死亡时清除其计分板项目，避免污染计分板。

## 五、队伍

1. 队伍（team）**不由 setup 或游戏函数自动创建/删除**（不要执行 `team add` / `team remove`），所需队伍由用户手动在游戏内创建；**允许修改队伍属性**（如 `team modify <队伍> friendlyFire false` 等）。游戏函数只使用已存在的队伍（如 `team join`）与标签区分阵营。新游戏所需队伍名需在 spec / 实现说明中列明。

2. **队伍只在实际实施某款游戏时创建**，不在规划/spec 阶段提前创建，也不要维护一个提前创建所有规划游戏队伍的全局函数（并非所有规划游戏都会被实施）。各游戏 spec 必须写明本游戏所需队伍名，并提醒“实施时创建属于本游戏的队伍”：届时在 `./datapacks/develop/data/minecraft/function/dev/temp/` 下新建**本游戏自己的**队伍创建函数（函数名/文件不固定，可按游戏命名），由用户手动执行该函数命令创建；setup / 游戏函数中仍不得执行 `team add` / `team remove`。队伍属性约定：
    - `friendlyFire false`（除非玩法明确要求友伤）；
    - `collisionRule never`（除非玩法明确要求碰撞）；
    - 颜色默认从 `aqua`、`gold`、`gray` 中选择（特殊玩法要求如红/蓝阵营可用对应颜色），**不得与现有 `sidebar.team.<颜色>` 使用的颜色相撞**（当前已使用 `dark_gray`、`dark_red`、`dark_purple`）；
    - 前缀模板：`[{text:"[G] ",color:gold},{text:"游戏名",color:<合适颜色>},{text:" | ",color:dark_gray}]`，其中 `[G]` 固定代表 Game；前缀与属性统一在创建函数中维护；
    - 新增或修改队伍后，必须在交付说明中告知用户执行对应的队伍创建函数命令。
