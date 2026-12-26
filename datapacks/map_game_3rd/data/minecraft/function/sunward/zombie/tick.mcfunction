##
## 阳光守卫战：僵尸每 tick 逻辑（执行者 = 僵尸 @s 在僵尸位置；仅战斗阶段调用）
## 顺序：减速计时 → 攻击冷却 → 治疗技能 → 核心优先 → 范围内装置 → 路线推进
##
execute if score @s sunward.zslow matches 2.. run scoreboard players remove @s sunward.zslow 1
execute if score @s sunward.zslow matches 1 run function minecraft:sunward/zombie/slow_end
execute if score @s sunward.zvulnt matches 1.. run scoreboard players remove @s sunward.zvulnt 1
execute if score @s sunward.zvulnt matches 0 run scoreboard players set @s sunward.zvuln 0
execute if score @s sunward.zboost matches 1.. run scoreboard players remove @s sunward.zboost 1
execute if score @s sunward.cd matches 1.. run scoreboard players remove @s sunward.cd 1
execute if score @s sunward.zstun matches 1.. run scoreboard players remove @s sunward.zstun 1
execute if score @s sunward.zstun matches 1.. run return run function minecraft:sunward/zombie/stunned
execute if score @s sunward.ztype matches 6 run function minecraft:sunward/zombie/healer_tick
execute if score @s sunward.ztype matches 10..11 run function minecraft:sunward/zombie/boss_tick
execute if score @s sunward.ztype matches 12 run function minecraft:sunward/zombie/shield_tick
execute if score @s sunward.ztype matches 13 run function minecraft:sunward/zombie/summoner_tick
execute if score @s sunward.ztype matches 14 run function minecraft:sunward/zombie/charge_tick
execute if score @s sunward.ztype matches 16 run function minecraft:sunward/zombie/corrupt_tick
execute if score @s sunward.ztype matches 18 run function minecraft:sunward/zombie/priest_tick
execute if score @s sunward.ztype matches 20..21 run function minecraft:sunward/zombie/boss_tick

# 清理本 tick 可能残留的装置目标标记
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt

# 到达核心攻击距离（优先攻击核心；投掷僵尸为远程 6 格，其余近战 2.9 格）
execute at @s if score @s sunward.ztype matches 5 if entity @e[tag=sunward.core,distance=..6] run return run function minecraft:sunward/zombie/at_core
execute at @s unless score @s sunward.ztype matches 5 if entity @e[tag=sunward.core,distance=..2.9] run return run function minecraft:sunward/zombie/at_core

# 遇到范围内最近装置（近战 5.8 格；投掷僵尸远程 8 格；刺客僵尸无视装置）
execute if score @s sunward.ztype matches 5 at @s as @e[tag=sunward.device,distance=..8,sort=nearest,limit=1] run tag @s add sunward.z.tgt
execute unless score @s sunward.ztype matches 5 unless score @s sunward.ztype matches 15 at @s as @e[tag=sunward.device,distance=..5.8,sort=nearest,limit=1] run tag @s add sunward.z.tgt
execute if entity @e[tag=sunward.device,tag=sunward.z.tgt] run return run function minecraft:sunward/zombie/at_device

# 无目标：沿路线推进
function minecraft:sunward/zombie/move
