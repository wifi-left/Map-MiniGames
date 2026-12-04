##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 统计每支队伍当前的人数（含手动选队已经加入的人；分队时用来找人数最少的队）
scoreboard players set bw.red tick 0
execute as @a[team=bw.red,tag=!GLOBAL.SPEC] run scoreboard players add bw.red tick 1
scoreboard players set bw.blue tick 0
execute as @a[team=bw.blue,tag=!GLOBAL.SPEC] run scoreboard players add bw.blue tick 1
scoreboard players set bw.yellow tick 0
execute as @a[team=bw.yellow,tag=!GLOBAL.SPEC] run scoreboard players add bw.yellow tick 1
scoreboard players set bw.green tick 0
execute as @a[team=bw.green,tag=!GLOBAL.SPEC] run scoreboard players add bw.green tick 1
scoreboard players set bw.orange tick 0
execute as @a[team=bw.orange,tag=!GLOBAL.SPEC] run scoreboard players add bw.orange tick 1
scoreboard players set bw.black tick 0
execute as @a[team=bw.black,tag=!GLOBAL.SPEC] run scoreboard players add bw.black tick 1
scoreboard players set bw.white tick 0
execute as @a[team=bw.white,tag=!GLOBAL.SPEC] run scoreboard players add bw.white tick 1
scoreboard players set bw.pink tick 0
execute as @a[team=bw.pink,tag=!GLOBAL.SPEC] run scoreboard players add bw.pink tick 1
