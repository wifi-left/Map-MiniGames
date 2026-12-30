##
## 洞洞墙：准备结束，正式开始（恢复冒险模式、回到起点、启动计时与第 1 轮）
##
execute unless score hole.state state matches 2 run return 0
execute unless entity @a[tag=hole.play] run return run function minecraft:hole/over/over

gamemode adventure @a[tag=hole.play]
execute in minecraft:overworld run tp @a[tag=hole.play] -726 -53 279 180 0
execute as @a[tag=hole.play] run clear @s
execute as @a[tag=hole.play] run function player:full_health

# 初始化对局数据
scoreboard players operation hole.time tick = hole.limit board
scoreboard players set hole.elapsed tick 0
scoreboard players set hole.round board 0
team modify hole friendlyFire false
scoreboard players set hole.state state 3
function minecraft:hole/round/start
execute as @a[tag=hole.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2
