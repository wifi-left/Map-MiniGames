##
## 洞洞墙：撞墙/掉落命中处理（扣 1 命回出生点 + 1.5 秒保护；0 命淘汰旁观）
## 执行者 = 被命中的玩家 @s
##
execute unless score hole.state state matches 3 run return 0
execute unless entity @s[tag=hole.play,gamemode=adventure] run return 0
execute if score @s number matches 1.. run return 0

# 记录当前生命并移除旧生命标签
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
tag @s remove hole.out
execute if entity @s[tag=hole.life3] run tag @s add hole.hit3
execute if entity @s[tag=hole.life2] run tag @s add hole.hit2
execute if entity @s[tag=hole.life1] run tag @s add hole.hit1
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3

# 生命 -1
execute if entity @s[tag=hole.hit3] run tag @s add hole.life2
execute if entity @s[tag=hole.hit2] run tag @s add hole.life1
execute if entity @s[tag=hole.hit1] run tag @s add hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
execute if entity @s[tag=hole.out] run return run function minecraft:hole/eliminate

# 仍有生命：进入保护并传送回出生点
scoreboard players operation @s number = hole.cfg.protect_ticks board
execute in minecraft:overworld run tp @s -726 -53 279 180 0
execute at @s run playsound entity.player.hurt player @s ~ ~ ~ 1 1
title @s actionbar [{"text":"撞墙/掉落！生命 -1，进入保护状态","color":"red"}]
