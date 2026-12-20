##
## 蓝图筑造：波次结束时展示当前累计排名（前 5 名 + 每位在线玩家自己的名次/成绩）
##
function blueprint/rank/calc
tellraw @a[team=blueprint] ["\n\n§6§l════ 蓝图筑造 · 当前累计排名（前 5 名） ════\n"]
scoreboard players set blueprint.disp.pos board 1
function blueprint/rank/show
tellraw @a[team=blueprint] ["§7（仅展示前 5 名；你的名次与成绩见下方）"]
execute as @a[team=blueprint] run function blueprint/rank/self_show
