# 足球：硫方怪球直接由玩家攻击/碰撞驱动

execute as @e[type=sulfur_cube,tag=ballgame.ball] at @s run function minecraft:ballgame/actions/football/ball_tick

kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{ball:true}}}}]
execute as @e[tag=ballgame.ball,type=sulfur_cube] at @s if block ~ ~-0.1 ~ black_wool run function minecraft:ballgame/actions/football/out_of_border
execute as @e[tag=ballgame.ball,type=sulfur_cube] at @s if block ~ ~ ~ cobweb run data modify entity @s Motion[1] set value -2f
execute as @e[tag=ballgame.ball,type=sulfur_cube] at @s if block ~ ~-0.1 ~ orange_wool run function minecraft:ballgame/actions/football/roundwin/a
execute as @e[tag=ballgame.ball,type=sulfur_cube] at @s if block ~ ~-0.1 ~ pink_wool run function minecraft:ballgame/actions/football/roundwin/b

execute as @a[team=ballgame,gamemode=adventure] unless items entity @s armor.chest leather_chestplate run function minecraft:ballgame/actions/football/give_team_clothes
