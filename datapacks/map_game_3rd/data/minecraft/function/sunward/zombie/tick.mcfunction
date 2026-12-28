##
## 阳光守卫战：僵尸每 tick 逻辑（执行者 = 僵尸 @s 在僵尸位置；仅战斗阶段调用）
## 顺序：减速计时 → 攻击冷却 → 治疗技能 → 核心优先 → 范围内装置 → 路线推进
##
execute store result score #sunward.d.zslow temp run data get entity @s data.sunward.zslow
execute if score #sunward.d.zslow temp matches 2.. run function minecraft:sunward/zombie/dec_zslow
execute if score #sunward.d.zslow temp matches 1 run function minecraft:sunward/zombie/slow_end
execute store result score #sunward.d.zvulnt temp run data get entity @s data.sunward.zvulnt
execute if score #sunward.d.zvulnt temp matches 1.. run function minecraft:sunward/zombie/dec_zvulnt
execute store result score #sunward.d.zboost temp run data get entity @s data.sunward.zboost
execute if score #sunward.d.zboost temp matches 1.. run function minecraft:sunward/zombie/dec_zboost
execute store result score #sunward.d.cd temp run data get entity @s data.sunward.cd
execute if score #sunward.d.cd temp matches 1.. run function minecraft:sunward/zombie/dec_cd
execute store result score #sunward.d.zstun temp run data get entity @s data.sunward.zstun
execute if score #sunward.d.zstun temp matches 1.. run function minecraft:sunward/zombie/dec_zstun
execute if score #sunward.d.zstun temp matches 1.. run return run function minecraft:sunward/zombie/stunned
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute if score #sunward.d.ztype temp matches 6 run function minecraft:sunward/zombie/healer_tick
execute if score #sunward.d.ztype temp matches 10..11 run function minecraft:sunward/zombie/boss_tick
execute if score #sunward.d.ztype temp matches 12 run function minecraft:sunward/zombie/shield_tick
execute if score #sunward.d.ztype temp matches 13 run function minecraft:sunward/zombie/summoner_tick
execute if score #sunward.d.ztype temp matches 14 run function minecraft:sunward/zombie/charge_tick
execute if score #sunward.d.ztype temp matches 16 run function minecraft:sunward/zombie/corrupt_tick
execute if score #sunward.d.ztype temp matches 18 run function minecraft:sunward/zombie/priest_tick
execute if score #sunward.d.ztype temp matches 20..21 run function minecraft:sunward/zombie/boss_tick

# 清理本 tick 可能残留的装置目标标记
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt

# 到达核心攻击距离（优先攻击核心；投掷僵尸为远程 16 格，与单体射手相同；其余近战 2.9 格）
execute at @s if score #sunward.d.ztype temp matches 5 if entity @e[tag=sunward.core,distance=..16] run return run function minecraft:sunward/zombie/at_core
execute at @s unless score #sunward.d.ztype temp matches 5 if entity @e[tag=sunward.core,distance=..2.9] run return run function minecraft:sunward/zombie/at_core

# 遇到范围内最近装置（近战 5.8 格；投掷僵尸远程 16 格，与单体射手相同；刺客僵尸无视装置）
execute if score #sunward.d.ztype temp matches 5 at @s as @e[tag=sunward.device,distance=..16,sort=nearest,limit=1] run tag @s add sunward.z.tgt
execute unless score #sunward.d.ztype temp matches 5 unless score #sunward.d.ztype temp matches 15 at @s as @e[tag=sunward.device,distance=..5.8,sort=nearest,limit=1] run tag @s add sunward.z.tgt
execute if entity @e[tag=sunward.device,tag=sunward.z.tgt] run return run function minecraft:sunward/zombie/at_device

# 无目标：沿路线推进
function minecraft:sunward/zombie/move
