##
## 躲猫猫：动物追踪脉冲的指向表现（以动物为 @s）
##
execute anchored eyes facing entity @a[team=hide.play.hun,gamemode=adventure,distance=..64,sort=nearest,limit=1] eyes run function hideseek/track/pulse_line
execute as @a[team=hide.play.hun,gamemode=adventure,distance=..64,sort=nearest,limit=1] run title @s actionbar [{"text":"你被雷达扫描了！","color":"red"}]
execute if entity @a[team=hide.play.hun,gamemode=adventure,distance=..8] run title @s actionbar [{"text":"追踪：最近敌人非常近（<8 格）","color":"red"}]
execute if entity @a[team=hide.play.hun,gamemode=adventure,distance=9..16] run title @s actionbar [{"text":"追踪：最近敌人很近（约 9-16 格）","color":"yellow"}]
execute if entity @a[team=hide.play.hun,gamemode=adventure,distance=17..32] run title @s actionbar [{"text":"追踪：最近敌人在中距离（约 17-32 格）","color":"gold"}]
execute if entity @a[team=hide.play.hun,gamemode=adventure,distance=33..64] run title @s actionbar [{"text":"追踪：最近敌人较远（约 33-64 格）","color":"gray"}]
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 1.4 1
