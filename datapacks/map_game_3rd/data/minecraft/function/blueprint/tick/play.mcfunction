##
## 蓝图筑造：波次每 tick 逻辑（计时、掉线清理、材料补给、完成判定）
##
# 所有上场玩家都已离场/掉线：提前结束本波进入过渡
execute unless entity @a[tag=blueprint.wave] run return run function blueprint/wave/end

scoreboard players add blueprint.elapsed board 1
scoreboard players remove blueprint.time board 1
execute if score blueprint.time board matches ..0 run return run function blueprint/wave/end

# 检测掉线的上场玩家并清理其建造台（成绩保留）
execute as @e[tag=blueprint.archive,scores={blueprint.active=1}] run function blueprint/tick/marker_online

# 保持混凝土满组供给
execute as @a[tag=blueprint.wave] run function blueprint/item/ensure

# 7×7×7 逐格完全一致判定（16 个建造台）
function blueprint/tick/check
