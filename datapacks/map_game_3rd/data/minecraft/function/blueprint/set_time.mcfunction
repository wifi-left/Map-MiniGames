##
## 蓝图筑造：管理员直接设置每波秒数（正整数）
## 用法：/function blueprint/set_time {seconds:60}
##
execute unless score blueprint.state state matches 0 run tellraw @s ["§c[蓝图筑造] 游戏已开始，当前不能设置每波时长。"]
execute unless score blueprint.state state matches 0 run return 0
$scoreboard players set blueprint.limit board $(seconds)
scoreboard players set blueprint.setting.valid board 0
execute if score blueprint.limit board matches 1.. run scoreboard players set blueprint.setting.valid board 1
execute if score blueprint.setting.valid board matches 0 run scoreboard players set blueprint.limit board 120
execute if score blueprint.setting.valid board matches 0 run tellraw @s ["§c[蓝图筑造] 时长必须为正整数，已恢复默认 120 秒。"]
execute if score blueprint.setting.valid board matches 1 run tellraw @s ["§a[蓝图筑造] 每波时长已设为 ",{"score":{"name":"blueprint.limit","objective":"board"}}," 秒（下一波生效）。"]
