##
## 阳光守卫战：僵尸到达当前路点 → 推进路点索引并加载下一路点目标（执行者 = 僵尸 @s）
##
# 精确贴齐当前路点坐标（避免累计误差与贴地偏差）
execute store result entity @s Pos[0] double 0.001 run scoreboard players get @s sunward.tx
execute store result entity @s Pos[1] double 0.001 run scoreboard players get @s sunward.ty
execute store result entity @s Pos[2] double 0.001 run scoreboard players get @s sunward.tz
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
scoreboard players add @s sunward.zwp 1
function minecraft:sunward/route/set
