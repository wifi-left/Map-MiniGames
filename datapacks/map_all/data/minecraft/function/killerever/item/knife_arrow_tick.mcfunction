##
## 密室杀手：飞刀 arrow 每 tick 检测（粒子/命中/inGround/射程）
##
scoreboard players operation killer.uid temp = @s park.uuid
particle minecraft:dust{color:16777215,scale:0.4} ~ ~ ~ 0 0 0 0 1 normal @a
# 命中判定：目标胸口（脚上 1.2 格）距飞刀 1.0 格以内（飞刀速度 2 格/tick）
execute as @a[gamemode=adventure,distance=..3] at @s positioned ~ ~1.2 ~ unless score @s park.uuid = killer.uid temp if entity @e[tag=killer.knife.fly,distance=..1.0] run function minecraft:killerever/item/knife_hit
execute if entity @a[tag=killer.knife.hit] run return run function minecraft:killerever/item/knife_hit_end
execute if data entity @s {inGround:1b} run return run function minecraft:killerever/item/knife_miss
scoreboard players remove @s PSTJ 1
execute if score @s PSTJ matches ..0 run return run function minecraft:killerever/item/knife_miss
