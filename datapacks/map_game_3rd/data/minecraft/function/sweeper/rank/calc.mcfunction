
##
## 方块扫雷：对全部玩家档案（含离线/离场）计算竞争名次并写回档案 sweeper.rank
## 规则：累计分高者靠前；同分总用时（tick）短者靠前；仍相同并列（名次 1,2,2,4）
##
execute as @e[tag=sweeper.player] run function minecraft:sweeper/rank/one
