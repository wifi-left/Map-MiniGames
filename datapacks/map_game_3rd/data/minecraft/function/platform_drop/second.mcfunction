##
## 掉落：每秒逻辑（由 map_main/second 在 platform_drop.state 1.. 时调用）
##
execute unless score platform_drop.state state matches 1..100 run return 0

# 全场抗性提升 25：防止摔落伤害
effect give @a[team=platform_drop] minecraft:resistance 2 25 true

# 状态 1：场地加载中
execute if score platform_drop.state state matches 1 run title @a[team=platform_drop] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score platform_drop.state state matches 2 run scoreboard players remove platform_drop.phase board 1
execute if score platform_drop.state state matches 2 if score platform_drop.phase board matches 1.. run title @a[team=platform_drop] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"platform_drop.phase","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]
execute if score platform_drop.state state matches 2 if score platform_drop.phase board matches ..0 run return run function minecraft:platform_drop/resetover

# 状态 3..99：倒计时与 HUD
execute if score platform_drop.state state matches 3..99 run scoreboard players remove platform_drop.time board 1
execute if score platform_drop.state state matches 3..99 if score platform_drop.time board matches ..0 run return run function minecraft:platform_drop/over/over
execute if score platform_drop.state state matches 3..99 as @a[team=platform_drop,scores={platform_drop.color=1..16},gamemode=adventure] run function minecraft:platform_drop/color/hud_play
execute if score platform_drop.state state matches 3..99 as @a[team=platform_drop,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}

# 状态 100：结算展示
execute if score platform_drop.state state matches 100 run title @a[team=platform_drop] actionbar {"color":"gray","text":"最终排名展示中……"}
