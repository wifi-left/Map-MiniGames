##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players reset @s

# 边界：只要求爆炸中心在游戏区域内，不留额外余量
execute store result score @s bw.tmp.x run data get entity @s Pos[0] 100
execute store result score @s bw.tmp.y run data get entity @s Pos[1] 100
execute store result score @s bw.tmp.z run data get entity @s Pos[2] 100
scoreboard players set @s bw.tmp.ok 0
execute if score @s bw.tmp.x matches -49200..-11600 if score @s bw.tmp.y matches -6400..12000 if score @s bw.tmp.z matches 152100..189900 run scoreboard players set @s bw.tmp.ok 1
execute if score @s bw.tmp.ok matches 1 run function cmdtnt:tntpick
execute if score @s bw.tmp.ok matches 0 as @p[distance=..8] run tellraw @s ["§c爆炸中心在游戏区域外，TNT 爆炸已取消"]
kill @s
