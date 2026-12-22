# 给当前玩家分配唯一编号并登记为参赛者
scoreboard players add bowl.next_pid board 1
scoreboard players operation @s bowl.pid = bowl.next_pid board
scoreboard players set @s bowl.score 0
scoreboard players set @s bowl.order 0
scoreboard players set @s bowl.dist 2147483647
tag @s add bowl.player
tag @s add bowl.inplay
tag @s remove bowl.current
tag @s remove bowl.win
tag @s remove bowl.roundpt
tag @s remove bowl.ranknow
tag @s remove ball.teama
tag @s remove ball.teamb
