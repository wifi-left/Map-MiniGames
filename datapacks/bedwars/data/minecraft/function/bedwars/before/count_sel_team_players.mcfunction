##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 统计每队已选择的人数（bw.team：1 红 / 2 蓝 / 3 黄 / 4 绿 / 5 橙 / 6 黑 / 7 白 / 8 粉）
scoreboard players set bw.red.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=1}] run scoreboard players add bw.red.1 tick 1
scoreboard players set bw.blue.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=2}] run scoreboard players add bw.blue.1 tick 1
scoreboard players set bw.yellow.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=3}] run scoreboard players add bw.yellow.1 tick 1
scoreboard players set bw.green.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=4}] run scoreboard players add bw.green.1 tick 1
scoreboard players set bw.orange.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=5}] run scoreboard players add bw.orange.1 tick 1
scoreboard players set bw.black.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=6}] run scoreboard players add bw.black.1 tick 1
scoreboard players set bw.white.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=7}] run scoreboard players add bw.white.1 tick 1
scoreboard players set bw.pink.1 tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC,scores={bw.team=8}] run scoreboard players add bw.pink.1 tick 1

scoreboard players set bw.wait.total tick 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC] run scoreboard players add bw.wait.total tick 1

# 每队人数上限 = ceil(等待人数 / 请求的队伍数)
# 满编模式按最多 8 队估算（地图实际可能更少，开局会按地图上限再分配）
scoreboard players set tmp.team.n board 4
execute if score bw.teamcount state matches 2 run scoreboard players set tmp.team.n board 2
execute if score bw.teamcount state matches 8 run scoreboard players set tmp.team.n board 8
execute if score bw.teamcount state matches -1 run scoreboard players set tmp.team.n board 8

scoreboard players operation bw.wait.perteammax tick = bw.wait.total tick
scoreboard players operation bw.wait.perteammax2 tick = bw.wait.total tick
scoreboard players operation bw.wait.perteammax tick /= tmp.team.n board
scoreboard players operation bw.wait.perteammax2 tick %= tmp.team.n board
execute unless score bw.wait.perteammax2 tick matches 0 run scoreboard players add bw.wait.perteammax tick 1
