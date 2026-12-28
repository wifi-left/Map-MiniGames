##
## 蓝图筑造：对全部档案 marker（含离线/离场）计算竞争名次
## 规则：完成数多者靠前；完成数相同则完成最后一张的波次内用时短者靠前；仍相同并列（1,2,2,4）
##
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] run scoreboard players set @s blueprint.rank 0
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] run function blueprint/rank/one
