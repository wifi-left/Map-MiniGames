
##
## 方块扫雷：把命中的档案成绩复制给等待展示的在线玩家（执行者为档案 marker）
##
scoreboard players operation @a[team=sweeper,tag=sweeper.self,limit=1] sweeper.rank = @s sweeper.rank
scoreboard players operation @a[team=sweeper,tag=sweeper.self,limit=1] sweeper.total = @s sweeper.total
scoreboard players operation @a[team=sweeper,tag=sweeper.self,limit=1] sweeper.time = @s sweeper.time
