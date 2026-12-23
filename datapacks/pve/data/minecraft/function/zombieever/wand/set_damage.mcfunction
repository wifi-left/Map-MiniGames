# 读取主手自定义魔法棒 damage（旧版 data.damage，用于 /10 血量与金币结算）
scoreboard players set #pve.wand.dmg board 1
execute store result score #pve.wand.dmg board run data get entity @s SelectedItem.components."minecraft:custom_data".damage
execute if score #pve.wand.dmg board matches ..0 run scoreboard players set #pve.wand.dmg board 1
execute store result storage gun:api params.damage int 1 run scoreboard players get #pve.wand.dmg board
return 1
