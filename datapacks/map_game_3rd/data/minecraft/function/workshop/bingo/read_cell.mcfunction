##
## 工坊大师：读取队伍档案 marker 第 i 格点亮状态（marker 执行；宏参数 i）
## 输出 workshop.bingo.cellstate board（0 未点亮 / 1 已点亮）
##
$execute store result score workshop.bingo.cellstate board run data get entity @s data.cells[$(i)]
