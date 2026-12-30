##
## 工坊大师：把队伍档案的 Bingo 排名/进度复制给 selftag 玩家并缓存 lasttime/linked（marker 执行）
##
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.rank = @s workshop.rank
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.score = @s workshop.score
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.done = @s workshop.done
scoreboard players operation @a[tag=workshop.selftag,limit=1] workshop.time = @s workshop.time
execute store result score workshop.bingo.lasttime board run data get entity @s data.lasttime
scoreboard players set workshop.bingo.linked board 0
execute store result score workshop.bingo.linked board run data get entity @s data.linked
