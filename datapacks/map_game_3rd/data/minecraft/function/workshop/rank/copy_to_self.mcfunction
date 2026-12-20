##
## 工坊大师：把命中的档案成绩复制给当前等待展示的在线玩家（执行者为档案 marker）
##
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.rank = @s workshop.rank
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.score = @s workshop.score
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.done = @s workshop.done
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.time = @s workshop.time
