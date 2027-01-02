# 事件②：火球/陨石（向所有存活玩家头顶各降下一发火球，真实爆炸）
title @a[team=pillar] subtitle ["\u00a7f火球 / 陨石"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7c火球 / 陨石！\u00a7f所有存活玩家头顶都将降下火球。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.blaze.shoot master @s ~ ~ ~ 1 1 1

# 每名存活玩家正上方 y=36（低于屋顶）生成一发向下火球
execute as @a[team=pillar,gamemode=survival] at @s in airworld positioned ~ 36 ~ run summon minecraft:fireball ~ ~ ~ {Tags:["pillar.event.fireball"],ExplosionPower:1,acceleration_power:0.1d,Motion:[0.0d,-0.6d,0.0d]}
