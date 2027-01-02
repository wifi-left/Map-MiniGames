##
## 记忆配对：亮牌/配对阶段 HUD（执行者 = 玩家）
## 显示当前玩家、亮牌倒计时或剩余时间、剩余对数与本人累计分
##
execute if score memory.state state matches 4 run title @s actionbar [{"text":"轮到 ","color":"gold"},{"selector":"@a[team=memory,tag=memory.current,limit=1]","color":"yellow"},{"text":"  |  亮牌中 ","color":"gray"},{"score":{"name":"memory.phase","objective":"board"},"color":"red"},{"text":"s  |  剩余 ","color":"gray"},{"score":{"name":"memory.pairs_left","objective":"board"},"color":"red"},{"text":" 对  |  我的累计分 ","color":"gray"},{"score":{"name":"@s","objective":"number"},"color":"aqua"}]
execute if score memory.state state matches 5 run title @s actionbar [{"text":"轮到 ","color":"gold"},{"selector":"@a[team=memory,tag=memory.current,limit=1]","color":"yellow"},{"text":"  |  剩余 ","color":"gray"},{"score":{"name":"memory.time","objective":"board"},"color":"red"},{"text":"s  |  剩余 ","color":"gray"},{"score":{"name":"memory.pairs_left","objective":"board"},"color":"red"},{"text":" 对  |  我的累计分 ","color":"gray"},{"score":{"name":"@s","objective":"number"},"color":"aqua"}]
