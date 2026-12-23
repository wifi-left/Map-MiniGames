# 执行者=已通过能量检查的 play.zombie 玩家
# 金币袋（gun:-10）保留旧 addcoin 行为
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:-10}}}} run return run function zombieever/addcoin

# 读取旧版 bullet 使用次数与 cdtime 冷却（保留旧行为：无子弹仍写入冷却并提示）
execute store result score gun.tmp board as @s at @s run data get entity @s SelectedItem.components."minecraft:custom_data".bullet
execute store result score @s cooldowntime as @s at @s run data get entity @s SelectedItem.components."minecraft:custom_data".cdtime
execute if score gun.tmp board matches 1.. run tag @s add gun.canshoot
execute unless score gun.tmp board matches 1.. run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute as @s[tag=gun.canshoot] run scoreboard players remove gun.tmp board 1

# 按旧版 gun 标识分发到适配层（各适配层构造 gun:api params 并调用 gun:api/fire，再写回 bullet）
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:1}}}} run function zombieever/wand/shoot_base
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:2}}}} run function zombieever/wand/shoot_fire
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:3}}}} run function zombieever/wand/shoot_gravity
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:4}}}} run function zombieever/wand/shoot_fireball
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:5}}}} run function zombieever/wand/shoot_arrow
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:6}}}} run function zombieever/wand/shoot_shulker
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:7}}}} run function zombieever/wand/shoot_scatter
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:"aoe"}}}} run function zombieever/wand/shoot_aoe
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:"custom"}}}} run function zombieever/wand/shoot_custom
execute if entity @s[tag=gun.canshoot] if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun:"pao"}}}} run function zombieever/wand/shoot_pao
tag @s remove gun.canshoot
return 1
