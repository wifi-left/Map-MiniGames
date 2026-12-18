##
## 盲盒拍卖会：根据计分项生成 blind box 选择下标并写入 storage auction:round
##
scoreboard players operation auction.itemidx board = auction.cat board
scoreboard players operation auction.itemidx board *= auction.15 board
scoreboard players operation auction.tmp board = auction.actual board
scoreboard players operation auction.tmp board *= auction.3 board
scoreboard players operation auction.itemidx board += auction.tmp board
scoreboard players operation auction.itemidx board += auction.idx3 board

execute store result storage auction:round cat int 1 run scoreboard players get auction.cat board
execute store result storage auction:round label int 1 run scoreboard players get auction.label board
execute store result storage auction:round actual int 1 run scoreboard players get auction.actual board
execute store result storage auction:round idx int 1 run scoreboard players get auction.idx3 board
execute store result storage auction:round index int 1 run scoreboard players get auction.itemidx board
execute store result storage auction:round miswrap int 1 run scoreboard players get auction.miswrap board
function minecraft:auction/round/select with storage auction:round
