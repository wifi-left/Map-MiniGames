##
## 躲猫猫：节点胜负计时
## - 全亮时推进坚守倒计时；中断时暂停并保留进度，不归零
## - 累计守满 30 秒后，最后 60 秒内仍保持全亮才获胜
##
execute if score hide.litcnt board >= hide.enabledcnt board run function hideseek/node/hold
