# 准度赛：按当前次序找玩家并开始一次击球
tag @a[team=ballgame] remove bowl.current
execute as @a[team=ballgame,scores={bowl.order=1..}] if score @s bowl.order = bowl.turn board run tag @s add bowl.current
execute unless entity @a[team=ballgame,tag=bowl.current] run return run function minecraft:ballgame/bowls/accuracy/skip
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},gamemode=!spectator] run function minecraft:ballgame/bowls/player/to_spectator
execute as @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/player/to_tee
execute as @a[team=ballgame,tag=bowl.current] run scoreboard players set @s bowl.dist 2147483647
# 每次准度攻击前重置目标硫方体到固定点 1，场上只有自己的球与目标球
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.target]
function minecraft:ballgame/bowls/target/summon
scoreboard players set bowl.phase board 2
scoreboard players set bowl.timer board 600
execute as @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/ball/spawn
execute as @a[team=ballgame,tag=bowl.current] run title @s title ["\u00a76准度赛"]
execute as @a[team=ballgame,tag=bowl.current] run title @s subtitle ["\u00a7a将球打向目标球，距离越近击球顺序越靠前"]
execute as @a[team=ballgame,tag=bowl.current] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
