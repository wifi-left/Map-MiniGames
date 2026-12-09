##
## 躲猫猫：70% 进度仍未集齐节点 → 高亮全部已启用节点
## 只放 block_display 轮廓，不改变节点方块与点亮状态；已高亮的节点自动跳过。
##
execute if score hide.e1 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[5]
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"时间已过 70%，剩余节点已全部高亮！","color":"yellow"}]
