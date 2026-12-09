##
## 躲猫猫：救起倒地者（以倒地者为 @s 执行）
##
execute at @s as @a[team=hide.play.ani,gamemode=adventure,distance=..1.5,scores={hide.down=0},sort=nearest,limit=1] run function hideseek/down/revive_award
scoreboard players set @s hide.down 0
scoreboard players set @s hide.rescue 0
effect clear @s
clear @s carved_pumpkin[custom_data~{hide_down:1}]
effect give @s minecraft:invisibility infinite 0 true
effect give @s minecraft:water_breathing infinite 0 true
effect give @s minecraft:resistance 3 4 true
effect give @s minecraft:speed 3 0 true
title @s title {"text":"你被救起了！","color":"green","bold":true}
tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"selector":"@s"},{"text":" 被救起！",color:"green"}]
execute as @a[team=hide.play.ani,gamemode=adventure] run effect give @s minecraft:speed 3 0 true
playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 1 1.2 1
