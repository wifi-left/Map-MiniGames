##
## 采蜜大作战：每轮挑选尚未展示且名次最好的玩家并输出一行
##
execute unless entity @a[team=finder,scores={finder.score=-2147483648..},tag=!finder.disp.done] run return 0
scoreboard players set finder.disp.cur board 999999
tag @a[team=finder,scores={finder.score=-2147483648..},tag=!finder.disp.done] remove finder.disp.pick
execute as @a[team=finder,scores={finder.score=-2147483648..},tag=!finder.disp.done] run function minecraft:finder/collect/rank/pick_best
execute as @a[tag=finder.disp.pick,limit=1] run function minecraft:finder/collect/rank/show_row
tag @a[tag=finder.disp.pick] add finder.disp.done
tag @a[tag=finder.disp.pick] remove finder.disp.pick
return run function minecraft:finder/collect/rank/pick_step
