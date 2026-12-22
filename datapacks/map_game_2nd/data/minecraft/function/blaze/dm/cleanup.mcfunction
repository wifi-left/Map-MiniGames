# 弹幕模式统一清理：移除全部弹幕、技能弹、火焰弹投射物、召唤苦力怕与临时实体
execute in killerworld run kill @e[tag=dm.bullet]
execute in killerworld run kill @e[tag=dm.creeper]
execute in killerworld run kill @e[tag=dm.aim]
scoreboard players set blaze.dm.bullets blaze.dm.count 0
tag @a[tag=dm.victim] remove dm.victim
tag @a[tag=dm.victim.cur] remove dm.victim.cur
tag @a[tag=dm.owner.cur] remove dm.owner.cur
