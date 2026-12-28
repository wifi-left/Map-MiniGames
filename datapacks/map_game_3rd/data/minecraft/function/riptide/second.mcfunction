##
## 激流回旋：每秒逻辑（由 map_main/seconds 在 riptide.state 1..100 时于 parkourworld 调用）
##
execute unless score riptide.state state matches 1..100 run return 0

# 保护与水下呼吸（每秒刷新）：抗性提升 25 防环境/意外伤害，水下呼吸避免水下冲刺溺水
effect give @a[team=riptide] minecraft:resistance 5 25 true
effect give @a[team=riptide] minecraft:water_breathing 5 0 true

# 状态 1：场地加载中
execute if score riptide.state state matches 1 run title @a[team=riptide] actionbar {"color":"gray","text":"激流回旋：场地加载中……"}

# 状态 2：旁观准备倒计时
execute if score riptide.state state matches 2 run scoreboard players remove riptide.prep board 1
execute if score riptide.state state matches 2 if score riptide.prep board matches 1.. run title @a[team=riptide] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"riptide.prep","objective":"board"},"color":"red"},{"text":" 秒后准备开始","color":"gray"}]
execute if score riptide.state state matches 2 if score riptide.prep board matches ..0 run return run function minecraft:riptide/resetover

# 状态 3：冒险模式准备倒计时（固定 5 秒，玻璃围墙仍关闭，计时未开始）
execute if score riptide.state state matches 3 run scoreboard players remove riptide.adprep board 1
execute if score riptide.state state matches 3 if score riptide.adprep board matches 1.. run title @a[team=riptide,gamemode=adventure] actionbar [{"text":"即将在 ","color":"yellow"},{"score":{"name":"riptide.adprep","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]
execute if score riptide.state state matches 3 if score riptide.adprep board matches ..0 run return run function minecraft:riptide/race_start
execute if score riptide.state state matches 3 as @a[team=riptide,gamemode=adventure] at @s run function minecraft:riptide/kit/ensure
execute if score riptide.state state matches 3 as @a[team=riptide,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局准备中 · 旁观中"}

# 状态 4：正式比赛（倒计时、完赛收尾判断、装备补齐与 HUD）
execute if score riptide.state state matches 4 run scoreboard players remove riptide.time board 1
execute if score riptide.state state matches 4 run scoreboard players add riptide.elapsed board 1
execute if score riptide.state state matches 4 if score riptide.time board matches ..0 run return run function minecraft:riptide/over/over
execute if score riptide.state state matches 4 run function minecraft:riptide/step/finish_count
execute if score riptide.state state matches 4 as @a[team=riptide,gamemode=adventure] at @s run function minecraft:riptide/kit/ensure
execute if score riptide.state state matches 4 as @a[team=riptide,gamemode=adventure,tag=riptide.checkpoint] run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"@s","objective":"number"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"riptide.laps","objective":"board"},"color":"yellow"},{"text":" 圈","color":"gray"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"riptide.time","objective":"board"},"color":"aqua"},{"text":"s","color":"aqua"},{"text":" | 检查点 ","color":"gray"},{"text":"✔ 已到达","color":"aqua"}]
execute if score riptide.state state matches 4 as @a[team=riptide,gamemode=adventure,tag=!riptide.checkpoint] run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"@s","objective":"number"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"riptide.laps","objective":"board"},"color":"yellow"},{"text":" 圈","color":"gray"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"riptide.time","objective":"board"},"color":"aqua"},{"text":"s","color":"aqua"},{"text":" | 检查点 ","color":"gray"},{"text":"✖ 未到达","color":"gray"}]
execute if score riptide.state state matches 4 as @a[team=riptide,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}
execute if score riptide.state state matches 4 as @a[team=riptide,gamemode=spectator,tag=riptide.finish] run title @s actionbar [{"text":"✔ 已完赛 · 剩余 ","color":"green"},{"score":{"name":"riptide.time","objective":"board"},"color":"aqua"},{"text":"s","color":"aqua"}]

# 状态 100：结算展示
execute if score riptide.state state matches 100 run title @a[team=riptide] actionbar {"color":"gray","text":"最终排名展示中……"}
