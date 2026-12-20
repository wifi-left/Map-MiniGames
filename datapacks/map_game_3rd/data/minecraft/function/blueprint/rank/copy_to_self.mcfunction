##
## 蓝图筑造：把命中的档案成绩复制给当前等待展示的在线玩家（执行者为档案 marker）
##
scoreboard players operation @a[tag=blueprint.selftag,limit=1] blueprint.rank = @s blueprint.rank
scoreboard players operation @a[tag=blueprint.selftag,limit=1] blueprint.done = @s blueprint.done
scoreboard players operation @a[tag=blueprint.selftag,limit=1] blueprint.time = @s blueprint.time
