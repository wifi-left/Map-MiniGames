##
## 阳光守卫战：修复装置治疗某个装置（执行者 = 被治疗装置 marker @s；#sunward.dmg temp 为治疗量）
##
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
scoreboard players operation #sunward.d.hp temp += #sunward.dmg temp
execute if score #sunward.d.hp temp > #sunward.d.maxhp temp run scoreboard players operation #sunward.d.hp temp = #sunward.d.maxhp temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp
execute facing entity @s eyes run function minecraft:sunward/fx/beam_heal
execute at @s run particle minecraft:heart ~ ~1.5 ~ 0.3 0.3 0.3 0.02 4 normal
function minecraft:sunward/tower/refresh_text
