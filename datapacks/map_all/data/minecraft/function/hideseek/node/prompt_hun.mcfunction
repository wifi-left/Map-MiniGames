##
## 躲猫猫：猎人靠近启用节点的即时提示（每 5 tick）
##
execute if score hide.e1 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 run function hideseek/node/prompt_hun_one with storage hideseek:map nodes[5]
