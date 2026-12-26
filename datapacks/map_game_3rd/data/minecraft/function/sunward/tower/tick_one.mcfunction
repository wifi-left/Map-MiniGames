##
## 阳光守卫战：单个装置每 tick（执行者 = 装置 marker @s）
##
execute if score @s sunward.cd matches 1.. run scoreboard players remove @s sunward.cd 1
# 地雷每 tick 检测接近触发
execute if score @s sunward.dtype matches 5 run function minecraft:sunward/tower/act_mine
execute if score @s sunward.cd matches 1.. run return 0
execute if score @s sunward.dtype matches 1 run return run function minecraft:sunward/tower/act_gen
execute if score @s sunward.dtype matches 2 run return run function minecraft:sunward/tower/act_single
execute if score @s sunward.dtype matches 3 run return run function minecraft:sunward/tower/act_frost
execute if score @s sunward.dtype matches 6 run return run function minecraft:sunward/tower/act_repair
execute if score @s sunward.dtype matches 7 run return run function minecraft:sunward/tower/act_pierce
execute if score @s sunward.dtype matches 8 run return run function minecraft:sunward/tower/act_splash
execute if score @s sunward.dtype matches 9 run return run function minecraft:sunward/tower/act_vuln
execute if score @s sunward.dtype matches 10 run return run function minecraft:sunward/tower/act_stun
execute if score @s sunward.dtype matches 11 run return run function minecraft:sunward/tower/act_poison
execute if score @s sunward.dtype matches 12 run return run function minecraft:sunward/tower/act_chain
execute if score @s sunward.dtype matches 13 run return run function minecraft:sunward/tower/act_frost_field
execute if score @s sunward.dtype matches 15 run return run function minecraft:sunward/tower/act_vault
execute if score @s sunward.dtype matches 16 run return run function minecraft:sunward/tower/act_group_repair
execute if score @s sunward.dtype matches 17 run return run function minecraft:sunward/tower/act_titan
execute if score @s sunward.dtype matches 18 run return run function minecraft:sunward/tower/act_judgement
