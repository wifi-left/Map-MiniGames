##
## 洞洞墙：调试设置对局剩余秒数
## 用法：/function hole/debug/set_time {seconds:30}
##
$scoreboard players set hole.time tick $(seconds)
execute if score hole.time tick matches ..-1 run scoreboard players set hole.time tick 0
tellraw @s ["§a[洞洞墙调试] 对局剩余时间已设为 ",{"score":{"name":"hole.time","objective":"tick"}}," 秒。"]
