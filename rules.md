# 开工前必读

1. 本项目比较大，阅读时请优先仅阅读相关文件。

2. **本项目版本对应的mc版本写在** `./mcversion.txt` 中（以此为**唯一**标准）。

3. 若不清楚命令相关，请参考其他文件以及Minecraft Wiki页面。
   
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

15. 支持Macros，Macros调用详见命令`/function`：
    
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
21. 文件编码 `UTF-8 without BOM`，Windows 下默认使用 `CRLF`。