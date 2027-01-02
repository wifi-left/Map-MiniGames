##
## 幽匿潜行：每轮挑选尚未展示且名次最好的玩家并输出一行
##
execute unless entity @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.disp.done] run return 0
scoreboard players set sculk.disp.cur board 999999
tag @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.disp.done] remove sculk.disp.pick
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.disp.done] run function minecraft:sculk/rank/pick_best
execute as @a[team=sculk,tag=sculk.disp.pick,limit=1] run function minecraft:sculk/rank/show_row
tag @a[team=sculk,tag=sculk.disp.pick] add sculk.disp.done
tag @a[team=sculk,tag=sculk.disp.pick] remove sculk.disp.pick
return run function minecraft:sculk/rank/pick_step
