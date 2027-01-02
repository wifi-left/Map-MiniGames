##
## 节奏回响：结算展示（前 5 名 + 每位在线参与者自己的名次与成绩）
##
tellraw @a[team=rhythm] ["\n\n§6§l════ 节奏回响 · 最终排名（前 5 名） ════\n"]

# 展示前 5 名（按 order 顺序输出 rank<=5 的档案，同分并列一并展示）
scoreboard players operation rhythm.disp.n board = rhythm.pcount board
scoreboard players set rhythm.disp.i board 0
function minecraft:rhythm/over/loop_top

tellraw @a[team=rhythm] ["\n§7（仅展示前 5 名；你的名次与成绩见下方）\n"]

# 每位在线参与者自己的名次与成绩
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run function minecraft:rhythm/over/show_self
