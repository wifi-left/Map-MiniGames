## 商贾传奇：刷新骰子显示点数（非线性缓出节奏）
# 随机显示点数（最终步数已在选骰子时确定到 merchant.jump.step）
execute if score merchant.touzi.type board matches 1 store result score merchant.roll.show board run random value 1..6
execute if score merchant.touzi.type board matches 2 store result score merchant.roll.show board run random value 1..3
execute if score merchant.touzi.type board matches 3 store result score merchant.roll.show board run random value 1..12
# 下一次刷新时刻：间隔 1→2→4→6→8 tick 递增
scoreboard players operation merchant.roll.next board = merchant.roll.time board
execute if score merchant.roll.time board matches ..9 run scoreboard players add merchant.roll.next board 1
execute if score merchant.roll.time board matches 10..17 run scoreboard players add merchant.roll.next board 2
execute if score merchant.roll.time board matches 18..25 run scoreboard players add merchant.roll.next board 4
execute if score merchant.roll.time board matches 26..31 run scoreboard players add merchant.roll.next board 6
execute if score merchant.roll.time board matches 32.. run scoreboard players add merchant.roll.next board 8
# 更新副标题数字
title @a[tag=play.total] subtitle [{text:"[",color:gold,bold:true},{score:{name:"merchant.roll.show",objective:"board"},color:yellow,bold:true},{text:"]",color:gold,bold:true}]
# 音效音调随刷新速度降低
execute if score merchant.roll.time board matches ..9 at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 0.6 1.8 1
execute if score merchant.roll.time board matches 10..17 at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 0.6 1.5 1
execute if score merchant.roll.time board matches 18..25 at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 0.6 1.2 1
execute if score merchant.roll.time board matches 26..31 at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 0.6 1.0 1
execute if score merchant.roll.time board matches 32.. at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 0.6 0.8 1
