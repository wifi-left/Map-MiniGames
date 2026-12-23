title @a[tag=play.total] title ["§c游戏结束"]
title @a[tag=merchant.alive,tag=!GLOBAL.SPEC] title ["§6你赢了"]
title @a[tag=play.total] subtitle [{selector:"@a[tag=merchant.alive,tag=!GLOBAL.SPEC]"}," §e获胜"]
tellraw @a[tag=play.total] ["\n   §6§l游戏结束。",{selector:"@a[tag=merchant.alive,tag=!GLOBAL.SPEC]"}," §e获胜。\n"]
function minecraft:merchant/over/all
