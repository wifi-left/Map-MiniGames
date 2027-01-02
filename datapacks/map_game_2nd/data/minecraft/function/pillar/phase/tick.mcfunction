# 每 tick 推进主阶段计时（仅在 state=3 时由 pillar/tick 调用）
scoreboard players remove pillar.time.remain tick 1
execute if score pillar.time.remain tick matches ..0 run return run function minecraft:pillar/step/timeout/timeout

execute if score pillar.phase board matches 3 run function minecraft:pillar/phase/horizontal_tick
execute if score pillar.phase board matches 4 unless score pillar.phase.changed board matches 1 run function minecraft:pillar/phase/vertical_tick
scoreboard players set pillar.phase.changed board 0

# 更新边界展示实体墙（位置/缩放随缩圈与竖直顶界同步）
execute if score pillar.phase board matches 3..5 run function minecraft:pillar/border/display_update
