##
## 采蜜大作战：按名次从高到低输出完整排名
##
tellraw @a[team=finder] ["\n\n§6§l════ 采蜜大作战 · 最终排名 ════\n"]
tag @a[tag=finder.play] remove finder.disp.done
tag @a[tag=finder.play] remove finder.disp.pick
function minecraft:finder/collect/rank/pick_step
