# 蹴鞠：持球者离场/掉线后的兜底清理（由 tick 调用；不依赖离场玩家实体、标签或物品）
# 无在线持球者时：清理无主箭矢/轨迹、抢断累计与射手标记；球由 tick 末尾兜底重新生成
execute if score ballgame.type board matches 3 unless score ballgame.state state matches 1 run return 0
execute if entity @a[team=ballgame,tag=cuju.holder] run return 0
execute in overworld run kill @e[type=arrow,tag=cuju.arrow]
execute in overworld run kill @e[type=marker,tag=cuju.arrow.trail]
scoreboard players set cuju.tackle board 0
tag @a[team=ballgame] remove cuju.tackle.last
tag @a[team=ballgame] remove cuju.tackle.victim
tag @a[team=ballgame] remove cuju.shooter
