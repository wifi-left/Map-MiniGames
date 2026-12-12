execute if score pigfight.time tick matches 1.. run scoreboard players remove pigfight.time tick 1
title @a[team=pigfight] actionbar ["\u00a7e游戏将在 ",{color:red,score:{objective:"tick",name:"pigfight.time"}},"\u00a7cs \u00a7e后开始"]
execute as @a[team=pigfight] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
execute if score pigfight.time tick matches 0 run function minecraft:pigfight/true_start