##
## 方块问答王：调试——显示指定题（macros，参数 index 0..149）
## 用法：/function minecraft:quizzer/debug/show {index:0}
## index 对应题库下标：0..79 = MC-001..MC-080，80..99 = MAP-001..MAP-020，100..149 = AI 题
##
$data modify storage quizzer:temp dbg_show set value {index:$(index)}
execute store result score quizzer.dbg.idx board run data get storage quizzer:temp dbg_show.index
data remove storage quizzer:temp dbg_show
execute unless score quizzer.dbg.idx board matches 0..149 run return run tellraw @s ["§c[方块问答王调试] 题号必须在 0..149 之间。"]
execute unless score quizzer.state state matches 2..4 run return run tellraw @s ["§c[方块问答王调试] 请先开始一局游戏，再使用 show 指定题目。"]
scoreboard players operation quizzer.qidx board = quizzer.dbg.idx board
function minecraft:quizzer/bank/select
execute if score quizzer.qno board matches ..0 run scoreboard players set quizzer.qno board 1
function minecraft:quizzer/round/apply_core
function minecraft:quizzer/display/question
tellraw @s ["§a[方块问答王调试] 已显示下标 ",{"score":{"name":"quizzer.qidx","objective":"board"}}," 的题目：",{"nbt":"data.id","storage":"quizzer:cur","color":"gold","interpret":true}]
