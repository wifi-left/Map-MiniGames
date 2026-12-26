# 开工前必读

1. 本项目比较大，阅读时请优先仅阅读相关文件。

2. **本项目版本对应的mc版本写在** `./mcversion.txt` 中（以此为**唯一**标准）。

3. 若不清楚命令相关，请参考其他文件以及Minecraft Wiki页面。
   
   - **MCP 工具**：若当前环境提供 `mc-java-command-query` 的 MCP 工具（仅在工具可用时使用，不可用就按下面的方式直接查 wiki），可用它查询命令语法和 wiki 条目；其数据同样来自 zh.minecraft.wiki，但只保证最新 Java 版，需以 `./mcversion.txt` 的版本为准，查到结果后按第 5 条写入 `./wiki_cache` 缓存。
   
   - 命令：`https://minecraft.wiki/w/Commands/<命令名称>` 例如：`https://minecraft.wiki/w/Commands/item`
   
   - 物品/方块/实体/进度/战利品/...：`https://minecraft.wiki/w/<条目>` 比如：`https://minecraft.wiki/w/Villager`
   
   - wiki支持`mediawiki API`

4. 有不确定的请一定询问用户而不是自己抉择。

5. 文档缓存可以保存在`./wiki_cache`，在访问前先看看是否存在缓存。如果没有，可以访问后写入缓存方便以后使用。

6. 以上文件路径均以当前`agent.md`位置作为参考。

7. 不要自动下载客户端/服务端进行测试，如需测试，你可以告知用户让用户进行测试校验。

8. 参考现有代码风格，尽量使用现成的API进行（`utils:xxx`）

9. 公共计分板：`state`存储状态（记得加前缀比如`bw.xxx`）；`board` 存储临时状态/数据；`temp` 存放临时使用的数据（用后默认在本次父调用全部命令执行完毕后数值无效，不需要手动清理）

10. 游戏状态：【计分板：`state`；对象：`<gameid>.state`比如`bw.state`】

11. 通用：`tick.mcfunction`每tick执行；`second.mcfunction`每秒执行）

12. 写注释使用中文

13. 对于生物（**非玩家**）计分板使用后记得在生物死亡时清除其计分板项目避免污染计分板。

14. 玩家无法用 `/data` 修改NBT，存储时间较长的数据仅能存储在计分板的**新计分板项目**上；对于临时使用，如获取玩家位置，可以考虑使用函数+共有名字+`temp`计分板，比如获取坐标：
    
    ```mcfunction
    execute store result score temp.x temp run data get entity @s Pos[0]
    ```

