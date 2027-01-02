##
## 幽匿潜行：拾取宝石（执行者为宝石物品实体）
##
tag @p[team=sculk,tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure,scores={sculk.gems=..2},distance=..1.8,limit=1] add sculk.gem.owner
execute unless entity @a[team=sculk,tag=sculk.gem.owner] run return 0
scoreboard players add @a[team=sculk,tag=sculk.gem.owner,limit=1] sculk.gems 1
execute as @a[team=sculk,tag=sculk.gem.owner,limit=1] at @s run title @s actionbar [{"text":"拾取宝石 ","color":"aqua"},{"score":{"name":"@s","objective":"sculk.gems"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"sculk.cfg.gem_need","objective":"board"},"color":"aqua"}]
execute as @a[team=sculk,tag=sculk.gem.owner,limit=1] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.4 1
tag @a[team=sculk,tag=sculk.gem.owner] remove sculk.gem.owner
kill @s
