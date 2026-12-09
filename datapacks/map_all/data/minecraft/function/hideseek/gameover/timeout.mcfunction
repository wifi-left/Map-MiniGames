##
## 躲猫猫：时间结束判定——只要全部启用节点点亮，躲藏者获胜；否则猎人获胜
##
execute if score hide.litcnt board >= hide.enabledcnt board run function hideseek/gameover/anitime
execute if score hide.litcnt board < hide.enabledcnt board run function hideseek/gameover/hunttime
