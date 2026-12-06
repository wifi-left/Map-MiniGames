##
## 密室杀手：把剩余秒数拆成 分/秒 写入 storage killer:timer args
##
scoreboard players operation killer.tmp.min board = killer.time tick
scoreboard players set 60 tick 60
scoreboard players operation killer.tmp.min board /= 60 tick
scoreboard players operation killer.tmp.sec board = killer.time tick
scoreboard players operation killer.tmp.sec board %= 60 tick
execute store result storage killer:timer args.min int 1 run scoreboard players get killer.tmp.min board
execute store result storage killer:timer args.sec int 1 run scoreboard players get killer.tmp.sec board
