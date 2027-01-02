# 给当前玩家分配唯一编号并登记为参赛者（队伍 ballgame 成员即本场参赛者，不再使用长期参赛标签）
scoreboard players add bowl.next_pid board 1
scoreboard players operation @s bowl.pid = bowl.next_pid board
scoreboard players set @s bowl.score 0
scoreboard players operation @s bowl.order = @s bowl.pid
scoreboard players set @s bowl.dist 2147483647
scoreboard players add bowl.total board 1
tag @s remove bowl.current
tag @s remove bowl.win
tag @s remove bowl.roundpt
tag @s remove bowl.ranknow
tag @s remove bowl.rankpt
tag @s remove bowl.ranked
tag @s remove ball.teama
tag @s remove ball.teamb
