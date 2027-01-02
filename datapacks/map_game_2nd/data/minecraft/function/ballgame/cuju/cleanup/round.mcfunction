# 蹴鞠：清理本球/回合相关实体与玩家持球状态（保留球门与场地设置；仅作用于仍在球类游戏队伍中的玩家）
execute in overworld run kill @e[type=armor_stand,tag=cuju.ball]
execute in overworld run kill @e[type=interaction,tag=cuju.ball.interact]
execute in overworld run kill @e[type=block_display,tag=cuju.ball.display]
execute in overworld run kill @e[type=arrow,tag=cuju.arrow]
execute in overworld run kill @e[type=marker,tag=cuju.arrow.trail]
# 清理掉落中的蹴鞠物品
execute in overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{cuju_bow:1}}}}]
execute in overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{cuju_arrow:1}}}}]
execute as @a[team=ballgame,tag=cuju.holder] run effect clear @s glowing
tag @a[team=ballgame] remove cuju.holder
tag @a[team=ballgame] remove cuju.hit.atk
tag @a[team=ballgame] remove cuju.shooter
tag @a[team=ballgame] remove cuju.tackle.last
tag @a[team=ballgame] remove cuju.tackle.victim
tag @a[team=ballgame] remove cuju.pass.target
clear @a[team=ballgame] *[custom_data~{cuju_bow:1}]
clear @a[team=ballgame] *[custom_data~{cuju_arrow:1}]
scoreboard players set cuju.tackle board 0
scoreboard players set cuju.lastteam board 0
scoreboard players set cuju.passed board 0
