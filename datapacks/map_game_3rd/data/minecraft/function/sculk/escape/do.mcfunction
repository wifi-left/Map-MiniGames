##
## 幽匿潜行：玩家集齐宝石进入逃离区域后逃离（执行者为玩家）
##
gamemode spectator @s
tag @s add sculk.escaped
tag @s remove sculk.dead
scoreboard players reset @s sculk.respawn
scoreboard players add sculk.escaped_count board 1
scoreboard players operation @s sculk.order = sculk.escaped_count board
execute in minecraft:overworld run tp @s -359 -30 259 0 0
title @s title {text:"成功逃离！",color:"green",bold:true}
title @s subtitle ["按逃离顺序参与最终排名"]
tellraw @a[team=sculk,scores={sculk.gems=0..}] [{"selector":"@s"}," §a成功逃离！§7（第 ",{"score":{"name":"@s","objective":"sculk.order"},"color":"yellow"},{"text":" 名）","color":"gray"}]
execute as @s at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5 1

# 第 2 名玩家逃离后：若剩余时间超过 30 秒则缩短为 30 秒收尾
scoreboard players set sculk.short.tmp board 0
execute if score sculk.escaped_count board matches 2 if score sculk.time board > sculk.cfg.final_shorten board run scoreboard players set sculk.short.tmp board 1
execute if score sculk.short.tmp board matches 1 run scoreboard players operation sculk.time board = sculk.cfg.final_shorten board
execute if score sculk.short.tmp board matches 1 run tellraw @a[team=sculk,scores={sculk.gems=0..}] ["§6第 2 名玩家已逃离，剩余时间缩短为 §c30 秒§6！"]
execute if score sculk.short.tmp board matches 1 as @a[team=sculk,scores={sculk.gems=0..}] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1

# 全员逃离则立即结算
execute unless entity @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped] run function minecraft:sculk/over/over
