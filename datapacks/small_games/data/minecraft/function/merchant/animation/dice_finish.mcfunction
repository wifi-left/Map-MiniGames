## 商贾传奇：骰子动画结束，清理展示实体并进入原走步流程
function minecraft:merchant/animation/dice_clean
title @a[tag=play.total] times 10 70 20
scoreboard players set merchant.roll.time board 0
scoreboard players set merchant.roll.next board 0
execute as @a[tag=merchant.turn.now,gamemode=adventure,limit=1] run function minecraft:merchant/player/get_random_steps
