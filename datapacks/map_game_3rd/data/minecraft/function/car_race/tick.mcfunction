##
## 赛车：每 tick 逻辑（由 map_main/main 在 car.state 1.. 时于 parkourworld 调用）
##
execute unless score car.state state matches 1.. run return 0

# 每 tick 清理玩家周围 5 格内掉落物
execute in parkourworld as @a[team=car.play] at @s run kill @e[type=item,distance=..5]

# 清理离场/掉线玩家遗留的无主赛车与失去坐骑的残留外观展示实体（预备/倒计时/比赛阶段均执行）
tag @e[tag=car.vehicle] remove car.occupied
tag @e[tag=car.visual] remove car.attached
execute in parkourworld as @a[team=car.play,gamemode=adventure] on vehicle run tag @s add car.occupied
execute in parkourworld as @e[tag=car.vehicle] on passengers if entity @s[type=item_display,tag=car.visual] run tag @s add car.attached
execute in parkourworld run kill @e[tag=car.vehicle,tag=!car.occupied]
execute in parkourworld run kill @e[type=item_display,tag=car.visual,tag=!car.attached]

# 旁观观察/倒计时阶段参与者全部离场或掉线：提前结算
execute if score car.state state matches 2..3 unless entity @a[team=car.play] run return run function minecraft:car_race/over/over

# 仅正式比赛（状态 4）执行对局逻辑
execute unless score car.state state matches 4 run return 0

# 没有仍在参赛（冒险模式）的参与者：直接提前结算
execute unless entity @a[team=car.play,gamemode=adventure] run return run function minecraft:car_race/over/over

# 检查点/终点区域判定（顺序：检查点1 -> 检查点2 -> 起点/终点；边缘触发避免重复计圈）
execute in parkourworld as @a[team=car.play,gamemode=adventure] at @s unless entity @s[x=637,y=-59,z=-113,dx=9,dy=4,dz=9] run tag @s remove car.in.finish
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.in.finish] at @s if entity @s[x=637,y=-59,z=-113,dx=9,dy=4,dz=9] run function minecraft:car_race/lap/enter_finish
execute in parkourworld as @a[team=car.play,gamemode=adventure,scores={car.cp=0}] at @s if entity @s[x=683,y=-58,z=-92,dx=2,dy=2,dz=6] run function minecraft:car_race/lap/enter_cp1
execute in parkourworld as @a[team=car.play,gamemode=adventure,scores={car.cp=1}] at @s if entity @s[x=558,y=-59,z=-144,dx=10,dy=3,dz=2] run function minecraft:car_race/lap/enter_cp2

# 状态/增益计时递减
scoreboard players remove @a[team=car.play,gamemode=adventure,scores={car.boost=1..}] car.boost 1
scoreboard players remove @a[team=car.play,gamemode=adventure,scores={car.shield=1..}] car.shield 1
scoreboard players remove @a[team=car.play,gamemode=adventure,scores={car.slow=1..}] car.slow 1
execute as @a[team=car.play,gamemode=adventure,scores={car.slow=..0}] run tag @s remove car.slow.50
execute as @a[team=car.play,gamemode=adventure,scores={car.slow=..0}] run tag @s remove car.slow.40

# 掉出场地/坐骑异常复位
execute in parkourworld as @a[team=car.play,gamemode=adventure] at @s unless entity @s[x=514,y=-64,z=-236,dx=255,dy=36,dz=255] run function minecraft:car_race/reset/use

# 输入检测与赛车轮子逻辑
execute in parkourworld as @a[team=car.play,gamemode=adventure] at @s run function minecraft:car_race/car/player_tick

# 道具点刷新、陷阱与追踪弹（每 tick 每位玩家最多拾取 1 个点）
tag @a[team=car.play] remove car.picked
execute in parkourworld as @e[type=item_display,tag=car.point] at @s run function minecraft:car_race/points/tick
execute in parkourworld as @e[type=item_display,tag=car.trap] at @s run function minecraft:car_race/item/trap_tick
execute in parkourworld as @e[type=item_display,tag=car.bullet] at @s run function minecraft:car_race/item/bullet_tick
