##
## 工坊大师：求 marker data.cells 指定 5 格之和（marker 执行；宏参数 a, b, c, d, e）
## 输出 workshop.bingo.linesum board
##
$execute store result score workshop.bingo.linesum board run data get entity @s data.cells[$(a)]
$execute store result score workshop.bingo.t board run data get entity @s data.cells[$(b)]
scoreboard players operation workshop.bingo.linesum board += workshop.bingo.t board
$execute store result score workshop.bingo.t board run data get entity @s data.cells[$(c)]
scoreboard players operation workshop.bingo.linesum board += workshop.bingo.t board
$execute store result score workshop.bingo.t board run data get entity @s data.cells[$(d)]
scoreboard players operation workshop.bingo.linesum board += workshop.bingo.t board
$execute store result score workshop.bingo.t board run data get entity @s data.cells[$(e)]
scoreboard players operation workshop.bingo.linesum board += workshop.bingo.t board
