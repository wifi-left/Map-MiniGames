##
## 躲猫猫：调试 —— 打印 6 个节点坐标与启用标记
## 用法：/function hideseek/debug/nodes
##
tellraw @s [{"text":"[躲猫猫] 本局启用节点数：","color":"gray"},{"score":{"name":"hide.enabledcnt","objective":"board"},"color":"gold"}]
function hideseek/debug/node_line with storage hideseek:map nodes[0]
function hideseek/debug/node_line with storage hideseek:map nodes[1]
function hideseek/debug/node_line with storage hideseek:map nodes[2]
function hideseek/debug/node_line with storage hideseek:map nodes[3]
function hideseek/debug/node_line with storage hideseek:map nodes[4]
function hideseek/debug/node_line with storage hideseek:map nodes[5]
