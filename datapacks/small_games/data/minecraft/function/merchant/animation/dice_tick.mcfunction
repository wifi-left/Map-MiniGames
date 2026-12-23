## 商贾传奇：每 tick 更新骰子展示实体（摇动阶段旋转+上下跳动，定格阶段固定朝向）
execute if score merchant.roll.time board matches 1..40 as @e[type=item_display,tag=merchant.dice] at @s run function minecraft:merchant/animation/dice_anim
execute if score merchant.roll.time board matches 41 as @e[type=item_display,tag=merchant.dice] run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f]}}
