##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute as @e[tag=bw.bed.beds] at @s run setblock ~ ~ ~ air
# 床状态同步为「已破坏」：重生判定 / 床破坏检测都只看 bd.<队>
scoreboard players reset bd.red state
scoreboard players reset bd.blue state
scoreboard players reset bd.yellow state
scoreboard players reset bd.green state
scoreboard players reset bd.orange state
scoreboard players reset bd.black state
scoreboard players reset bd.white state
scoreboard players reset bd.pink state

