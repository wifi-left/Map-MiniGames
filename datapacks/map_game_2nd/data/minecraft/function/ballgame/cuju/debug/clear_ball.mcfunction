# 蹴鞠调试：清除自由球与场上箭矢
function minecraft:ballgame/cuju/ball/clear
execute in overworld run kill @e[type=arrow,tag=cuju.arrow]
execute in overworld run kill @e[type=marker,tag=cuju.arrow.trail]
tellraw @s ["\u00a7a[调试] 已清除自由球与箭矢"]