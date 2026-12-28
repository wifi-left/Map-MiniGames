##
## 激流回旋：进入检查点区域（检查点 1：x 640..643、y -47..-41、z -226..-216）
## 执行者 = 进入区域的参赛玩家；同一圈内只标记一次
##
tag @s add riptide.in_cp
execute if entity @s[tag=riptide.checkpoint] run return 0
tag @s add riptide.checkpoint
title @s title {"text":""}
title @s subtitle {"text":"你已到达检查点","color":"aqua","bold":true}
playsound block.note_block.pling player @s ~ ~ ~ 1 1.5 1
