##
## 方块问答王：人数不足，取消开局并回到等候区
##
scoreboard players set quizzer.state state 0
execute as @a[team=quizzer,gamemode=adventure] run tellraw @s ["§c人数不足 1 人，方块问答王已取消。"]
function minecraft:quizzer/cleanup/all
execute as @a[team=quizzer,gamemode=!creative] run function minecraft:quizzer/join
