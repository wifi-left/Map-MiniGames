##
## 激流回旋：进入起点/终点区域（x 640..642、y -47..-41、z -1..9）
## 未到检查点时提示不计圈；到达检查点则紧接着由 at_finish 结算一圈
##
tag @s add riptide.in_finish
execute if entity @s[tag=riptide.checkpoint] run return 0
title @s actionbar {"text":"✖ 需先到达检查点再回终点才计圈","color":"red"}
playsound block.note_block.bass player @s ~ ~ ~ 1 1 1
