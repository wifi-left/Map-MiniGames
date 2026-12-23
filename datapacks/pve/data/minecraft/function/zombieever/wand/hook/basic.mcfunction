# pve 魔法棒命中钩子：基础/莱福/霰弹（伤害 3 player_gun；+30 金币；血量显示；愤怒目标）
# @s=被命中的僵尸；$(shooter_id)=枪手 park.uuid（来自 storage gun:hit params）
# 伤害（保持旧版 by 枪手 归属；无枪手时退回无归属伤害）
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 3 minecraft:player_gun by @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] run damage @s 3 minecraft:player_gun at ~ ~ ~
# 血量显示（沿用旧版：Health 整数 /10 与 %10）
execute store result score tmp.health board run data get entity @s Health 10
execute if score tmp.health board matches ..0 run scoreboard players set tmp.health board 0
scoreboard players set 10 board 10
scoreboard players operation tmp.health.calc1 board = tmp.health board
scoreboard players operation tmp.health.calc2 board = tmp.health board
scoreboard players operation tmp.health.calc2 board %= 10 board
scoreboard players operation tmp.health.calc1 board /= 10 board
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§6+30§6 Coins"]
$tellraw @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] ["§8 - 剩余血量：",{"score":{"objective":"board","name":"tmp.health.calc1"},"color":"yellow"},".",{"score":{"objective":"board","name":"tmp.health.calc2"},"color":"yellow"},"§c♥"]
# 僵尸仇恨指向枪手
$execute if entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] run data modify entity @s angry_at set from entity @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] UUID
# 命中反馈（旧版：目标处红石粒子 + 枪手听到箭矢命中音）
particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
$execute as @a[team=play.zombie,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
# 金币奖励
$scoreboard players add @a[team=play.zombie,scores={park.uuid=$(shooter_id)},limit=1] zombie.coin 30
return 1