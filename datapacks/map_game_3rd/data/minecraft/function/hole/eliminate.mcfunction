##
## 洞洞墙：0 命淘汰转旁观（执行者 = 被淘汰玩家 @s）
##
tag @s remove hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3
scoreboard players set @s number 0
gamemode spectator @s
execute in minecraft:overworld run tp @s -726 -53 279 180 0
tellraw @s ["§c你的生命已耗尽，被淘汰了！你将以旁观者身份继续观看本场对局。"]
title @s subtitle {"text":"你被淘汰了！","color":"red"}
execute at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 0.8 0.8
