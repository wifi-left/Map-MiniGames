##
## 躲猫猫：伪装切换（以玩家为 @s 执行）
##
execute unless entity @s[team=hide.play.ani] run return 0
execute if score @s hide.down matches 1.. run return run tellraw @s [{"text":"倒地时无法伪装。","color":"red"}]
execute if data entity @s RootVehicle run return run tellraw @s [{"text":"飞行中无法伪装。","color":"red"}]
execute if score @s hide.cd.disguise matches 1.. run return run title @s actionbar [{"text":"伪装冷却：","color":"red"},{"score":{"name":"@s","objective":"hide.cd.disguise"},"color":"yellow"},{"text":"s","color":"red"}]
execute if function hideseek/changeanimal run scoreboard players set @s hide.cd.disguise 12
# 成功时额外播放经验拾取音效（仅自己可听）
execute if score @s hide.cd.disguise matches 12 run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0