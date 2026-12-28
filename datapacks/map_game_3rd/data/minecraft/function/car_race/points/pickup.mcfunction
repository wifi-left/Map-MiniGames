##
## 赛车：道具点拾取（执行者=玩家 @s，执行位置=道具点）
## 同一圈同一条道具带只允许拾取一次；按当前名次轻度倾斜权重
##
# 该道具带本圈已被本玩家领取 -> 不拾取、道具点保留
execute if score car.tmp.ptband temp matches 1 if entity @s[tag=car.band.1] run return 0
execute if score car.tmp.ptband temp matches 2 if entity @s[tag=car.band.2] run return 0
execute if score car.tmp.ptband temp matches 3 if entity @s[tag=car.band.3] run return 0
execute if score car.tmp.ptband temp matches 4 if entity @s[tag=car.band.4] run return 0
execute if score car.tmp.ptband temp matches 5 if entity @s[tag=car.band.5] run return 0

# 领先判定：名次 * 2 <= 总人数 视为领先
scoreboard players operation car.tmp.lead temp = @s car.rank
scoreboard players operation car.tmp.lead temp *= car.const.2 board
execute if score car.tmp.lead temp <= car.race.players board run scoreboard players set car.tmp.lead temp 1
execute if score car.tmp.lead temp > car.race.players board run scoreboard players set car.tmp.lead temp 0

# 随机 1..100
execute store result score car.tmp.roll temp run random value 1..100

# 落后权重：冲刺 30 / 护盾 10 / 陷阱 15 / 追踪 25 / 烟雾 20
execute if score car.tmp.lead temp matches 0 if score car.tmp.roll temp matches 1..30 run scoreboard players set car.tmp.item temp 1
execute if score car.tmp.lead temp matches 0 if score car.tmp.roll temp matches 31..40 run scoreboard players set car.tmp.item temp 2
execute if score car.tmp.lead temp matches 0 if score car.tmp.roll temp matches 41..55 run scoreboard players set car.tmp.item temp 3
execute if score car.tmp.lead temp matches 0 if score car.tmp.roll temp matches 56..80 run scoreboard players set car.tmp.item temp 4
execute if score car.tmp.lead temp matches 0 if score car.tmp.roll temp matches 81..100 run scoreboard players set car.tmp.item temp 5

# 领先权重：冲刺 15 / 护盾 25 / 陷阱 25 / 追踪 15 / 烟雾 20
execute if score car.tmp.lead temp matches 1 if score car.tmp.roll temp matches 1..15 run scoreboard players set car.tmp.item temp 1
execute if score car.tmp.lead temp matches 1 if score car.tmp.roll temp matches 16..40 run scoreboard players set car.tmp.item temp 2
execute if score car.tmp.lead temp matches 1 if score car.tmp.roll temp matches 41..65 run scoreboard players set car.tmp.item temp 3
execute if score car.tmp.lead temp matches 1 if score car.tmp.roll temp matches 66..80 run scoreboard players set car.tmp.item temp 4
execute if score car.tmp.lead temp matches 1 if score car.tmp.roll temp matches 81..100 run scoreboard players set car.tmp.item temp 5

function minecraft:car_race/item/give_selected
tag @s add car.picked
execute if score car.tmp.ptband temp matches 1 run tag @s add car.band.1
execute if score car.tmp.ptband temp matches 2 run tag @s add car.band.2
execute if score car.tmp.ptband temp matches 3 run tag @s add car.band.3
execute if score car.tmp.ptband temp matches 4 run tag @s add car.band.4
execute if score car.tmp.ptband temp matches 5 run tag @s add car.band.5

# 拾取后道具点进入 15 秒冷却并隐藏显示
execute as @e[type=item_display,tag=car.point,distance=..2.5,limit=1,sort=nearest] run function minecraft:car_race/points/picked
execute at @s run playsound entity.item.pickup player @s ~ ~ ~ 1 1.2 1
title @s actionbar {"text":"拾取到 1 件道具！右键使用","color":"green"}
