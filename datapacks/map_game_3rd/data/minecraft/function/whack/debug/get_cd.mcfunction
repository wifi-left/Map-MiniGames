##
## 打地鼠：调试读取玩家炸弹冷却剩余刻（执行者为玩家）
## 用法：/execute as <玩家> run function whack/debug/get_cd
##
tellraw @s ["§6[打地鼠调试] 你的冷却剩余刻=",{"score":{"name":"@s","objective":"whack.cd"}}]
