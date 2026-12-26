##
## 阳光守卫战：每秒 HUD（行动栏、能量经验等级）与核心血量 BossBar（仅准备/战斗阶段）
##
execute unless score sunward.state state matches 2..3 run return 0
execute store result bossbar minecraft:sunward max run scoreboard players get sunward.core.max state
execute store result bossbar minecraft:sunward value run scoreboard players get sunward.core.hp state
bossbar set minecraft:sunward players @a[tag=sunward.play]
# BossBar 通用信息与核心血量颜色样式
bossbar set minecraft:sunward name [{"text":"☀ 阳光守卫战 ","color":"aqua","bold":true},{"text":"| ","color":"dark_gray"},{"text":"第 ","color":"gray"},{"score":{"name":"sunward.round","objective":"board"},"color":"yellow"},{"text":"/2 轮 ","color":"gray"},{"text":"| ","color":"dark_gray"},{"text":"⏱ ","color":"gray"},{"score":{"name":"sunward.time","objective":"board"},"color":"aqua"},{"text":"s ","color":"gray"},{"text":"| ","color":"dark_gray"},{"text":"核心 ","color":"gold"},{"score":{"name":"sunward.core.hp","objective":"state"},"color":"red"},{"text":"/","color":"gray"},{"score":{"name":"sunward.core.max","objective":"state"},"color":"gray"},{"text":" | ","color":"dark_gray"},{"text":"☀防守 ","color":"green"},{"score":{"name":"sunward.sun","objective":"state"},"color":"green"},{"text":" ","color":"gray"},{"text":"☠进攻 ","color":"red"},{"score":{"name":"sunward.corrupt","objective":"state"},"color":"red"}]
bossbar set minecraft:sunward color green
scoreboard players operation #sunward.bar.hp temp = sunward.core.hp state
scoreboard players operation #sunward.bar.hp temp *= sunward.c.10 board
scoreboard players operation #sunward.bar.thr temp = sunward.core.max state
scoreboard players operation #sunward.bar.thr temp *= sunward.c.3 board
execute if score #sunward.bar.hp temp <= #sunward.bar.thr temp run bossbar set minecraft:sunward color red
execute if score #sunward.bar.hp temp > #sunward.bar.thr temp run bossbar set minecraft:sunward color yellow
scoreboard players operation #sunward.bar.thr temp *= sunward.c.2 board
execute if score #sunward.bar.hp temp > #sunward.bar.thr temp run bossbar set minecraft:sunward color green
data modify storage sunward:tmp actionbar.team set value "红队"
data modify storage sunward:tmp actionbar.color set value "red"
execute as @a[tag=sunward.play,tag=sunward.red] run function minecraft:sunward/macro/actionbar with storage sunward:tmp actionbar
data modify storage sunward:tmp actionbar.team set value "蓝队"
data modify storage sunward:tmp actionbar.color set value "blue"
execute as @a[tag=sunward.play,tag=sunward.blue] run function minecraft:sunward/macro/actionbar with storage sunward:tmp actionbar

# 能量用经验等级显示：防守方=阳光，进攻方=腐化能量
execute store result storage sunward:tmp xp.v int 1 run scoreboard players get sunward.sun state
execute as @a[tag=sunward.play,tag=sunward.def] run function minecraft:sunward/macro/xp with storage sunward:tmp xp
execute store result storage sunward:tmp xp.v int 1 run scoreboard players get sunward.corrupt state
execute as @a[tag=sunward.play,tag=sunward.atk] run function minecraft:sunward/macro/xp with storage sunward:tmp xp
