##
## 躲猫猫：节点每 0.5 秒的视觉提示
## - 已点亮：升起光柱
## - 未点亮：冒灵魂火焰粒子（弱提示，靠近才明显）
##
execute if score hide.l1 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[0]
execute if score hide.l2 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[1]
execute if score hide.l3 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[2]
execute if score hide.l4 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[3]
execute if score hide.l5 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[4]
execute if score hide.l6 board matches 1 run function hideseek/node/beam_one with storage hideseek:map nodes[5]

execute if score hide.e1 board matches 1 if score hide.l1 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 if score hide.l2 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 if score hide.l3 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 if score hide.l4 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 if score hide.l5 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 if score hide.l6 board matches 0 run function hideseek/node/hint_one with storage hideseek:map nodes[5]
