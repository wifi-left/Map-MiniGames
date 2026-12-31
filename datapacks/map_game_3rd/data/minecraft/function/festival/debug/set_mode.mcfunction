##
## 节日游戏：调试设置模式（仅空闲；下一场生效）
## 用法：/function festival/debug/set_mode {mode:0}
## mode 0 春节·红包雨 / 1 元旦·烟花大战
##
execute unless score festival.state state matches 0 run return run tellraw @s ["§c[节日游戏调试] 游戏已开始，当前不能切换模式。"]
$scoreboard players set festival.mode board $(mode)
execute unless score festival.mode board matches 0 unless score festival.mode board matches 1 run scoreboard players set festival.mode board 0
execute unless score festival.mode board matches 0 unless score festival.mode board matches 1 run tellraw @s ["§c[节日游戏调试] 模式只能为 0（春节·红包雨）或 1（元旦·烟花大战），已恢复为 0。"]
function minecraft:festival/calc_limit
tellraw @s ["§a[节日游戏调试] 模式已设为 ",{"score":{"name":"festival.mode","objective":"board"}},"（时长档位对应 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒，下一场生效）。"]
