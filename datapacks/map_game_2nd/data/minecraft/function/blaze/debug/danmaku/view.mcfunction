# 查看弹幕模式状态、职业、属性、冷却与实体数量
scoreboard players add @s blaze.dm.job 0
scoreboard players add @s blaze.dm.auto 0
scoreboard players add @s blaze.dm.cd.ring 0
scoreboard players add @s blaze.dm.cd.spear 0
scoreboard players set tmp.dm.hp board 0
scoreboard players set tmp.dm.armor board 0
scoreboard players set tmp.dm.speed board 0
scoreboard players set tmp.dm.creepers board 0
execute store result score tmp.dm.hp board run attribute @s minecraft:max_health get
execute store result score tmp.dm.armor board run attribute @s minecraft:armor get
execute store result score tmp.dm.speed board run attribute @s minecraft:movement_speed get
execute as @e[tag=dm.creeper] run scoreboard players add tmp.dm.creepers board 1
tellraw @s [{"text":"[弹幕调试] ","color":"aqua","bold":true},{"text":"特殊模式=","color":"gray"},{"score":{"name":"blaze.special","objective":"state"},"color":"yellow"},{"text":" 主模式=","color":"gray"},{"score":{"name":"blaze.mode","objective":"board"},"color":"yellow"},{"text":" 职业=","color":"gray"},{"score":{"name":"@s","objective":"blaze.dm.job"},"color":"yellow"},{"text":" 金币=","color":"gray"},{"score":{"name":"@s","objective":"blaze.coin"},"color":"yellow"}]
tellraw @s [{"text":"最大生命=","color":"gray"},{"score":{"name":"tmp.dm.hp","objective":"board"},"color":"red"},{"text":" 护甲=","color":"gray"},{"score":{"name":"tmp.dm.armor","objective":"board"},"color":"blue"},{"text":" 移速=","color":"gray"},{"score":{"name":"tmp.dm.speed","objective":"board"},"color":"green"},{"text":" 扩散环冷却=","color":"gray"},{"score":{"name":"@s","objective":"blaze.dm.cd.ring"},"color":"yellow"},{"text":" 贯穿矛冷却=","color":"gray"},{"score":{"name":"@s","objective":"blaze.dm.cd.spear"},"color":"yellow"}]
tellraw @s [{"text":"弹幕数量=","color":"gray"},{"score":{"name":"blaze.dm.bullets","objective":"blaze.dm.count"},"color":"yellow"},{"text":" 苦力怕数量=","color":"gray"},{"score":{"name":"tmp.dm.creepers","objective":"board"},"color":"yellow"}]
execute if score @s blaze.dm.job matches 1 run tellraw @s ["§7当前弹幕职业：散射兵"]
execute if score @s blaze.dm.job matches 2 run tellraw @s ["§7当前弹幕职业：速射兵"]
execute if score @s blaze.dm.job matches 3 run tellraw @s ["§7当前弹幕职业：狙击兵"]
