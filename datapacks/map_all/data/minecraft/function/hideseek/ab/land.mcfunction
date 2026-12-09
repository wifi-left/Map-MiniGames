##
## 躲猫猫：冲刺飞行结束（落地）——恢复隐身，伪装会重新跟随玩家
##
tag @s remove hide.flying
execute if entity @s[team=hide.play.ani] run effect give @s minecraft:invisibility infinite 0 true
execute if entity @s[team=hide.play.ani] run effect give @s minecraft:water_breathing infinite 0 true
