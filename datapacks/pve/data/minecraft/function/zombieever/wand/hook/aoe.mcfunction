# pve 魔法棒命中钩子：AOE 范围伤害（伤害 10 player_gun；+100 金币；血量显示）
# @s=被命中的僵尸；$(shooter_id)=枪手 park.uuid
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 10 minecraft:player_gun by @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] run damage @s 10 minecraft:player_gun at ~ ~ ~
# 血量显示（旧版整数 Health 计算）
execute store result score tmp.health board run data get entity @s Health
execute if score tmp.health board matches ..0 run scoreboard players set tmp.health board 0
scoreboard players set 10 board 10
scoreboard players operation tmp.health.calc1 board = tmp.health board
scoreboard players operation tmp.health.calc2 board = tmp.health board
scoreboard players operation tmp.health.calc2 board %= 10 board
scoreboard players operation tmp.health.calc1 board /= 10 board
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§6+100§6 Coins"]
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§8 - 剩余血量：",{"score":{"objective":"board","name":"tmp.health.calc1"},"color":"yellow"},".",{"score":{"objective":"board","name":"tmp.health.calc2"},"color":"yellow"},"§c♥"]
particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
$execute as @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
$scoreboard players add @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] zombie.coin 100
return 1
