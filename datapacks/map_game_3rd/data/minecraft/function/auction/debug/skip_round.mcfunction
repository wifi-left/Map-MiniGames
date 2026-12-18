##
## 盲盒拍卖会：调试——跳过当前轮（准备→直接开始；竞价→流拍；揭晓→下一轮）
##
scoreboard players operation auction.tmp board = auction.state state
execute if score auction.tmp board matches 2 run scoreboard players set auction.time board 0
execute if score auction.tmp board matches 2 run function minecraft:auction/round/start
execute if score auction.tmp board matches 3 run function minecraft:auction/flow/void
execute if score auction.tmp board matches 4 run function minecraft:auction/round/reveal_next
tellraw @s ["§a[拍卖会调试] 已跳过当前阶段。"]
