# 球离开黄色羊毛：判定已击出，当前玩家转旁观
tag @e[tag=bowl.ball.await] remove bowl.ball.await
execute if score bowl.phase board matches 2 run scoreboard players set bowl.phase board 3
execute if score bowl.phase board matches 4 run scoreboard players set bowl.phase board 5
scoreboard players set bowl.timer board 300
execute as @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/player/leave_turn
tellraw @a[team=ballgame] [{"selector":"@a[team=ballgame,tag=bowl.current]"},"\u00a77 已击出，等待所有球停稳……"]
