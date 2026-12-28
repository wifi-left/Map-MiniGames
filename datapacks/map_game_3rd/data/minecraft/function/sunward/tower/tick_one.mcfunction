##
## 阳光守卫战：单个装置每 tick（执行者 = 装置 marker @s）
##
execute store result score #sunward.d.cd temp run data get entity @s data.sunward.cd
execute if score #sunward.d.cd temp matches 1.. run function minecraft:sunward/tower/dec_cd
execute store result score #sunward.d.dtype temp run data get entity @s data.sunward.dtype
# 地雷每 tick 检测接近触发
execute if score #sunward.d.dtype temp matches 5 run function minecraft:sunward/tower/act_mine
execute unless entity @s run return 0
execute if score #sunward.d.cd temp matches 1.. run return 0
execute if score #sunward.d.dtype temp matches 1 run return run function minecraft:sunward/tower/act_gen
execute if score #sunward.d.dtype temp matches 2 run return run function minecraft:sunward/tower/act_single
execute if score #sunward.d.dtype temp matches 3 run return run function minecraft:sunward/tower/act_frost
execute if score #sunward.d.dtype temp matches 6 run return run function minecraft:sunward/tower/act_repair
execute if score #sunward.d.dtype temp matches 7 run return run function minecraft:sunward/tower/act_pierce
execute if score #sunward.d.dtype temp matches 8 run return run function minecraft:sunward/tower/act_splash
execute if score #sunward.d.dtype temp matches 9 run return run function minecraft:sunward/tower/act_vuln
execute if score #sunward.d.dtype temp matches 10 run return run function minecraft:sunward/tower/act_stun
execute if score #sunward.d.dtype temp matches 11 run return run function minecraft:sunward/tower/act_poison
execute if score #sunward.d.dtype temp matches 12 run return run function minecraft:sunward/tower/act_chain
execute if score #sunward.d.dtype temp matches 13 run return run function minecraft:sunward/tower/act_frost_field
execute if score #sunward.d.dtype temp matches 15 run return run function minecraft:sunward/tower/act_vault
execute if score #sunward.d.dtype temp matches 16 run return run function minecraft:sunward/tower/act_group_repair
execute if score #sunward.d.dtype temp matches 17 run return run function minecraft:sunward/tower/act_titan
execute if score #sunward.d.dtype temp matches 18 run return run function minecraft:sunward/tower/act_judgement
