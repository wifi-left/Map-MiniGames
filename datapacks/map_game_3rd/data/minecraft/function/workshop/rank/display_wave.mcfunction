##
## 工坊大师：波次结束时展示当前累计排名（前 5 名 + 每位在线玩家自己的名次/成绩）
##
function workshop/rank/calc
execute if score workshop.cfg.bingo board matches 0 run tellraw @a[team=workshop] ["\n\n§6§l════ 工坊大师 · 当前累计排名（前 5 名） ════\n"]
execute if score workshop.cfg.bingo board matches 1 run tellraw @a[team=workshop] ["\n\n§6§l════ 工坊大师 · Bingo 当前累计排名（前 5 名） ════\n"]
scoreboard players set workshop.disp.pos board 1
function workshop/rank/show
tellraw @a[team=workshop] ["§7（仅展示前 5 名；你的名次与成绩见下方）"]
execute as @a[team=workshop] run function workshop/rank/self_show
