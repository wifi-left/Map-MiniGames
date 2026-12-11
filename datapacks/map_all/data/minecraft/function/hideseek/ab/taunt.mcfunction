##
## 躲猫猫：嘲讽（以玩家为 @s 执行）
##
execute unless entity @s[team=hide.play.ani] run return 0
execute if score @s hide.down matches 1.. run return run tellraw @s [{"text":"倒地时无法嘲讽。","color":"red"}]
execute if score @s hide.tauntwin matches 1.. run return run tellraw @s [{"text":"你已经在嘲讽了。","color":"red"}]
execute if data entity @s RootVehicle run return run tellraw @s [{"text":"飞行中无法嘲讽。","color":"red"}]
execute if score @s hide.cd.gun matches 1.. run return run title @s actionbar [{"text":"嘲讽冷却：","color":"red"},{"score":{"name":"@s","objective":"hide.cd.gun"},"color":"yellow"},{"text":"s","color":"red"}]
scoreboard players set @s hide.taunt 3
scoreboard players set @s hide.tauntwin 3
scoreboard players set @s hide.cd.gun 30
tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"selector":"@s"},{"text":" 开始嘲讽！活过 3 秒即可 +3 贡献。",color:"yellow"}]
# 成功反馈音效（仅自己可听）
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.5 1 0
