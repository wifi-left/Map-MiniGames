execute if score ballgame.state state matches 1..99 if score ball.time board matches 1.. run function minecraft:ballgame/time/football/timemain
effect give @a[team=ballgame] speed 2 1 true
execute if score ballgame.state state matches 1..99 run function minecraft:ballgame/typesecond/football_testfor

execute as @a[team=ballgame,gamemode=adventure] if score ballgame.state state matches 1..99 unless items entity @s container.* carrot_on_a_stick[custom_data~{ball:true,ball.skill:rush}] run function minecraft:ballgame/actions/football/give_rush
execute as @a[team=ballgame,gamemode=adventure] if score ballgame.state state matches 1..99 unless items entity @s container.* carrot_on_a_stick[custom_data~{ball:true,ball.skill:jump}] run function minecraft:ballgame/actions/football/give_jump

# 玩家丢弃/丢失剑时补发（丢弃物由 typeticks/football 清理）
execute as @a[team=ballgame,gamemode=adventure,tag=ball.server] if score ballgame.state state matches 2 unless items entity @s container.* wooden_sword[custom_data~{ball:true}] run function minecraft:ballgame/actions/football/give_tools
execute as @a[team=ballgame,gamemode=adventure,tag=ball.server] if score ballgame.state state matches 2 unless items entity @s container.* stone_sword[custom_data~{ball:true}] run function minecraft:ballgame/actions/football/give_tools
execute as @a[team=ballgame,gamemode=adventure,tag=ball.server] if score ballgame.state state matches 2 unless items entity @s container.* iron_sword[custom_data~{ball:true}] run function minecraft:ballgame/actions/football/give_tools