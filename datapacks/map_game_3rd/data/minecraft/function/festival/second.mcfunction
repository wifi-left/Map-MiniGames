##
## 节日游戏：每秒逻辑（由 map_main/seconds/3 在 festival.state 1.. 时调用）
##
execute unless score festival.state state matches 1..100 run return 0

# 全场抗性提升 25，保护玩家不被环境/原版伤害意外扣血（force_damage 仍可扣血）
execute if score festival.state state matches 2..99 run spawnpoint @a[team=festival] 27 32 -375 0 0
execute if score festival.state state matches 2..99 run effect give @a[team=festival] minecraft:resistance 2 25 true

# 状态 1：场地加载中
execute if score festival.state state matches 1 run title @a[team=festival] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score festival.state state matches 2 run scoreboard players remove festival.phase board 1
execute if score festival.state state matches 2 if score festival.phase board matches ..0 run return run function minecraft:festival/resetover
execute if score festival.state state matches 2 if score festival.phase board matches 1.. run title @a[team=festival] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"festival.phase","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]

# 状态 3：总时限倒计时
execute if score festival.state state matches 3 run scoreboard players remove festival.time board 1
execute if score festival.state state matches 3 if score festival.time board matches ..0 run return run function minecraft:festival/over/over
execute if score festival.state state matches 3 run scoreboard players add festival.elapsed board 1

# 春节·红包雨：根据已进行时间刷新生成间隔
execute if score festival.state state matches 3 if score festival.mode board matches 0 run function minecraft:festival/redpacket/second

# 对局中 HUD
execute if score festival.state state matches 3 as @a[team=festival,gamemode=adventure] run function minecraft:festival/hud
execute if score festival.state state matches 3 as @a[team=festival,tag=festival.elim,gamemode=spectator] run title @s actionbar {"color":"gray","text":"已淘汰，等待本场结束"}
execute if score festival.state state matches 3 as @a[team=festival,tag=!festival.elim,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}

# 状态 100：结算展示
execute if score festival.state state matches 100 run title @a[team=festival] actionbar {"color":"gray","text":"最终排名展示中……"}
