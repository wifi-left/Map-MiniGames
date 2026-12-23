scoreboard players remove merchant.time board 1
execute if score merchant.time board matches 0 run return run function minecraft:merchant/steps/timeout/continue
title @a[tag=play.total] actionbar ["§e游戏将在",{score:{name:"merchant.time",objective:"board"},color:red},"§cs§e后继续"]
