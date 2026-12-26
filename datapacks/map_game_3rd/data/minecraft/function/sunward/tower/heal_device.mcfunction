##
## 阳光守卫战：修复装置治疗某个装置（执行者 = 被治疗装置 marker @s；#sunward.dmg temp 为治疗量）
##
scoreboard players operation @s sunward.hp += #sunward.dmg temp
execute if score @s sunward.hp > @s sunward.maxhp run scoreboard players operation @s sunward.hp = @s sunward.maxhp
execute facing entity @s eyes run function minecraft:sunward/fx/beam_heal
execute at @s run particle minecraft:heart ~ ~1.5 ~ 0.3 0.3 0.3 0.02 4 normal
function minecraft:sunward/tower/refresh_text
