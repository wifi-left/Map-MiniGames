##
## 幽匿潜行：按名次从高到低输出完整排名
##
tellraw @a[team=sculk] ["\n\n§6§l════ 幽匿潜行 · 最终排名 ════\n"]
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.disp.done
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.disp.pick
function minecraft:sculk/rank/pick_step
