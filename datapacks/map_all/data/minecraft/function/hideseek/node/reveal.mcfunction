##
## 躲猫猫：准备阶段高亮本局启用的节点（只暴露地点）；猎人出发后继续保持高亮
##
execute if score hide.e1 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 run function hideseek/node/reveal_one with storage hideseek:map nodes[5]
tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"本局启用 ","color":"green"},{"score":{"name":"hide.enabledcnt","objective":"board"},"color":"yellow"},{"text":" 个节点，已全部高亮；猎人出发 15 秒后才可点亮。","color":"green"}]
schedule function hideseek/node/reveal_off 3s replace
