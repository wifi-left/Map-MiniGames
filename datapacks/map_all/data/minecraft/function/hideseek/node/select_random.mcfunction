##
## 躲猫猫：从 6 个节点位中随机抽 hide.enabledcnt 个
##
execute if score hide.chosen board < hide.enabledcnt board run function hideseek/node/select_loop
