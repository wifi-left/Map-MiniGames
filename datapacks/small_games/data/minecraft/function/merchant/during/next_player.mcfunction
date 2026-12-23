# 没有任何在线存活玩家时暂停轮转，等待重连或结算
execute unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC] run return 0

execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure,limit=1] at @s run return run function minecraft:merchant/player/over_turn

scoreboard players add merchant.nowround order 1

execute if score merchant.nowround order > merchant.order order run return run function minecraft:merchant/during/round_over

function merchant/during/find_now_round

execute unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] run return run function minecraft:merchant/during/next_player

scoreboard players set merchant.state state 2

tellraw @a[tag=play.total] ["§7请第 [",{score:{name:"merchant.nowround",objective:"order"},color:aqua},"§7] 位玩家",{selector:"@a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure]"},"§7开始操作。"]
title @a[tag=play.total] subtitle ["§7轮到",{selector:"@a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure]"},"§7操作了！"]
title @a[tag=play.total] title ["§b轮到第 ",{score:{name:"merchant.nowround",objective:"order"},color:green},"§b 位玩家了！"]
title @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] title ["§6你的回合"]
title @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] subtitle ["请开始操作"]
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] at @s run function merchant/player/turn
scoreboard players set merchant.time board 31
