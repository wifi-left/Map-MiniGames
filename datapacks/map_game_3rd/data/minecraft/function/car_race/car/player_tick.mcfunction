##
## 赛车：骑行状态检测与输入驱动（执行者=玩家 @s）
## W 加速 / S 减速倒车 / A、D 转向 / 空格手刹；每 tick 写入玩家 car.speed 与坐骑 Motion/Rotation
##
# 确认坐骑存在且为我方赛车，否则自动复位
scoreboard players set car.tmp.hasveh temp 0
execute on vehicle if entity @s[tag=car.vehicle] run scoreboard players set car.tmp.hasveh temp 1
execute if score car.tmp.hasveh temp matches 0 run return run function minecraft:car_race/reset/use
execute on vehicle if entity @s[tag=car.vehicle] run tag @s add car.occupied
tag @s add car.riding

# 读取当前朝向
execute on vehicle store result score car.tmp.yaw temp run data get entity @s Rotation[0] 1

# 地形检测：用坐骑（盔甲架脚底）位置检测脚下方块：light_blue_wool 加速 ×1.5、black_wool 减速 ×0.6
tag @s remove car.terrain.fast
tag @s remove car.terrain.slow
scoreboard players set car.tmp.fast temp 0
scoreboard players set car.tmp.slow temp 0
execute on vehicle at @s if block ~ ~-0.1 ~ light_blue_wool run scoreboard players set car.tmp.fast temp 1
execute on vehicle at @s if block ~ ~-0.1 ~ black_wool run scoreboard players set car.tmp.slow temp 1
execute if score car.tmp.fast temp matches 1 run tag @s add car.terrain.fast
execute if score car.tmp.slow temp matches 1 run tag @s add car.terrain.slow

# 速度上限：基础 × 冲刺(1.35) × 地形 × 减速
scoreboard players operation car.tmp.cap temp = car.cfg.max board
execute if score @s car.boost matches 1.. run scoreboard players operation car.tmp.cap temp *= car.const.135 board
execute if score @s car.boost matches 1.. run scoreboard players operation car.tmp.cap temp /= car.const.100 board
execute if entity @s[tag=car.terrain.fast] run scoreboard players operation car.tmp.cap temp *= car.const.150 board
execute if entity @s[tag=car.terrain.fast] run scoreboard players operation car.tmp.cap temp /= car.const.100 board
execute if entity @s[tag=car.terrain.slow] run scoreboard players operation car.tmp.cap temp *= car.const.60 board
execute if entity @s[tag=car.terrain.slow] run scoreboard players operation car.tmp.cap temp /= car.const.100 board
execute if score @s car.slow matches 1.. if entity @s[tag=car.slow.50] run scoreboard players operation car.tmp.cap temp *= car.const.50 board
execute if score @s car.slow matches 1.. if entity @s[tag=car.slow.50] run scoreboard players operation car.tmp.cap temp /= car.const.100 board
execute if score @s car.slow matches 1.. if entity @s[tag=car.slow.40] run scoreboard players operation car.tmp.cap temp *= car.const.60 board
execute if score @s car.slow matches 1.. if entity @s[tag=car.slow.40] run scoreboard players operation car.tmp.cap temp /= car.const.100 board

# 加速度：基础 × 冲刺(1.35)
scoreboard players operation car.tmp.acc temp = car.cfg.acc board
execute if score @s car.boost matches 1.. run scoreboard players operation car.tmp.acc temp *= car.const.135 board
execute if score @s car.boost matches 1.. run scoreboard players operation car.tmp.acc temp /= car.const.100 board

# 输入：空格手刹；W/S 加速/减速倒车；无输入自然滑行
execute if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"jump":true}}}} run function minecraft:car_race/car/handbrake
execute unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"jump":true}}}} if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"forward":true}}}} run function minecraft:car_race/car/forward
execute unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"jump":true}}}} unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"forward":true}}}} if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"backward":true}}}} run function minecraft:car_race/car/backward
execute unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"jump":true}}}} unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"forward":true}}}} unless predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"backward":true}}}} run function minecraft:car_race/car/coast

