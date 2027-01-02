##
## 蓝图筑造：分配第一波上场名单（最多 16 人）
##
execute if score blueprint.assign.slot board matches 16.. run return 0
execute unless entity @a[team=blueprint,scores={blueprint.slot=-1,blueprint.q=0}] run return 0
execute as @a[team=blueprint,scores={blueprint.slot=-1,blueprint.q=0},sort=arbitrary,limit=1] run function blueprint/wave/add_initial
scoreboard players add blueprint.assign.slot board 1
return run function blueprint/wave/assign_initial
