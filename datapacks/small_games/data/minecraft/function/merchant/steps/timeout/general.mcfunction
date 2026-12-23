title @a[tag=play.total] actionbar ["§c§l倒计时结束"]
execute if score merchant.state state matches 2 run tellraw @a[tag=play.total] ["§c超时了！已切换下一位玩家！"]
execute if score merchant.state state matches 4 run tellraw @a[tag=play.total] ["§c超时了！已自动进行操作！"]
execute if score merchant.state state matches 2 run function minecraft:merchant/during/next_player
execute if score merchant.state state matches 4 unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure] run return run function minecraft:merchant/during/next_player
execute if score merchant.state state matches 4 run function minecraft:merchant/player/auto_jump
