##
## 阳光守卫战：召唤区右键（执行者 = 召唤区 interaction 实体 @s）
## 进攻方手持僵尸选择物品右键 → 扣腐化能量并在对应路线起点召唤僵尸
##
execute unless data entity @s interaction.player run return 0
function minecraft:sunward/interact/parse
execute unless entity @a[team=sunward,tag=sunward.clicker] run return 0
execute unless score sunward.state state matches 2..3 run return 0
execute unless entity @a[team=sunward,tag=sunward.clicker,tag=sunward.atk] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c只有进攻方可以召唤僵尸。"]

# 读取点击者手持的僵尸选择物品
scoreboard players set #sunward.sp.type temp 0
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:101}] run scoreboard players set #sunward.sp.type temp 1
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:102}] run scoreboard players set #sunward.sp.type temp 2
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:103}] run scoreboard players set #sunward.sp.type temp 3
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:104}] run scoreboard players set #sunward.sp.type temp 4
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:105}] run scoreboard players set #sunward.sp.type temp 5
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:106}] run scoreboard players set #sunward.sp.type temp 6
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:107}] run scoreboard players set #sunward.sp.type temp 7
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:108}] run scoreboard players set #sunward.sp.type temp 8
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:109}] run scoreboard players set #sunward.sp.type temp 10
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:110}] run scoreboard players set #sunward.sp.type temp 11
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:111}] run scoreboard players set #sunward.sp.type temp 12
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:112}] run scoreboard players set #sunward.sp.type temp 13
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:113}] run scoreboard players set #sunward.sp.type temp 14
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:114}] run scoreboard players set #sunward.sp.type temp 15
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:115}] run scoreboard players set #sunward.sp.type temp 16
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:116}] run scoreboard players set #sunward.sp.type temp 17
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:117}] run scoreboard players set #sunward.sp.type temp 18
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:118}] run scoreboard players set #sunward.sp.type temp 19
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:119}] run scoreboard players set #sunward.sp.type temp 20
execute as @a[team=sunward,tag=sunward.clicker] if items entity @s weapon.mainhand *[custom_data~{sunward_item:1,sunward_sel:120}] run scoreboard players set #sunward.sp.type temp 21
execute unless score #sunward.sp.type temp matches 1..21 run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c请手持僵尸选择物品再右键召唤区。"]

# 读取召唤区对应的路线
scoreboard players set #sunward.sp.route temp 0
execute if entity @s[tag=sunward.zone.r1] run scoreboard players set #sunward.sp.route temp 1
execute if entity @s[tag=sunward.zone.r2] run scoreboard players set #sunward.sp.route temp 2
execute if entity @s[tag=sunward.zone.r3] run scoreboard players set #sunward.sp.route temp 3
execute unless score #sunward.sp.route temp matches 1..3 run return 0

# 同一召唤区为中心、边长 12 的正方体区域（中心 ±6 格，三轴；框尺寸沿 2r-1 口径取 11）内同时最多只能有 1 只僵尸
execute if entity @s[tag=sunward.zone.r1] if entity @e[tag=sunward.zombie,x=-674.5,y=-54,z=117.5,dx=11,dy=11,dz=11] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c该召唤区 6 格正方体范围内已有僵尸，请等待其离开后再召唤。"]
execute if entity @s[tag=sunward.zone.r2] if entity @e[tag=sunward.zombie,x=-653.5,y=-54,z=117.5,dx=11,dy=11,dz=11] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c该召唤区 6 格正方体范围内已有僵尸，请等待其离开后再召唤。"]
execute if entity @s[tag=sunward.zone.r3] if entity @e[tag=sunward.zombie,x=-632.5,y=-54,z=117.5,dx=11,dy=11,dz=11] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c该召唤区 6 格正方体范围内已有僵尸，请等待其离开后再召唤。"]

# 按类型读取召唤费用
scoreboard players set #sunward.sp.cost temp 0
execute if score #sunward.sp.type temp matches 1 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.1 board
execute if score #sunward.sp.type temp matches 2 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.2 board
execute if score #sunward.sp.type temp matches 3 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.3 board
execute if score #sunward.sp.type temp matches 4 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.4 board
execute if score #sunward.sp.type temp matches 5 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.5 board
execute if score #sunward.sp.type temp matches 6 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.6 board
execute if score #sunward.sp.type temp matches 7 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.7 board
execute if score #sunward.sp.type temp matches 8 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.8 board
execute if score #sunward.sp.type temp matches 10 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.10 board
execute if score #sunward.sp.type temp matches 11 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.11 board
execute if score #sunward.sp.type temp matches 12 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.12 board
execute if score #sunward.sp.type temp matches 13 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.13 board
execute if score #sunward.sp.type temp matches 14 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.14 board
execute if score #sunward.sp.type temp matches 15 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.15 board
execute if score #sunward.sp.type temp matches 16 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.16 board
execute if score #sunward.sp.type temp matches 17 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.17 board
execute if score #sunward.sp.type temp matches 18 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.18 board
execute if score #sunward.sp.type temp matches 19 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.19 board
execute if score #sunward.sp.type temp matches 20 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.20 board
execute if score #sunward.sp.type temp matches 21 run scoreboard players operation #sunward.sp.cost temp = sunward.zcfg.cost.21 board

# 资源与上限校验
execute if score sunward.corrupt state < #sunward.sp.cost temp run return run function minecraft:sunward/zone/no_energy
execute if score sunward.zcount board >= sunward.cfg.maxzombies board run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c场上僵尸数量已达上限，请等待部分僵尸被消灭。"]

# 扣费并召唤（@s 位置即对应路线的召唤区中心）
scoreboard players operation sunward.corrupt state -= #sunward.sp.cost temp
function minecraft:sunward/zombie/spawn
tellraw @a[team=sunward,tag=sunward.clicker] ["§a已召唤僵尸！"]
execute as @a[team=sunward,tag=sunward.clicker] at @s run playsound entity.zombie.infect player @s ~ ~ ~ 1 1 1
