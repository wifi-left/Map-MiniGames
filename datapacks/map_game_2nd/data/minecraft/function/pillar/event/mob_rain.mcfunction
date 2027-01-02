# 事件⑥：生物雨（每名存活玩家周围用 spreadplayers 生成 2 只随机生物；全局事件生物上限 80）
title @a[team=pillar] subtitle ["\u00a7f生物雨"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7e生物雨！\u00a7f每名存活玩家周围将出现随机生物。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.ravager.roar master @s ~ ~ ~ 0.6 1.4 1

# 统计现有事件生物，剩余名额 = 80 - 现有数量
execute store result score pillar.mob.count board if entity @e[tag=pillar.mob_rain]
scoreboard players set pillar.mob.slots board 80
scoreboard players operation pillar.mob.slots board -= pillar.mob.count board
execute if score pillar.mob.slots board matches ..0 run tellraw @a[team=pillar] ["\u00a77场上事件生物已达上限（80），本次不再生成。"]
execute if score pillar.mob.slots board matches ..0 run return 0

execute as @a[team=pillar,gamemode=survival] at @s run function minecraft:pillar/event/mob_rain/spawn_for_player
