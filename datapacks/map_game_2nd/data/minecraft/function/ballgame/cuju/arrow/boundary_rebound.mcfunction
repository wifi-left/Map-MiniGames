# 蹴鞠：命中边界墙时优先把球从边界附近掉回场内，而不是传给对方（执行者=箭矢）
kill @e[type=marker,tag=cuju.arrow.trail]
tag @a[team=ballgame] remove cuju.shooter
tag @a[team=ballgame] remove cuju.holder
execute store result score cuju.ax board run data get entity @s Pos[0] 100
execute store result score cuju.az board run data get entity @s Pos[2] 100
execute positioned ~ ~ ~ run function minecraft:ballgame/cuju/ball/spawn
tag @e[type=armor_stand,tag=cuju.ball] add cuju.ball.new
tag @e[type=interaction,tag=cuju.ball.interact] add cuju.ball.new
# 夹回内场中心范围（保留当前高度，让球落回场内）
execute if score cuju.ax board matches ..97249 as @e[tag=cuju.ball.new] at @s run tp @s 972.5 ~ ~
execute if score cuju.ax board matches 99751.. as @e[tag=cuju.ball.new] at @s run tp @s 997.5 ~ ~
execute if score cuju.az board matches ..-22351 as @e[tag=cuju.ball.new] at @s run tp @s ~ ~ -223.5
execute if score cuju.az board matches -12249.. as @e[tag=cuju.ball.new] at @s run tp @s ~ ~ -122.5
tag @e[tag=cuju.ball.new] remove cuju.ball.new
function minecraft:ballgame/cuju/ball/fix_stuck
execute as @e[type=armor_stand,tag=cuju.ball] at @s run function minecraft:ballgame/cuju/ball/inward_motion
kill @s