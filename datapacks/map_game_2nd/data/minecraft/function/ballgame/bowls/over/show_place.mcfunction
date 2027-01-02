# 按名次逐行公布玩家得分
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.ranknow
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] if score @s bowl.dist = bowl.place board run tag @s add bowl.ranknow
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=bowl.ranknow] run tellraw @a[team=ballgame] ["\u00a76第 ",{"score":{"name":"@s","objective":"bowl.dist"},"color":"gold"},"\u00a76 名：",{"selector":"@s"},"\u00a7e 得分：",{"score":{"name":"@s","objective":"bowl.score"},"color":"aqua"},"\u00a7e分"]
scoreboard players add bowl.place board 1
execute if score bowl.place board <= bowl.playercount board run function minecraft:ballgame/bowls/over/show_place
