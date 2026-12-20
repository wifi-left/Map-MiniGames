##
## 工坊大师：从当前档位 tpool 随机无重复抽取 cfg.sample_per_tier 张到 pool（大范围随机取余）
##
execute unless score workshop.shuffle.take board matches 1.. run return 0
execute store result score workshop.shuffle.roll board run random value 0..1000000
scoreboard players operation workshop.shuffle.roll board %= workshop.shuffle.tierleft board
execute store result storage workshop:tmp shuf.i int 1 run scoreboard players get workshop.shuffle.roll board
function workshop/shuffle/pick_tier with storage workshop:tmp shuf
scoreboard players remove workshop.shuffle.tierleft board 1
scoreboard players remove workshop.shuffle.take board 1
return run function workshop/shuffle/take_tier
