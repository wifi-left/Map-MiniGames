# 蹴鞠：箭落地/命中方块，在落点生成新的自由球（执行者=箭矢）
kill @e[type=marker,tag=cuju.arrow.trail]
tag @a[team=ballgame] remove cuju.shooter
tag @a[team=ballgame] remove cuju.holder
function minecraft:ballgame/cuju/ball/spawn
kill @s