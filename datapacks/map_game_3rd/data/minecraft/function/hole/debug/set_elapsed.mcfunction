##
## 洞洞墙：调试设置对局已进行秒数（用于测试 120 秒后 PvP 等）
## 用法：/function hole/debug/set_elapsed {seconds:120}
##
$scoreboard players set hole.elapsed tick $(seconds)
execute if score hole.elapsed tick matches ..-1 run scoreboard players set hole.elapsed tick 0
tellraw @s ["§a[洞洞墙调试] 对局已进行秒数已设为 ",{"score":{"name":"hole.elapsed","objective":"tick"}}," 秒。"]
