##
## 工坊大师：管理员直接设置每波秒数（正整数）
## 用法：/function workshop/set_time {seconds:60}
##
$scoreboard players set workshop.limit board $(seconds)
scoreboard players set workshop.setting.valid board 0
execute if score workshop.limit board matches 1.. run scoreboard players set workshop.setting.valid board 1
execute if score workshop.setting.valid board matches 0 run scoreboard players set workshop.limit board 120
execute if score workshop.setting.valid board matches 0 run tellraw @s ["§c[工坊大师] 时长必须为正整数，已恢复默认 120 秒。"]
execute if score workshop.setting.valid board matches 1 run tellraw @s ["§a[工坊大师] 每波时长已设为 ",{"score":{"name":"workshop.limit","objective":"board"}}," 秒（下一波生效）。"]