# 速度夹紧：正向上限 cap、倒车上限 -rev
# 超出当前上限（如离开加速带后）不硬截断，而是按 overcap 缓慢滑落回上限
scoreboard players operation car.tmp.rev temp = car.cfg.rev board
scoreboard players operation car.tmp.rev temp *= car.const.m1 board
scoreboard players set car.tmp.over temp 0
execute if score @s car.speed > car.tmp.cap temp run scoreboard players set car.tmp.over temp 1
execute if score car.tmp.over temp matches 1 run scoreboard players operation @s car.speed -= car.cfg.overcap board
execute if score car.tmp.over temp matches 1 if score @s car.speed < car.tmp.cap temp run scoreboard players operation @s car.speed = car.tmp.cap temp
execute if score @s car.speed < car.tmp.rev temp run scoreboard players operation @s car.speed = car.tmp.rev temp

# 转向角度：速度越高每次转动角度越小（低速 cfg.turn，满速 linear 降到 cfg.turn.min）
scoreboard players operation car.tmp.turn temp = car.cfg.turn board
scoreboard players operation car.tmp.turnloss temp = car.cfg.turn board
scoreboard players operation car.tmp.turnloss temp -= car.cfg.turn.min board
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.turnloss temp *= @s car.speed
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.turnloss temp /= car.tmp.cap temp
execute if score @s car.speed matches ..0 run scoreboard players set car.tmp.turnloss temp 0
scoreboard players operation car.tmp.turn temp -= car.tmp.turnloss temp
execute if score car.tmp.turn temp < car.cfg.turn.min board run scoreboard players operation car.tmp.turn temp = car.cfg.turn.min board

# 转向：A 左转（yaw 减）、D 右转（yaw 加）；转弯时略微降速
scoreboard players set car.tmp.turning temp 0
execute if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"left":true}}}} run scoreboard players operation car.tmp.yaw temp -= car.tmp.turn temp
execute if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"left":true}}}} run scoreboard players set car.tmp.turning temp 1
execute if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"right":true}}}} run scoreboard players operation car.tmp.yaw temp += car.tmp.turn temp
execute if predicate {"type":"entity_properties","entity":"this","predicate":{"type_specific/player":{"input":{"right":true}}}} run scoreboard players set car.tmp.turning temp 1
execute if score car.tmp.turning temp matches 1 if score @s car.speed matches 1.. run function minecraft:car_race/car/turn_drag
execute on vehicle store result entity @s Rotation[0] float 1 run scoreboard players get car.tmp.yaw temp
# 外观展示实体朝向同步为车朝向
execute on vehicle on passengers if entity @s[type=item_display,tag=car.visual] store result entity @s Rotation[0] float 1 run scoreboard players get car.tmp.yaw temp

# ===== 碰撞与台阶检测 =====
# 探测点：脚底上方 0.1 格所在方块（A）与再上一格（B）。
# 允许：平地/半砖 -> 半砖（+0.5）；半砖 -> 整格（0.5 高差）。
# 禁止：平地 -> 整格（1.0 高差，视为围墙/路缘）。
execute on vehicle run tag @s remove car.blocked
execute on vehicle run tag @s remove car.step.half
execute on vehicle run tag @s remove car.on_slab
# 站在下半砖上：脚底为半格高度
execute on vehicle at @s if block ~ ~-0.1 ~ #minecraft:slabs run tag @s add car.on_slab

