# 给最近球的主人打上本轮得分标记（同一玩家多个并列球只标记一次）
scoreboard players operation bowl.sc.pid temp = @s bowl.owner
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] if score @s bowl.pid = bowl.sc.pid temp run tag @s add bowl.roundpt
