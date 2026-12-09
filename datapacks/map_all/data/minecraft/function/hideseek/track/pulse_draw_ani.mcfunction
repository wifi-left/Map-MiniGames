##
## 躲猫猫：猎人追踪脉冲的指向表现（以猎人为 @s）
##
execute anchored eyes facing entity @a[team=hide.play.ani,gamemode=adventure,distance=..64,sort=nearest,limit=1] eyes run function hideseek/track/pulse_line
execute as @a[team=hide.play.ani,gamemode=adventure,distance=..64,sort=nearest,limit=1] run title @s actionbar [{"text":"你被雷达扫描了！","color":"red"}]
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=..8] run title @s actionbar [{"text":"追踪：最近动物非常近（<8 格）","color":"red"}]
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=9..16] run title @s actionbar [{"text":"追踪：最近动物很近（约 9-16 格）","color":"yellow"}]
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=17..32] run title @s actionbar [{"text":"追踪：最近动物在中距离（约 17-32 格）","color":"gold"}]
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=33..64] run title @s actionbar [{"text":"追踪：最近动物较远（约 33-64 格）","color":"gray"}]
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 1.4 1
