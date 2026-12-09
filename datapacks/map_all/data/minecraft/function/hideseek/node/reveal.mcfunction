##
## 躲猫猫：猎人出发后一次性高亮全部启用节点（出发前不暴露位置，避免提前蹲点）
##
execute if score hide.e1 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 run function hideseek/node/late_reveal_one with storage hideseek:map nodes[5]
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"猎人已出发，本局 ","color":"yellow"},{"score":{"name":"hide.enabledcnt","objective":"board"},"color":"yellow"},{"text":" 个节点位置已全部高亮！","color":"yellow"}]
