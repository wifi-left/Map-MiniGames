# 技能冷却计时（秒）
execute as @a[scores={blaze.dm.cd.ring=1..}] run scoreboard players remove @s blaze.dm.cd.ring 1
execute as @a[scores={blaze.dm.cd.spear=1..}] run scoreboard players remove @s blaze.dm.cd.spear 1
# 每秒按实际实体校正弹幕数量，避免计数漂移
scoreboard players set blaze.dm.bullets blaze.dm.count 0
execute as @e[type=item_display,tag=dm.bullet] run scoreboard players add blaze.dm.bullets blaze.dm.count 1
