##
## 节日游戏：调试设置时长档位（仅空闲；下一场生效）
## 用法：/function festival/debug/set_time_setting {setting:1}
## 0 短 / 1 中 / 2 长 / 3 超长
##
execute unless score festival.state state matches 0 run return run tellraw @s ["§c[节日游戏调试] 游戏已开始，当前不能设置时长。"]
$scoreboard players set festival.time.setting board $(setting)
scoreboard players set festival.setting.valid board 1
execute unless score festival.time.setting board matches 0..3 run scoreboard players set festival.setting.valid board 0
execute if score festival.setting.valid board matches 0 run scoreboard players set festival.time.setting board 1
execute if score festival.setting.valid board matches 0 run tellraw @s ["§c[节日游戏调试] 档位必须为 0..3，已恢复默认 1（中）。"]
function minecraft:festival/calc_limit
tellraw @s ["§a[节日游戏调试] 时长档位已设为 ",{"score":{"name":"festival.time.setting","objective":"board"}},"（当前模式对应 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒，下一场生效）。"]
