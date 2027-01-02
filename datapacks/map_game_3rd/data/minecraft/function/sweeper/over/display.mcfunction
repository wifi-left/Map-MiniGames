
##
## 方块扫雷：结算展示（前 5 名 + 每位在线参与者自己的名次/累计分/总用时）
##
tellraw @a[team=sweeper] ["\n\n\u00a76\u00a7l════ 方块扫雷 · 最终排名（前 5 名） ════\n"]
scoreboard players set sweeper.disp.r board 1
function minecraft:sweeper/over/display_loop
tellraw @a[team=sweeper] ["\n\u00a77（仅展示前 5 名；你的名次与成绩见下方）\n"]
execute as @a[team=sweeper,scores={sweeper.idx=0..}] run function minecraft:sweeper/over/show_self
