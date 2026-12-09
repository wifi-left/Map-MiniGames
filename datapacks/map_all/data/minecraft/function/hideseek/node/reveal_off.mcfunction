##
## 躲猫猫：准备阶段的光柱结束，恢复未点亮（已经点亮的节点保持点亮）
##
execute if score hide.e1 board matches 1 if score hide.l1 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 if score hide.l2 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 if score hide.l3 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 if score hide.l4 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 if score hide.l5 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 if score hide.l6 board matches 0 run function hideseek/node/off_one with storage hideseek:map nodes[5]
