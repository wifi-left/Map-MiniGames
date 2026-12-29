##
## 洞洞墙：调试强制淘汰玩家（执行者为玩家 @s）
## 用法：/execute as <玩家> run function hole/debug/force_eliminate
##
execute unless entity @s[tag=hole.play] run return run tellraw @s ["§c[洞洞墙调试] 需要本场参与者执行。"]
scoreboard players set @s number 0
function minecraft:hole/eliminate
tellraw @s ["§a[洞洞墙调试] 已强制淘汰。"]
