##
## 工坊大师：把 marker 的进度复制到 workshop.sync.* 缓存板（marker 执行）
##
scoreboard players operation workshop.sync.done board = @s workshop.done
scoreboard players operation workshop.sync.score board = @s workshop.score
scoreboard players operation workshop.sync.time board = @s workshop.time
