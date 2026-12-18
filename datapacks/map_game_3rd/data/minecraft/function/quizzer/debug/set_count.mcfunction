##
## 方块问答王：调试——直接设置本场题数（macros，参数 count 仅允许 5/10/15/20）
## 用法：/function minecraft:quizzer/debug/set_count {count:5}
##
$data modify storage quizzer:temp dbg_count set value {value:$(count)}
execute store result score quizzer.dbg.idx board run data get storage quizzer:temp dbg_count.value
data remove storage quizzer:temp dbg_count
scoreboard players set quizzer.dbg.ok board 0
execute if score quizzer.dbg.idx board matches 5 run scoreboard players set quizzer.dbg.ok board 1
execute if score quizzer.dbg.idx board matches 10 run scoreboard players set quizzer.dbg.ok board 1
execute if score quizzer.dbg.idx board matches 15 run scoreboard players set quizzer.dbg.ok board 1
execute if score quizzer.dbg.idx board matches 20 run scoreboard players set quizzer.dbg.ok board 1
execute unless score quizzer.dbg.ok board matches 1 run return run tellraw @s ["§c[方块问答王调试] 题数只能设为 5 / 10 / 15 / 20。"]
scoreboard players operation quizzer.count board = quizzer.dbg.idx board
tellraw @s ["§a[方块问答王调试] 本场题数已设为 ",{"score":{"name":"quizzer.count","objective":"board"}}," 题（下一场生效）。"]
