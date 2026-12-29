##
## 洞洞墙：调试强制判定一次撞墙/掉落扣命（执行者为存活玩家 @s）
## 用法：/execute as <玩家> run function hole/debug/force_hit
##
execute unless entity @s[tag=hole.play,gamemode=adventure] run return run tellraw @s ["§c[洞洞墙调试] 需要对局中的存活玩家执行。"]
scoreboard players set @s number 0
function minecraft:hole/hit
tellraw @s ["§a[洞洞墙调试] 已强制判定一次扣命。"]
