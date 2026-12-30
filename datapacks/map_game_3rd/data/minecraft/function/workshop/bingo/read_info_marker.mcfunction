##
## 工坊大师：读取队伍 marker 的连线数/连线用时/是否已连线到共享缓存板（marker 执行）
##
execute store result score workshop.bingo.lines board run data get entity @s data.lines
scoreboard players operation workshop.sync.time board = @s workshop.time
scoreboard players set workshop.bingo.linked board 0
execute store result score workshop.bingo.linked board run data get entity @s data.linked
execute store result score workshop.bingo.lasttime board run data get entity @s data.lasttime
