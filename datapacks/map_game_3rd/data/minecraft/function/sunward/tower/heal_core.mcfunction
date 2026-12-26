##
## 阳光守卫战：修复装置治疗核心（#sunward.dmg temp 为治疗量）
##
scoreboard players operation sunward.core.hp state += #sunward.dmg temp
execute if score sunward.core.hp state > sunward.core.max state run scoreboard players operation sunward.core.hp state = sunward.core.max state
function minecraft:sunward/core/refresh_text
execute at @s facing entity @e[tag=sunward.core,limit=1] eyes run function minecraft:sunward/fx/beam_heal
execute at @e[tag=sunward.core,limit=1] run particle minecraft:heart ~ ~1.5 ~ 0.3 0.3 0.3 0.02 6 normal
