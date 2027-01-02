##
## 方块问答王：每秒逻辑（由 map_main/second 在 quizzer.state 1.. 时调用）
##
execute unless score quizzer.state state matches 1..100 run return 0

# 非战斗安全保护与掉落物清理
effect give @a[team=quizzer] minecraft:resistance 2 125 true
function minecraft:quizzer/item/kill_drops

# 状态 2：准备倒计时 HUD
execute if score quizzer.state state matches 2 run title @a[team=quizzer] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"quizzer.time_sec","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]

# 状态 3：刷新展示区顶部动态状态栏（剩余秒数/已答人数/最高分）
execute if score quizzer.state state matches 3 run function minecraft:quizzer/display/status

# 状态 3：题目进行中的个人 HUD
execute if score quizzer.state state matches 3 as @a[team=quizzer,scores={quizzer.idx=0..},tag=quizzer.answered] run title @s actionbar [{"text":"已提交","color":"green"},{"text":" | 总分 ","color":"gray"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"quizzer.time_sec","objective":"board"},"color":"red"},{"text":"s","color":"gray"}]
execute if score quizzer.state state matches 3 as @a[team=quizzer,scores={quizzer.idx=0..},tag=!quizzer.answered] run title @s actionbar [{"text":"未作答","color":"yellow"},{"text":" | 总分 ","color":"gray"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"quizzer.time_sec","objective":"board"},"color":"red"},{"text":"s","color":"gray"}]
execute if score quizzer.state state matches 3 as @a[team=quizzer,gamemode=spectator] run title @s actionbar {text:"旁观中 · 下一场可参加",color:"gray"}

# 状态 4：结算展示 HUD
execute if score quizzer.state state matches 4 if score quizzer.qno board >= quizzer.total_q board run title @a[team=quizzer] actionbar {text:"即将公布最终排名……",color:"yellow"}
execute if score quizzer.state state matches 4 if score quizzer.qno board < quizzer.total_q board run title @a[team=quizzer] actionbar [{"text":"结算展示中，","color":"yellow"},{"score":{"name":"quizzer.time_sec","objective":"board"},"color":"red"},{"text":" 秒后下一题","color":"gray"}]

# 状态 100：最终排名展示
execute if score quizzer.state state matches 100 run title @a[team=quizzer] actionbar {text:"最终排名展示中……",color:"gray"}
