# 足球每 tick：检测水平运动、最近触球玩家、开球与犯规
scoreboard players set ball.hm temp 0
execute store result score ball.mx temp run data get entity @s Motion[0] 1000
execute store result score ball.mz temp run data get entity @s Motion[2] 1000
execute unless score ball.mx temp matches -20..20 run scoreboard players set ball.hm temp 1
execute unless score ball.mz temp matches -20..20 run scoreboard players set ball.hm temp 1
tag @a remove ball.nearest
# 球在移动：找 4 格内最近玩家（攻击/踢球者）
execute if score ball.hm temp matches 1 at @s as @a[team=ballgame,gamemode=adventure,distance=..4,sort=nearest,limit=1] run tag @s add ball.nearest
# 开球静止时：若非开球方贴近 1.5 格内也视为碰球
execute if score ballgame.state state matches 2 if score ball.hm temp matches 0 if score ball.serve board matches 1 at @s as @a[team=ballgame,gamemode=adventure,tag=ball.teamb,distance=..1.5,sort=nearest,limit=1] run tag @s add ball.nearest
execute if score ballgame.state state matches 2 if score ball.hm temp matches 0 if score ball.serve board matches 2 at @s as @a[team=ballgame,gamemode=adventure,tag=ball.teama,distance=..1.5,sort=nearest,limit=1] run tag @s add ball.nearest
# 更新最后触球队伍
execute if entity @a[tag=ball.nearest,tag=ball.teama] run data modify entity @s data.lasttouched set value "teama"
execute if entity @a[tag=ball.nearest,tag=ball.teamb] run data modify entity @s data.lasttouched set value "teamb"
# 开球阶段判定正常开球或犯规
execute if score ballgame.state state matches 2 if entity @a[tag=ball.nearest] run function minecraft:ballgame/actions/football/serve_or_foul
