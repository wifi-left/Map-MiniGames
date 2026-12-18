##
## 盲盒拍卖会：排名观看 3 秒后，拍卖师引出结束语并开始 5 秒传送倒计时
##
execute unless score auction.state state matches 100 run return 0
execute if score auction.end_stage board matches 1 run return 0
scoreboard players set auction.end_stage board 1

title @a[team=auction] title {text:"游戏结束!",color:"gold"}
title @a[team=auction] subtitle {text:"盲盒拍卖会",color:"gold"}
tellraw @a[team=auction] ["\n§6§l[盲盒拍卖会]§r §6拍卖会结束！"]
function minecraft:auction/host/settle
tellraw @a[team=auction] ["§e你将在 §c5s §e后传送。"]
scoreboard players set auction.end_time board 5
schedule function minecraft:auction/over/tp 5s replace
