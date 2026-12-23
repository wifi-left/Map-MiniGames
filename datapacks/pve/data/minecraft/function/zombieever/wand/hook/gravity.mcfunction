# pve 魔法棒命中钩子：反重力（伤害 6 player_gun；+60 金币；向上击飞 Motion[1]=0.6）
# @s=被命中的僵尸；$(shooter_id)=枪手 park.uuid
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 6 minecraft:player_gun by @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] run damage @s 6 minecraft:player_gun at ~ ~ ~
# 血量显示（旧版整数 Health 计算）
execute store result score tmp.health board run data get entity @s Health
execute if score tmp.health board matches ..0 run scoreboard players set tmp.health board 0
scoreboard players set 10 board 10
scoreboard players operation tmp.health.calc1 board = tmp.health board
scoreboard players operation tmp.health.calc2 board = tmp.health board
scoreboard players operation tmp.health.calc2 board %= 10 board
scoreboard players operation tmp.health.calc1 board /= 10 board
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§6+60§6 Coins"]
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§8 - 剩余血量：",{"score":{"objective":"board","name":"tmp.health.calc1"},"color":"yellow"},".",{"score":{"objective":"board","name":"tmp.health.calc2"},"color":"yellow"},"§c♥"]
# 旧版击飞：只设置纵向速度
data modify entity @s Motion[1] set value 0.6
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run data modify entity @s angry_at set from entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] UUID
particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
$execute as @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
$scoreboard players add @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] zombie.coin 60
return 1
