##
## 躲猫猫：放置一个静态假方块（以玩家为 @s 执行）
##
execute unless entity @s[team=hide.play.ani] run return 0
execute if score @s hide.down matches 1.. run return run tellraw @s [{"text":"倒地时无法放置诱饵。","color":"red"}]
execute if score @s hide.cd.decoy matches 1.. run return run title @s actionbar [{"text":"诱饵冷却：","color":"red"},{"score":{"name":"@s","objective":"hide.cd.decoy"},"color":"yellow"},{"text":"s","color":"red"}]
execute at @s align xyz run summon minecraft:block_display ~ ~ ~ {Invulnerable:1b,Tags:["hide.animals","neww","hide.wtf"],block_state:"minecraft:dirt"}
execute as @e[tag=neww] at @s align xyz run tp @s ~ ~ ~
execute as @e[tag=neww] run function hideseek/during/fake_mimic
tag @e[tag=neww] remove neww
execute if entity @e[tag=hide.wtf,tag=hide.animals,distance=..3] run tellraw @s [{"text":"[躲猫猫] 已放置一个诱饵方块。","color":"gray"}]
scoreboard players set @s hide.cd.decoy 20
# 成功反馈音效（仅自己可听）
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0