# ---- 前进（速度 >= 0）：在前方 0.8 格探测 ----
# 未站半砖 + A 半砖 + B 空气 -> 上 0.5 格
execute if score @s car.speed matches 0.. on vehicle at @s positioned ^ ^ ^0.8 unless entity @s[tag=car.on_slab] if block ~ ~0.1 ~ #minecraft:slabs if block ~ ~1.1 ~ air run tag @s add car.step.half
# 已站半砖 + A 整格实心 + B 空气 -> 上 0.5 格
execute if score @s car.speed matches 0.. on vehicle at @s positioned ^ ^ ^0.8 if entity @s[tag=car.on_slab] unless block ~ ~0.1 ~ air unless block ~ ~0.1 ~ #minecraft:slabs if block ~ ~1.1 ~ air run tag @s add car.step.half
# 阻挡：A 非空气且不是可上的半砖（整格方块 = 平地 1.0 高差也不行）
execute if score @s car.speed matches 0.. on vehicle at @s positioned ^ ^ ^0.8 unless block ~ ~0.1 ~ air unless block ~ ~0.1 ~ #minecraft:slabs unless entity @s[tag=car.step.half] run tag @s add car.blocked
# 阻挡：A 空气但 B 非空气（高于 1 格）
execute if score @s car.speed matches 0.. on vehicle at @s positioned ^ ^ ^0.8 if block ~ ~0.1 ~ air unless block ~ ~1.1 ~ air run tag @s add car.blocked
# 阻挡：半砖上方无空间
execute if score @s car.speed matches 0.. on vehicle at @s positioned ^ ^ ^0.8 if block ~ ~0.1 ~ #minecraft:slabs unless block ~ ~1.1 ~ air run tag @s add car.blocked

# ---- 倒车（速度 <= -1）：在后方 0.8 格探测 ----
execute if score @s car.speed matches ..-1 on vehicle at @s positioned ^ ^ ^-0.8 unless entity @s[tag=car.on_slab] if block ~ ~0.1 ~ #minecraft:slabs if block ~ ~1.1 ~ air run tag @s add car.step.half
execute if score @s car.speed matches ..-1 on vehicle at @s positioned ^ ^ ^-0.8 if entity @s[tag=car.on_slab] unless block ~ ~0.1 ~ air unless block ~ ~0.1 ~ #minecraft:slabs if block ~ ~1.1 ~ air run tag @s add car.step.half
execute if score @s car.speed matches ..-1 on vehicle at @s positioned ^ ^ ^-0.8 unless block ~ ~0.1 ~ air unless block ~ ~0.1 ~ #minecraft:slabs unless entity @s[tag=car.step.half] run tag @s add car.blocked
execute if score @s car.speed matches ..-1 on vehicle at @s positioned ^ ^ ^-0.8 if block ~ ~0.1 ~ air unless block ~ ~1.1 ~ air run tag @s add car.blocked
execute if score @s car.speed matches ..-1 on vehicle at @s positioned ^ ^ ^-0.8 if block ~ ~0.1 ~ #minecraft:slabs unless block ~ ~1.1 ~ air run tag @s add car.blocked

# 抬升：上移 0.5 格（落点正好是半砖/上一级顶面）
execute on vehicle if entity @s[tag=car.step.half] at @s run tp @s ~ ~0.5 ~
execute on vehicle run tag @s remove car.step.half
execute on vehicle run tag @s remove car.on_slab
# 撞墙：速度归零并被挡住
scoreboard players set car.tmp.blocked temp 0
execute on vehicle if entity @s[tag=car.blocked] run scoreboard players set car.tmp.blocked temp 1
execute if score car.tmp.blocked temp matches 1 run scoreboard players set @s car.speed 0

# 由速度与朝向计算 Motion（/compute 提供 sin/cos；单位 0.001 格/刻）
execute store result storage minecraft:car_race yaw double 1 run scoreboard players get car.tmp.yaw temp
execute store result score car.tmp.sin temp run compute default float car_race:sin_yaw 1000
execute store result score car.tmp.cos temp run compute default float car_race:cos_yaw 1000
scoreboard players operation car.tmp.vx temp = car.tmp.sin temp
scoreboard players operation car.tmp.vx temp *= @s car.speed
scoreboard players operation car.tmp.vx temp /= car.const.1000 board
scoreboard players operation car.tmp.vx temp *= car.const.m1 board
scoreboard players operation car.tmp.vz temp = car.tmp.cos temp
scoreboard players operation car.tmp.vz temp *= @s car.speed
scoreboard players operation car.tmp.vz temp /= car.const.1000 board
execute on vehicle store result entity @s Motion[0] double 0.001 run scoreboard players get car.tmp.vx temp
execute on vehicle store result entity @s Motion[2] double 0.001 run scoreboard players get car.tmp.vz temp
