##
## 躲猫猫：给击倒者加分（以猎人 @s 执行；victim 上下文在 board 的 hide.victim.once / hide.tauntbonus）
##
execute if score hide.victim.once board matches 0 run function hideseek/cp/add {n:3}
execute if score hide.victim.once board matches 0 run tellraw @s [{"text":"[躲猫猫] 首次击倒一名躲避者，贡献 +3",color:"green"}]
execute if score hide.tauntbonus board matches 1 run function hideseek/cp/add {n:2}
execute if score hide.tauntbonus board matches 1 run tellraw @s [{"text":"[躲猫猫] 击倒正在嘲讽的目标，额外 +2",color:"green"}]
