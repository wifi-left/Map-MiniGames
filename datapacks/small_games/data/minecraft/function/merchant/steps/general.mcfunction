execute if score merchant.time board matches 1.. run scoreboard players remove merchant.time board 1
execute if score merchant.time board matches 0 run return run function minecraft:merchant/steps/timeout/general
execute unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] run function minecraft:merchant/steps/timeout/general
execute if score merchant.state state matches 2 as @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] run function minecraft:merchant/player/get_item
title @a[tag=play.total] actionbar ["§b§l倒计时：",{score:{name:"merchant.time",objective:"board"},color:yellow},"§es"]
