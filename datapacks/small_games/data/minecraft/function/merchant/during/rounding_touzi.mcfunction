## 商贾传奇：骰子摇动动画推进（state=3 每 tick 调用）
# 总时长固定 2 秒（40 tick）摇动 + 0.5 秒（10 tick）定格
scoreboard players add merchant.roll.time board 1
# 更新展示实体旋转/跳动
function minecraft:merchant/animation/dice_tick
# 摇动阶段：1..40 tick
execute if score merchant.roll.time board matches 1..40 run function minecraft:merchant/animation/dice_shake_tick
# 定格阶段：41..50 tick
execute if score merchant.roll.time board matches 41 run function minecraft:merchant/animation/dice_freeze_enter
execute if score merchant.roll.time board matches 41..50 run function minecraft:merchant/animation/dice_freeze_tick
# 动画结束，进入原走步流程（最终步数已保存在 merchant.jump.step）
execute if score merchant.roll.time board matches 50 run function minecraft:merchant/animation/dice_finish
