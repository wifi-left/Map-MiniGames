# pve 魔法棒命中钩子：电磁炮 / 意大利魔法棒（gun:"pao"）
# 旧版规则：先 damage 0.1，再手动 Health -= damage/10 并加回 0.1；金币 += damage（完整 data.damage）
# @s=被命中的僵尸；$(shooter_id)=枪手 park.uuid
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 0.1 minecraft:player_gun by @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] run damage @s 0.1 minecraft:player_gun at ~ ~ ~
execute store result score tmp.health board run data get entity @s Health 10
execute store result score damage.tmp board run data get storage gun:hit params.damage 1
scoreboard players operation tmp.health board -= damage.tmp board
scoreboard players add tmp.health board 1
execute if score tmp.health board matches ..0 run scoreboard players set tmp.health board 0
scoreboard players set 10 board 10
scoreboard players operation tmp.health.calc1 board = tmp.health board
scoreboard players operation tmp.health.calc2 board = tmp.health board
scoreboard players operation tmp.health.calc2 board %= 10 board
scoreboard players operation tmp.health.calc1 board /= 10 board
execute store result entity @s Health float 0.1 run scoreboard players get tmp.health board
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§6+",{"score":{"name":"damage.tmp","objective":"board"},"color":"gold"},"§6 Coins"]
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§8 - 剩余血量：",{"score":{"objective":"board","name":"tmp.health.calc1"},"color":"yellow"},".",{"score":{"objective":"board","name":"tmp.health.calc2"},"color":"yellow"},"§c♥"]
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run data modify entity @s angry_at set from entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] UUID
particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
$execute as @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
$scoreboard players operation @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] zombie.coin += damage.tmp board
return 1
