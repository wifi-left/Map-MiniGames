## 商贾传奇：按空格移动到下一格（立即瞬移，不阻塞输入）
execute unless score merchant.state state matches 4 run return fail
scoreboard players remove merchant.jump.step board 1

execute unless entity @e[distance=..3,sort=nearest,limit=1,type=marker,tag=merchant.point] run return run title @s actionbar ["§e无效位置。"]
title @s actionbar ["§a你还可以走 ",{score:{objective:"board",name:"merchant.jump.step"},color:aqua,bold:true},"§a 步"]

# 起跳路径粒子
execute at @s run particle minecraft:cloud ~ ~0.5 ~ 0.12 0.1 0.12 0.01 6 normal
scoreboard players operation marchant.now temp = @e[distance=..3,sort=nearest,limit=1,type=marker,tag=merchant.point] board
function minecraft:merchant/player/action/jump_special_detect
tag @e[type=marker,tag=merchant.tojump] remove merchant.tojump
execute as @e[type=marker,tag=merchant.point] if score marchant.now temp = @s board run tag @s add merchant.tojump
# 落点路径粒子
execute at @e[type=marker,tag=merchant.tojump,limit=1] run particle minecraft:cloud ~ ~0.5 ~ 0.12 0.1 0.12 0.01 6 normal
execute as @s positioned as @e[tag=merchant.tojump,type=marker,limit=1] run tp @s ~ ~1 ~
# 落点粒子与音效
execute at @s run particle minecraft:end_rod ~ ~0.2 ~ 0.1 0.1 0.1 0.02 8 normal
execute at @s run particle minecraft:crit ~ ~1 ~ 0.1 0.1 0.1 0.02 6 normal
# 记录走过的格子位置，供断线重连/恢复使用
execute store result score @s park.x run data get entity @s Pos[0]
execute store result score @s park.y run data get entity @s Pos[1]
execute store result score @s park.z run data get entity @s Pos[2]
execute at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
execute at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.35 1.6 1
tag @e[type=marker,tag=merchant.tojump] remove merchant.tojump

execute if score merchant.jump.step board matches ..0 run return run function minecraft:merchant/player/move_step_over
