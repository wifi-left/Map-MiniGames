##
## 躲猫猫：气息——静止（潜行）越久气息越高，达到阈值后间歇冒白气
##
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0}] if entity @s[tag=action.sneaking] run scoreboard players add @s hide.breath 1
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0}] unless entity @s[tag=action.sneaking] run scoreboard players set @s hide.breath 0
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.breath=10..}] at @s run particle minecraft:dust{color:[1d,1d,1d],scale:1} ~ ~1.2 ~ 0.15 0.15 0.15 0.01 3 normal
