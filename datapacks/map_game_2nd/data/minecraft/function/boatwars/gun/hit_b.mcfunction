# B 队船炮命中 A 队船只（宏参数：$(shooter_id)=B 队枪手 park.uuid）
# 旧版行为：扣目标船 btw.score；A 队船主收到被击中提示/粒子/受伤音；B 队枪手 +10 金币并收到击中提示/音效
tag @s add btw.gun.hit
scoreboard players set #btw.gun.dmg board 1
execute store result score #btw.gun.dmg board run data get storage gun:hit params.damage 1
execute if score #btw.gun.dmg board matches ..0 run scoreboard players set #btw.gun.dmg board 1
scoreboard players set #btw.gun.uid board 0
execute store result score #btw.gun.uid board run scoreboard players get @s park.uuid
tag @a[team=btw.play.a] remove btw.gun.victim
execute as @a[team=btw.play.a] if score @s park.uuid = #btw.gun.uid board run tag @s add btw.gun.victim
scoreboard players operation @s btw.score -= #btw.gun.dmg board
execute as @a[tag=btw.gun.victim] at @s run particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
execute as @a[tag=btw.gun.victim] at @s run playsound entity.player.hurt player @s ~ ~ ~ 1 1 0.5
title @a[tag=btw.gun.victim] actionbar ["\u00a7c\u00a7l被击中。\u00a76剩余血量：",{"score":{"objective":"btw.score","name":"@e[tag=btw.gun.hit,limit=1]"},"color":"gold"}]
$tellraw @a[team=btw.play.b,scores={park.uuid=$(shooter_id)}] ["§c§l击中目标。§6剩余血量：",{"score":{"objective":"btw.score","name":"@e[tag=btw.gun.hit,limit=1]"},"color":"gold"}]
$execute as @a[team=btw.play.b,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
$scoreboard players add @a[team=btw.play.b,scores={park.uuid=$(shooter_id)},limit=1] btw.coin 10
tag @a remove btw.gun.victim
tag @s remove btw.gun.hit
return 1
