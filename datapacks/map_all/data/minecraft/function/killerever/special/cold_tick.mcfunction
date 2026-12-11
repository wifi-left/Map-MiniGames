##
## 雪山村庄：寒冷值每秒更新
## 0–100；暖炉半径 6 内每秒 -10；雪/细雪加速积寒；unluck 效果为“保温”计时
##
# 冻僵冷却
execute if score @s killer.cold.cd matches 1.. run scoreboard players remove @s killer.cold.cd 1

# 暖炉检测（18 个营火，半径 6）
tag @s remove killer.cold.near
execute positioned -340.5 -36.5 -555.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -383.5 -36.5 -563.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -391.5 -36.5 -520.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -354.5 -35.5 -502.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -364.5 -28.5 -473.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -388.5 -28.5 -466.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -353.5 -16.5 -444.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -411.5 -35.5 -541.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -379.5 -34.5 -492.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -377.5 -35.5 -558.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -395.5 -36.5 -565.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -388.5 -36.5 -501.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -361.5 -28.5 -464.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -356.5 -28.5 -470.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -395.5 -28.5 -463.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -342.5 -15.5 -447.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -341.5 -11.5 -447.5 if entity @s[distance=..6] run tag @s add killer.cold.near
execute positioned -341.5 -4.5 -446.5 if entity @s[distance=..6] run tag @s add killer.cold.near
# 暖炉旁快速回温
execute if entity @s[tag=killer.cold.near] run scoreboard players remove @s killer.cold 10
execute if score @s killer.cold matches ..0 run scoreboard players set @s killer.cold 0

# 保温判定（暖炉旁 或 unluck 效果）
tag @s remove killer.cold.warm
execute if entity @s[tag=killer.cold.near] run tag @s add killer.cold.warm
execute if data entity @s active_effects[{id:"minecraft:unluck"}] run tag @s add killer.cold.warm

# 积寒：基础 +1
execute unless entity @s[tag=killer.cold.warm] run scoreboard players add @s killer.cold 1
# 站在雪上 +1
execute unless entity @s[tag=killer.cold.warm] at @s unless block ~ ~ ~ minecraft:powder_snow unless block ~ ~-1 ~ minecraft:powder_snow if block ~ ~-1 ~ minecraft:snow run scoreboard players add @s killer.cold 1
execute unless entity @s[tag=killer.cold.warm] at @s unless block ~ ~ ~ minecraft:powder_snow unless block ~ ~-1 ~ minecraft:powder_snow if block ~ ~-1 ~ minecraft:snow_block run scoreboard players add @s killer.cold 1
# 站在细雪上 +2
execute unless entity @s[tag=killer.cold.warm] at @s unless block ~ ~ ~ minecraft:powder_snow if block ~ ~-1 ~ minecraft:powder_snow run scoreboard players add @s killer.cold 2
# 身处细雪中 +4
execute unless entity @s[tag=killer.cold.warm] at @s if block ~ ~ ~ minecraft:powder_snow run scoreboard players add @s killer.cold 4
# 身处水中 +2（和雪地接近）
execute unless entity @s[tag=killer.cold.warm] at @s if block ~ ~ ~ minecraft:water run scoreboard players add @s killer.cold 2
execute if score @s killer.cold matches 101.. run scoreboard players set @s killer.cold 100

# 分档缓慢
execute if score @s killer.cold matches 40..69 run effect give @s minecraft:slowness 2 0 true
execute if score @s killer.cold matches 70..89 run effect give @s minecraft:slowness 2 1 true
execute if score @s killer.cold matches 90.. run effect give @s minecraft:slowness 2 2 true

# 行动条
execute if score @s killer.cold matches 1.. run title @s actionbar ["§b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100"]
execute if score @s killer.cold matches 90..99 run title @s actionbar ["§c寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §c（严重）"]
execute if data entity @s active_effects[{id:"minecraft:unluck"}] run title @s actionbar ["§e保温中 §7· §b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100"]
execute if entity @s[tag=killer.cold.near] run title @s actionbar ["§e暖炉旁 §7· §b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §a回温中"]

# 冻僵
execute if score @s killer.cold matches 100 unless score @s killer.cold.cd matches 1.. run function minecraft:killerever/special/cold_freeze
