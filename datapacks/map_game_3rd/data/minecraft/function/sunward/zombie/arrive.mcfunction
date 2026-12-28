##
## 阳光守卫战：僵尸到达当前路点 → 推进路点索引并加载下一路点目标（执行者 = 僵尸 @s）
##
# 精确贴齐当前路点坐标（避免累计误差与贴地偏差）
execute store result entity @s Pos[0] double 0.001 run data get entity @s data.sunward.tx
execute store result entity @s Pos[1] double 0.001 run data get entity @s data.sunward.ty
execute store result entity @s Pos[2] double 0.001 run data get entity @s data.sunward.tz
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute store result score #sunward.d.zwp temp run data get entity @s data.sunward.zwp
scoreboard players add #sunward.d.zwp temp 1
execute store result entity @s data.sunward.zwp int 1 run scoreboard players get #sunward.d.zwp temp
function minecraft:sunward/route/set
