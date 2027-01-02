# 蹴鞠：箭矢落地/命中方块处理（执行者=箭矢，位置=落点）
execute unless score ballgame.type board matches 3 run kill @s
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run kill @s
execute unless score ballgame.state state matches 1..99 run return 0
# 持球者已离场/掉线（场上无在线持球者）：移除无主箭矢与轨迹，球交由 tick 兜底重新生成
execute unless entity @a[team=ballgame,tag=cuju.holder] run kill @e[type=marker,tag=cuju.arrow.trail]
execute unless entity @a[team=ballgame,tag=cuju.holder] run kill @s
execute unless entity @a[team=ballgame,tag=cuju.holder] run return 0
# 先判定是否处于球门范围
function minecraft:ballgame/cuju/arrow/check_goal
execute if entity @s[tag=cuju.goalhit.red] if score cuju.lastteam board matches 1 run return run function minecraft:ballgame/cuju/score/a
execute if entity @s[tag=cuju.goalhit.blue] if score cuju.lastteam board matches 2 run return run function minecraft:ballgame/cuju/score/b
execute if entity @s[tag=cuju.goalhit.red] run return run function minecraft:ballgame/cuju/arrow/own_goal
execute if entity @s[tag=cuju.goalhit.blue] run return run function minecraft:ballgame/cuju/arrow/own_goal
# 出界：仅落地点 y >= -45 判定出界，返回中心自由球点
execute store result score cuju.ay board run data get entity @s Pos[1] 100
execute if score cuju.ay board matches -4500.. run return run function minecraft:ballgame/cuju/arrow/out_of_bounds
# 边界墙：优先从边界掉回场内，而不是传给对方
execute unless entity @s[x=972.5,y=-100,z=-223.5,dx=25,dy=200,dz=101] run return run function minecraft:ballgame/cuju/arrow/boundary_rebound
# 内场墙（非空气方块）：按足球规则传给最近需要球权的队伍最近玩家
execute unless block ~ ~ ~ air run return run function minecraft:ballgame/cuju/arrow/wall_pass
# 普通落地：在落点生成新的自由球
return run function minecraft:ballgame/cuju/arrow/land_ball