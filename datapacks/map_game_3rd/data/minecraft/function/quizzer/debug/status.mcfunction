##
## 方块问答王：调试——查看当前状态（state/题数/题号/当前题/计时/得分/档案）
## 仅输出给执行者本人
##
tellraw @s ["§6[方块问答王调试] §7state=",{"score":{"name":"quizzer.state","objective":"state"}}," §7count=",{"score":{"name":"quizzer.count","objective":"board"}}," §7qno=",{"score":{"name":"quizzer.qno","objective":"board"}},"/",{"score":{"name":"quizzer.total_q","objective":"board"}}," §7qidx=",{"score":{"name":"quizzer.qidx","objective":"board"}}," §7ans=",{"score":{"name":"quizzer.cur.ans","objective":"board"}}," §7time=",{"score":{"name":"quizzer.time","objective":"board"}}," §7sec=",{"score":{"name":"quizzer.time_sec","objective":"board"}}," §7pcount=",{"score":{"name":"quizzer.pcount","objective":"board"}}," §7top=",{"score":{"name":"quizzer.top","objective":"board"}}," §7done=",{"score":{"name":"quizzer.resp.done","objective":"board"}},"/",{"score":{"name":"quizzer.resp.active","objective":"board"}}]
execute if data storage quizzer:cur data.id run tellraw @s ["§7当前题：§e",{"nbt":"data.id","storage":"quizzer:cur","interpret":true}," §7",{"nbt":"ans_letter","storage":"quizzer:cur","color":"gray","interpret":true},{"nbt":"ans_opt","storage":"quizzer:cur","color":"gray","interpret":true}]
tag @a remove quizzer.dbg.viewer
tag @s add quizzer.dbg.viewer
execute as @e[tag=quizzer.marker] run tellraw @a[tag=quizzer.dbg.viewer] [{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true}," §7idx=",{"score":{"name":"@s","objective":"quizzer.idx"}}," §7total=",{"score":{"name":"@s","objective":"quizzer.total"}}," §7rank=",{"score":{"name":"@s","objective":"quizzer.rank"}}]
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run tellraw @a[tag=quizzer.dbg.viewer] [{"selector":"@s","color":"green"}," §7idx=",{"score":{"name":"@s","objective":"quizzer.idx"}}," §7total=",{"score":{"name":"@s","objective":"quizzer.total"}}," §7ans=",{"score":{"name":"@s","objective":"quizzer.ans"}}," §7qscore=",{"score":{"name":"@s","objective":"quizzer.qscore"}}]
tag @a remove quizzer.dbg.viewer
