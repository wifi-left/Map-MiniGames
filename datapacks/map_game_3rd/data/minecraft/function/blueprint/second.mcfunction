##
## 蓝图筑造：每秒逻辑（由 map_main/second 在 blueprint.state 1.. 时调用）
##
execute unless score blueprint.state state matches 1..100 run return 0

# 非战斗安全保护与常驻急迫 IV
effect give @a[team=blueprint] minecraft:resistance 2 25 true
effect give @a[team=blueprint,gamemode=adventure] minecraft:haste 2 3 true
effect give @a[team=blueprint,gamemode=adventure] minecraft:jump_boost 2 4 true
execute if score blueprint.state state matches 3 as @a[tag=blueprint.wave] run function blueprint/tick/prune
execute if score blueprint.state state matches 3 as @a[team=blueprint,gamemode=adventure] run function blueprint/station/overflow_self

# 换算显示秒数（向上取整）
scoreboard players operation blueprint.hud.raw board = blueprint.phase board
execute if score blueprint.state state matches 3 run scoreboard players operation blueprint.hud.raw board = blueprint.time board
scoreboard players add blueprint.hud.raw board 19
scoreboard players set blueprint.tmp.20 temp 20
scoreboard players operation blueprint.hud.sec board = blueprint.hud.raw board
scoreboard players operation blueprint.hud.sec board /= blueprint.tmp.20 temp

# 状态 1：场地加载中
execute if score blueprint.state state matches 1 run title @a[team=blueprint] actionbar {"text":"场地加载中……","color":"gray"}

# 状态 2：开局准备倒计时
execute if score blueprint.state state matches 2 run title @a[team=blueprint] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"blueprint.hud.sec","objective":"board"},"color":"red"},{"text":" s 后开始 | 留意参考区样板","color":"gray"}]

# 状态 3：上场玩家 HUD（剩余时间 / 完成数 / 当前样板序号）与旁观 HUD
execute if score blueprint.state state matches 3 as @a[team=blueprint,tag=blueprint.wave] run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"blueprint.wave","objective":"board"},"color":"gold"},{"text":" 波 | 剩余 ","color":"gray"},{"score":{"name":"blueprint.hud.sec","objective":"board"},"color":"red"},{"text":"s | 完成 ","color":"gray"},{"score":{"name":"@s","objective":"blueprint.done"},"color":"green"},{"text":" | 当前样板 #","color":"gray"},{"score":{"name":"@s","objective":"blueprint.sample"},"color":"yellow"}]
execute if score blueprint.state state matches 3 as @a[team=blueprint,tag=!blueprint.wave] run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"blueprint.wave","objective":"board"},"color":"gold"},{"text":" 波进行中 | 剩余 ","color":"gray"},{"score":{"name":"blueprint.hud.sec","objective":"board"},"color":"red"},{"text":"s | 旁观/等待中","color":"gray"}]

# 状态 4：波次间过渡
execute if score blueprint.state state matches 4 run title @a[team=blueprint] actionbar [{"text":"过渡阶段 ","color":"yellow"},{"score":{"name":"blueprint.hud.sec","objective":"board"},"color":"red"},{"text":" s 后开始下一阶段","color":"gray"}]

# 状态 100：最终排名展示
execute if score blueprint.state state matches 100 run title @a[team=blueprint] actionbar {"text":"最终成绩展示中……","color":"gray"}
