# 根据 fire_rate（tick 间隔，默认 4）记录玩家下一次可开火 tick
scoreboard players set #gun.rate temp 4
execute store result score #gun.rate temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.fire_rate
execute if score #gun.rate temp matches ..0 run scoreboard players set #gun.rate temp 4
scoreboard players operation @s gun.cooldown = #gun.rate temp
return 1
