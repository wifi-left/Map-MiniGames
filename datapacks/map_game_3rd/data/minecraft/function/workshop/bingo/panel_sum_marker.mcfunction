##
## 工坊大师：读取队伍 marker 的点亮相数/连线数供面板摘要（marker 执行）
##
scoreboard players operation workshop.bingo.m_done board = @s workshop.done
execute store result score workshop.bingo.lines board run data get entity @s data.lines
