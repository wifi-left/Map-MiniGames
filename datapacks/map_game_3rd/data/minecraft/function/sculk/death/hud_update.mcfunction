##
## 幽匿潜行：把复活倒计时 tick 换算为秒数写入玩家计分（供 HUD 显示）
##
scoreboard players operation sculk.hud.sec board = @s sculk.respawn
scoreboard players add sculk.hud.sec board 19
scoreboard players set sculk.tmp.20 temp 20
scoreboard players operation sculk.hud.sec board /= sculk.tmp.20 temp
scoreboard players operation @s sculk.respawn_sec = sculk.hud.sec board
