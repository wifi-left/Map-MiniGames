##
## 躲猫猫：动物靠近启用节点的即时提示（每 5 tick）
##
execute if score hide.litlock board matches 1.. run return 0
execute if score hide.e1 board matches 1 if score hide.l1 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 if score hide.l2 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 if score hide.l3 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 if score hide.l4 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 if score hide.l5 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 if score hide.l6 board matches 0 run function hideseek/node/prompt_ani_one with storage hideseek:map nodes[5]
