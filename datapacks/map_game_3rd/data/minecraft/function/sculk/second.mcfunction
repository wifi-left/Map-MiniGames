##
## 幽匿潜行：每秒逻辑（由 map_main/second 在 sculk.state 1.. 时调用）
##
execute unless score sculk.state state matches 1..100 run return 0

# 全场抗性 25：抵消原版伤害，怪物/监守者伤害统一由进度检测转为 force_damage 模拟
effect give @a[team=sculk] minecraft:resistance 2 25 true

# 状态 1：场地加载中
execute if score sculk.state state matches 1 run title @a[team=sculk] actionbar {"text":"场地加载中……","color":"gray"}

# 状态 2：准备倒计时
execute if score sculk.state state matches 2 run scoreboard players remove sculk.phase board 1
execute if score sculk.state state matches 2 if score sculk.phase board matches 1.. run title @a[team=sculk] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"sculk.phase","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]
execute if score sculk.state state matches 2 if score sculk.phase board matches ..0 run return run function minecraft:sculk/resetover

# 状态 3..99：对局计时与周期刷新
execute if score sculk.state state matches 3..99 run scoreboard players remove sculk.time board 1
execute if score sculk.state state matches 3..99 if score sculk.time board matches ..0 run function minecraft:sculk/over/over
execute if score sculk.state state matches 3..99 if score sculk.time board matches ..0 run return 0

execute if score sculk.state state matches 3..99 run function minecraft:sculk/second_play

# 状态 100：结算展示
execute if score sculk.state state matches 100 run title @a[team=sculk] actionbar {"text":"最终排名展示中……","color":"gray"}
