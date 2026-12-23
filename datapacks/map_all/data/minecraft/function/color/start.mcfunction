##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
forceload add 76 115 -57 52

fill -5 17 77 30 17 112 glass

title @a[team=wait.color] title [{"text":"色盲派对","color":"#009966","bold": true}]
title @a[team=wait.color] subtitle ["\u00a7rShine your eyes !"]
tellraw @a[team=wait.color] ["\n§6    游戏开始！方块将在§e3§6秒后开始变化！ ","\n"]
tp @a[team=wait.color] 13 18 95
execute as @a[team=wait.color] positioned 13 18 95 run spreadplayers 13 95 0 16 under 22 false @s
execute as @a[team=wait.color] at @s run playsound entity.player.levelup player @s 11 17 93 1 1 1
team join play.color @a[team=wait.color]
scoreboard players set color.state state 1
# 新的一局：轮数计数器清零（第一回合的 summon 里会 +1）
scoreboard players set color.round tick 0

## PVP：新开一局先关闭；减少预算用完后，再等 color.pvp.after 轮（默认 3）开启
team modify play.color friendlyFire false
scoreboard players set color.pvp.on state 0
scoreboard players set color.pvp.count state 0
execute unless score color.pvp.after state matches 1.. run scoreboard players set color.pvp.after state 3
# 校验并补齐颜色设置（未设置时避免 tt/tre 为 0）
execute unless score color.time state matches 4..18 run scoreboard players set color.time state 10
execute if score color.maxtime state matches ..0 run scoreboard players set color.maxtime state 5
execute if score color.maxtime state >= color.time state run scoreboard players operation color.maxtime state = color.time state
execute if score color.maxtime state >= color.time state run scoreboard players remove color.maxtime state 1
execute unless score color.dec state matches 1..30 run scoreboard players set color.dec state 2
# 清理旧预测临时计分（预测逻辑已移除）
scoreboard players reset #color.pred.tt board
scoreboard players reset #color.pred.tre board
scoreboard players reset #color.pred.dec board
scoreboard players reset #color.pred.mod board
schedule clear minecraft:color/summon
schedule function minecraft:color/summon 3s
scoreboard players operation color.tt tick = color.time state
scoreboard players operation color.tre tick = color.maxtime state
tellraw @a[team=play.color] ["§c§l 注意！！！ 在检测颜色时不同颜色的方块将会消失！"]

fill -7 17 75 32 17 114 air

fill -5 17 77 30 17 112 glass
# fill -7 17 75 29 17 111 air
# execute if score color.tick tick matches ..0 run scoreboard players set color.state state 3
# execute if score color.tick tick matches ..0 run scoreboard players operation color.tick tick = color.tt state
# execute if score color.tick tick matches ..0 if score color.tre tick matches 1.. run scoreboard players remove color.tt state 1
# execute if score color.tick tick matches ..0 if score color.tre tick matches 1.. run scoreboard players remove color.tre tick 1

