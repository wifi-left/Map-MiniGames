##
## 阳光守卫战：自爆僵尸在装置处爆炸（伤害取 sunward.zcfg.dmg.4，消失且不奖励防守方）
##
scoreboard players operation #sunward.dmg temp = sunward.zcfg.dmg.4 board
execute as @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] at @s run function minecraft:sunward/tower/damage_taken
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.2 0.2 0.2 0.1 24 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.25 0.25 0.25 0.03 10 normal
execute at @s run particle minecraft:flame ~ ~0.5 ~ 0.25 0.25 0.25 0.03 12 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 1 0
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt
scoreboard players remove sunward.zcount board 1
kill @s
