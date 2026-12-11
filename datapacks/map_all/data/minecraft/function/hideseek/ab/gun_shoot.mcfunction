##
## 躲猫猫：猎人开枪（以猎人为 @s 执行）
## 24 格瞬间射线，被实体方块阻挡；命中造成一部分伤害（血量接近见底时转为模拟死亡/倒地）。
##
execute unless entity @s[team=hide.play.hun] run return 0
execute unless score hide.state state matches 1 run return 0
execute if score @s hide.down matches 1.. run return 0
execute if score hide.gunlock board matches 1.. run return run title @s actionbar [{"text":"枪械在开局 20 秒内不可用","color":"red"}]
execute if score @s hide.cd.gun matches 1.. run return run title @s actionbar [{"text":"枪械冷却：","color":"red"},{"score":{"name":"@s","objective":"hide.cd.gun"},"color":"yellow"},{"text":"s","color":"red"}]

kill @e[tag=hide.ray]
summon minecraft:marker ~ ~ ~ {Tags:["hide.ray","hide.ray.new"]}
tp @e[tag=hide.ray.new,limit=1] @s
tp @e[tag=hide.ray.new,limit=1] ~ ~1.6 ~
scoreboard players set @e[tag=hide.ray.new,limit=1] hide.ray 24
tag @e[tag=hide.ray.new] remove hide.ray.new
execute at @s run playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.7 1.6 1
execute at @s run particle minecraft:flame ~ ~1.4 ~ 0.1 0.1 0.1 0.02 5 normal
execute as @e[tag=hide.ray] at @s run function hideseek/ab/gun_step
scoreboard players set @s hide.cd.gun 8
# 成功反馈音效（仅自己可听）
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0
