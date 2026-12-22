##
## 掉落：每轮挑选尚未展示且名次最好的玩家并输出一行
##
execute unless entity @a[tag=platform_drop.play,tag=!platform_drop.disp.done] run return 0
scoreboard players set platform_drop.disp.cur board 999999
tag @a[tag=platform_drop.play,tag=!platform_drop.disp.done] remove platform_drop.disp.pick
execute as @a[tag=platform_drop.play,tag=!platform_drop.disp.done] run function minecraft:platform_drop/rank/pick_best
execute as @a[tag=platform_drop.disp.pick,limit=1] run function minecraft:platform_drop/rank/show_row
tag @a[tag=platform_drop.disp.pick] add platform_drop.disp.done
tag @a[tag=platform_drop.disp.pick] remove platform_drop.disp.pick
return run function minecraft:platform_drop/rank/pick_step
