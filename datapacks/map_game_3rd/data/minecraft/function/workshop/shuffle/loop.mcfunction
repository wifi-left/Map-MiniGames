##
## 工坊大师：随机抽取循环（每次从 pool 随机取一个元素追加到 orders）
## 用大范围 random value 后对剩余数量取余，避免动态范围宏
##
execute unless score workshop.shuffle.left board matches 1.. run return 0
execute store result score workshop.shuffle.roll board run random value 0..1000000
scoreboard players operation workshop.shuffle.roll board %= workshop.shuffle.left board
execute store result storage workshop:tmp shuf.i int 1 run scoreboard players get workshop.shuffle.roll board
function workshop/shuffle/pick with storage workshop:tmp shuf
scoreboard players remove workshop.shuffle.left board 1
return run function workshop/shuffle/loop
