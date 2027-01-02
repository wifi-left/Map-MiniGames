##
## 掉落：按名次从高到低输出完整排名
##
tellraw @a[team=platform_drop] ["\n\n§6§l════ 掉落 · 最终排名 ════\n"]
tag @a[team=platform_drop,scores={platform_drop.color=1..16}] remove platform_drop.disp.done
tag @a[team=platform_drop,scores={platform_drop.color=1..16}] remove platform_drop.disp.pick
function minecraft:platform_drop/rank/pick_step
