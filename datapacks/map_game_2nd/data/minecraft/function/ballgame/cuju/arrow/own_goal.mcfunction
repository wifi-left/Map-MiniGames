# 蹴鞠：命中己方球门不计分，在落点生成自由球（执行者=箭矢）
kill @e[type=marker,tag=cuju.arrow.trail]
tag @a[team=ballgame] remove cuju.shooter
tag @a[team=ballgame] remove cuju.holder
function minecraft:ballgame/cuju/ball/spawn
kill @s