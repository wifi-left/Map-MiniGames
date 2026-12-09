##
## 躲猫猫：70% 进度检查（到达 70% 时只判定一次）
##
scoreboard players set hide.nodehint board 1
execute if score hide.litcnt board < hide.enabledcnt board run function hideseek/node/late_reveal
