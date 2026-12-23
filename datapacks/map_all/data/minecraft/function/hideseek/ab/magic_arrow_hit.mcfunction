# 躲猫猫魔法箭命中钩子（@s=被命中的伪装者；$(shooter_id)=猎人 park.uuid）
# 伤害：7 点 player_gun（旧 hideseek_mace 行为；过滤已排除创造/旁观/无敌/免疫）
$execute if entity @a[team=hide.play.hun,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 7 minecraft:player_gun by @a[team=hide.play.hun,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=hide.play.hun,scores={park.uuid=$(shooter_id)}] run damage @s 7 minecraft:player_gun at ~ ~ ~
# 血量显示（沿用旧 foreach：Health*10 后按一位小数显示）
execute store result score tmp.health board run data get entity @s Health 10
execute if score tmp.health board matches ..0 run scoreboard players set tmp.health board 0
scoreboard players set 10 board 10
scoreboard players operation tmp.health.calc1 board = tmp.health board
scoreboard players operation tmp.health.calc2 board = tmp.health board
scoreboard players operation tmp.health.calc2 board %= 10 board
scoreboard players operation tmp.health.calc1 board /= 10 board
$tellraw @a[team=hide.play.hun,scores={park.uuid=$(shooter_id)}] ["§c击中 ",{"selector":"@s"},"\n§8 - 剩余血量：",{"score":{"objective":"board","name":"tmp.health.calc1"},"color":"yellow"},".",{"score":{"objective":"board","name":"tmp.health.calc2"},"color":"yellow"},"§c♥"]
execute at @s run particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
$execute as @a[team=hide.play.hun,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
return 1
