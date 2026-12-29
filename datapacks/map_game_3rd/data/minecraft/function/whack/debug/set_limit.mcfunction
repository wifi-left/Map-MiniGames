##
## 打地鼠：调试设置每局时长（仅空闲状态；下一场生效）
## 用法：/function whack/debug/set_limit {seconds:60}
##
execute unless score whack.state state matches 0 run return run tellraw @s ["§c[打地鼠调试] 游戏已开始，当前不能设置每局时长。"]
$scoreboard players set whack.limit board $(seconds)
scoreboard players set whack.setting.valid board 0
execute if score whack.limit board matches 1.. run scoreboard players set whack.setting.valid board 1
execute if score whack.setting.valid board matches 0 run scoreboard players set whack.limit board 90
execute if score whack.setting.valid board matches 0 run tellraw @s ["§c[打地鼠调试] 时长必须为正整数，已恢复默认 90 秒。"]
execute if score whack.setting.valid board matches 1 run tellraw @s ["§a[打地鼠调试] 每局时长已设为 ",{"score":{"name":"whack.limit","objective":"board"}}," 秒（下一场生效）。"]
