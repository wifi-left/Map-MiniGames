# 水平缩圈阶段（phase 3）每 tick 推进
scoreboard players remove pillar.horiz.remain tick 1
execute if score pillar.horiz.remain tick matches ..0 run return run function minecraft:pillar/phase/enter_vertical

# 边界按时间连续平滑收缩（逻辑边界与展示实体同步）
function minecraft:pillar/border/update_bounds_continuous

scoreboard players remove pillar.round.timer tick 1
execute if score pillar.round.timer tick matches ..0 run function minecraft:pillar/map/remove/remove_trigger
