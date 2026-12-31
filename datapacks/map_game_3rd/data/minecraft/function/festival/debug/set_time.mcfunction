##
## 节日游戏：调试设置对局剩余秒数（对局中）
## 用法：/function festival/debug/set_time {seconds:10}
##
execute unless score festival.state state matches 3 run return run tellraw @s ["§c[节日游戏调试] 仅对局进行中可设置剩余秒数。"]
$scoreboard players set festival.time board $(seconds)
execute if score festival.time board matches ..-1 run scoreboard players set festival.time board 0
tellraw @s ["§a[节日游戏调试] 对局剩余时间已设为 ",{"score":{"name":"festival.time","objective":"board"}}," 秒。"]
