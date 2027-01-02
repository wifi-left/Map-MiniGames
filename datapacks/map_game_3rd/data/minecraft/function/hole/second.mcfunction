##
## 洞洞墙：每秒逻辑（由 map_main/seconds/4 在 hole.state 1.. 时调用）
##
execute unless score hole.state state matches 1..100 run return 0

execute if score hole.state state matches 2..99 run spawnpoint @a[team=hole] -726 -53 279 180 0

# 全场抗性提升 25 + 抗火：保护玩家不被环境/岩浆/摔落意外伤害（模拟扣命不使用原版血量）
execute if score hole.state state matches 2..99 run effect give @a[team=hole] minecraft:resistance 2 25 true
execute if score hole.state state matches 2..99 run effect give @a[team=hole] minecraft:invisibility 2 25 true
execute if score hole.state state matches 2..99 run effect give @a[team=hole] minecraft:fire_resistance 2 0 true

# 状态 1：场地加载中
execute if score hole.state state matches 1 run title @a[team=hole] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score hole.state state matches 2 run scoreboard players remove hole.phase tick 1
execute if score hole.state state matches 2 if score hole.phase tick matches ..0 run return run function minecraft:hole/resetover
execute if score hole.state state matches 2 if score hole.phase tick matches 1.. run title @a[team=hole] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"hole.phase","objective":"tick"},"color":"red"},{"text":" 秒后开始","color":"gray"}]


# 临时调试速度倒计时（每秒）
execute if score hole.state state matches 3 if score hole.temp.active board matches 1 run scoreboard players remove hole.temp.left board 1
execute if score hole.state state matches 3 if score hole.temp.active board matches 1 if score hole.temp.left board matches ..0 run function minecraft:hole/temp_speed_end

# 状态 3：总时限倒计时 + HUD
execute if score hole.state state matches 3 run scoreboard players remove hole.time tick 1
execute if score hole.state state matches 3 if score hole.time tick matches ..0 run return run function minecraft:hole/over/over
execute if score hole.state state matches 3 run scoreboard players add hole.elapsed tick 1

# 120 秒后开启 PvP（只击退；抗性提升 25 已全场刷新）
execute if score hole.state state matches 3 if score hole.elapsed tick matches ..119 run team modify hole friendlyFire false
execute if score hole.state state matches 3 if score hole.elapsed tick matches 120.. if score hole.pvp.on board matches 0 run function minecraft:hole/pvp_on


execute if score hole.state state matches 3 as @a[team=hole,gamemode=adventure] run function minecraft:hole/hud
execute if score hole.state state matches 3 as @a[team=hole,tag=hole.out,gamemode=spectator] run title @s actionbar {"color":"gray","text":"已淘汰，等待本场结束"}
execute if score hole.state state matches 3 as @a[team=hole,tag=!hole.out,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}

# 状态 100：结算展示
execute if score hole.state state matches 100 run title @a[team=hole] actionbar {"color":"gray","text":"最终排名展示中……"}