15. **Macros 使用约束**：少用/不用 Macros，优先枚举展开；仅当枚举项目超过 20 项或无法实现时才使用 Macros。Macros调用详见命令`/function`：
    
    ### Macros
    
    Functions can include macro lines, lines preceded by `$`. Macro lines act similar to normal commands but can reference the compound [NBT](https://minecraft.wiki/w/NBT "NBT") tag provided when invoking the function with the `/[function](https://minecraft.wiki/w/Commands/function "Commands/function")` command. Values from this compound tag can be referenced with their associated key by using `$(<*key*>)` anywhere in the macro line.
    
    Macro lines are evaluated each time before the function executes, substituting the variable specifications with the associated values and parsing the resulting command. The compound tag provided must contain one entry for each variable used in the macro function, but may contain entries not referenced by the macro function. If any variables are not provided, or any commands evaluated from macro lines are unparseable, the entire function is not invoked and no commands in it run.
    
    Valid characters for a `<*key*>` are:
    
    - `a-z`
    - `A-Z`
    - `0-9`
    - `_`
    
    Tags in the compound tag can be of any type. The method in which the values are inserted vary by type:
    
    - For strings, the value of the string is inserted directly. (That is, without the quotes.)
    - For all numeric types, the value is converted to plain text.
      - The type suffix is not included. (For example, `10b` is converted to `10`)
      - The number is rounded to a maximum of 15 fraction digits.
      - `true` and `false` are equivalent to `1b` and `0b`, so they are converted to `1` and `0` respectively.
    - For lists, compound tags, and the array types, the canonical SNBT representation is used.
    
    For example, running the command:
    
    function foo:bar {key_1:"Example String", key_2:10}
    
    With the function foo:bar being:
    
    say This is a normal non-macro command where $(key_1) does not work
    $say This is a macro line, using $(key_1)!
    $teleport @s ~ ~$(key_2) ~
    
    Would teleport you 10 blocks up, as well as show in chat the following:
    
    [Steve] This is a normal non-macro command where $(key_1) does not work
    [Steve] This is a macro line, using Example String!
    
    Macro functions can also harness stored [NBT](https://minecraft.wiki/w/NBT "NBT") data using the `with` instruction that may follow the function name. The argument succeeding `with` must specify a NBT source (a block, entity, or [command storage](https://minecraft.wiki/w/Command_storage "Command storage")) followed by the [NBT path](https://minecraft.wiki/w/NBT_path "NBT path") of a compound tag.
    
    For example:
    
    execute as @p run function foo:bar2 with entity @s SelectedItem
    
    And the function foo:bar2 is:
    
    $say The player running this function is holding $(count) items with ID $(id)!
    
    ### Returning
    
    A function can be forcibly stopped by a `/[return](https://minecraft.wiki/w/Commands/return "Commands/return")` command. Following a `/[execute](https://minecraft.wiki/w/Commands/execute "Commands/execute") (if|unless) ... run` or a forking `/[execute](https://minecraft.wiki/w/Commands/execute "Commands/execute")` command that may [terminate](https://minecraft.wiki/w/Commands/execute#Subcommands_and_forking "Commands/execute"), a `/[return](https://minecraft.wiki/w/Commands/return "Commands/return")` command can be restricted to only execute under certain conditions. With this, under different conditions a function can stop at different lines, thus achieving more complex behaviors.
    
    After execution, the function can return a **return value** and a **successfulness**. The return value is an integer, and the successfulness is failure or success. If no `/[return](https://minecraft.wiki/w/Commands/return "Commands/return")` command is executed in the function, the function is a **void function** that does not return any return value or successfulness. With `/[return](https://minecraft.wiki/w/Commands/return "Commands/return")` executed, the function is stopped and its return value and successfulness are set.
    
    If the function is called by a `/[function](https://minecraft.wiki/w/Commands/function "Commands/function")` command, its return value and successfulness is returned to the `/[function](https://minecraft.wiki/w/Commands/function "Commands/function")` command. See also `/[function](https://minecraft.wiki/w/Commands/function "Commands/function")` article for the details.
    
    If the function is called by a `/[execute](https://minecraft.wiki/w/Commands/execute "Commands/execute") if function` command, its return value is checked whether it is not `0`.
16. 实用工具脚本写入 `./debug/scripts/`; 工具存放在 `./debug/tools/`
17. 一些提示信息（包括一些通用API代码）：`./note.md`
18. `scoreboard players operation <name> <objective> <op> <name> <objective>` 必须有objective，**不支持**纯数字。解决方法：使用临时计分板，例如：
    ```mcfunction
    scoreboard players set 20 temp 20
    scoreboard players operation bw.em.second board /= 20 temp
    ```

19. MC 队伍（team）**不由 setup 或游戏函数自动创建/删除**（不要执行 `team add` / `team remove`），所需队伍由用户手动在游戏内创建；**允许修改队伍属性**（如 `team modify <队伍> friendlyFire false/true` 等）。游戏函数只使用已存在的队伍（如 `team join`）与标签区分阵营。新游戏所需队伍名需在 spec / 实现说明中列明。
20. 命令 `/compute` 可以计算 sin/cos 等，详情：`https://zh.minecraft.wiki/w/%E5%91%BD%E4%BB%A4/compute` 和 `https://zh.minecraft.wiki/w/%E6%95%B0%E5%80%BC%E6%8F%90%E4%BE%9B%E5%99%A8`
21. **队伍只在实际实施某款游戏时创建，不在规划/spec 阶段提前创建，也不要维护一个提前创建所有规划游戏队伍的全局函数**（并非所有规划游戏都会被实施）。各游戏 spec 必须写明本游戏所需队伍名，并提醒“实施时创建属于本游戏的队伍”：届时在 `./datapacks/develop/data/minecraft/function/dev/temp/` 下新建**本游戏自己的**队伍创建函数（函数名/文件不固定，可按游戏命名），由用户手动执行该函数命令创建；setup / 游戏函数中仍不得执行 `team add` / `team remove`。队伍属性约定：
    - `friendlyFire false`（除非玩法明确要求友伤）；
    - `collisionRule never`（除非玩法明确要求碰撞）；
    - 颜色默认从 `aqua`、`gold`、`gray` 中选择（特殊玩法要求如红/蓝阵营可用对应颜色），**不得与现有 `sidebar.team.<颜色>` 使用的颜色相撞**（当前已使用 `dark_gray`、`dark_red`、`dark_purple`）；
    - 前缀模板：`[{text:"[G] ",color:gold},{text:"游戏名",color:<合适颜色>},{text:" | ",color:dark_gray}]`，其中 `[G]` 固定代表 Game；前缀与属性统一在创建函数中维护。
    - 新增或修改队伍后，必须在交付说明中告知用户执行对应的队伍创建函数命令。
22. 新游戏模板：通用模板放置在`.\debug\sample`。`tick.mcfunction`和`second.mcfunction` 需要从 `main.mcfunction` 和 `seconds/x.tick`(x可以为1-4) 调用，仅在游戏活跃时才调用（参考这几个文件里判断游戏状态调用对应函数的代码）
23. 进度/物品谓词中匹配 `minecraft:custom_data` 时，**JSON 中的数值与 NBT 中的数值不对等**（直接写 JSON 数字可能匹配不到物品上的 NBT 数值）；因此可以改用带引号的 NBT 字符串来匹配，例如：
    ```json
    "minecraft:custom_data": "{auction_bid: 10}"
    ```
    - JSON 的 `true` / `false` 能正确对等 NBT 的 `1b` / `0b`；
    - 字符串字段也没问题（如 `{"hide_use":"repair"}`与`"{hide_use:\"repair\"}"`均可）；
    - 需要同时匹配多个字段时，把字段全部写进同一个带引号的 NBT 字符串中。
24. 展示实体问题：物品展示实体一般是中心对齐（但y坐标可能不是中心，取决于Item Display类型）。方块展示实体是角落对齐，推荐 `transform` 增加 `-0.5 -0.5 -0.5`(变成了中心位置) 或者坐标 `align xyz`。文本展示实体一般也是中心对齐（文本条中心位置）。
25. 高版本的文本组件均使用SNBT。不再需要外加引号。例如：{CustomName:{text:"你好"}}
26. **抗性提升 25 不免疫 `force_damage`**：玩家在抗性提升 25（resistance 25）状态下，使用 `/damage <目标> <数值> minecraft:force_damage` 仍然可以正常扣血。需要保护玩家免受伤但不影响模拟扣血时，可保留常驻抗性提升 25 并统一使用 `force_damage` 结算（不要误以为抗性 25 会让 force_damage 失效）。
27. 快速上手清单：`docs/onboarding.md`