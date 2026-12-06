##
## 密室杀手：手枪射击（右键，瞬间命中，密室杀手专属实现）
## 执行者为开枪的玩家
## 弹道直接沿执行者的视线推进，不依赖 marker 的朝向
##
execute unless score killer.state state matches 2 run return 0
execute if entity @s[tag=killer.killer] run return run tellraw @s ["§c杀手无法使用枪。"]
playsound minecraft:item.crossbow.shoot player @s ~ ~ ~ 1 1.2 1
playsound minecraft:item.crossbow.shoot player @a[distance=..10,gamemode=adventure] ~ ~ ~ 0.4 1.2 1

# 清掉可能残留的弹道点
kill @e[tag=killer.gun.point]
# 枪口粒子：眼睛前方偏右手（手部附近），不是脚底
execute positioned ~ ~1.5 ~ positioned ^-0.25 ^-0.1 ^0.9 run particle minecraft:end_rod ~ ~ ~ 0.02 0.02 0.02 0.01 4 normal @a
execute positioned ~ ~1.5 ~ positioned ^-0.25 ^-0.1 ^0.9 run particle minecraft:smoke ~ ~ ~ 0.03 0.03 0.03 0.01 3 normal @a

# 弹道点实体：只作为“命中判定用的一个点”，不需要朝向
execute positioned ~ ~1.6 ~ run summon marker ~ ~ ~ {Tags:["killer.gun.point"]}
# 记录开枪者（射错人时判定是谁开的枪），并标记自己用于排除自身
scoreboard players operation killer.uid temp = @s park.uuid
tag @s add killer.gun.self
scoreboard players set killer.gun.step temp 64

# 从眼睛高度沿视线每 0.5 格一步，一 tick 内走完 32 格
execute positioned ~ ~1.6 ~ positioned ^ ^ ^0.5 run function minecraft:killerever/item/gun_step

# 收尾（弹道结束分支也会清理，这里兜底）
kill @e[tag=killer.gun.point]
tag @a remove killer.gun.self
tag @a remove killer.gun.hit
