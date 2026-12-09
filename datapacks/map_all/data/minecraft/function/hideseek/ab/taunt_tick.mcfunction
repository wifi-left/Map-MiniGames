##
## 躲猫猫：嘲讽每秒发光与判定（以正在嘲讽的动物为 @s 执行）
##
effect give @s glowing 1 25 true
scoreboard players remove @s hide.tauntwin 1
execute if score @s hide.taunt matches 1.. run scoreboard players remove @s hide.taunt 1
execute if score @s hide.tauntwin matches ..0 run function hideseek/ab/taunt_success
