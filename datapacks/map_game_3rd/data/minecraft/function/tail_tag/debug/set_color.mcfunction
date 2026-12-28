##
## 抢尾巴：调试设置玩家颜色（1..16，执行者为玩家）
## 用法：/execute as <玩家> run function tail_tag/debug/set_color {color:3}
##
$scoreboard players set @s state $(color)
scoreboard players set tail_tag.setting.valid board 0
execute if score @s state matches 1..16 run scoreboard players set tail_tag.setting.valid board 1
execute if score tail_tag.setting.valid board matches 0 run scoreboard players set @s state 1
execute if score tail_tag.setting.valid board matches 1 run tellraw @s ["§a[抢尾巴调试] 颜色已设为 ",{"score":{"name":"@s","objective":"state"}},"（1..16）。"]
execute if score tail_tag.setting.valid board matches 0 run tellraw @s ["§c[抢尾巴调试] 颜色必须为 1..16，已恢复为 1。"]
