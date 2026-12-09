$scoreboard players set hide.l$(id) board 1
scoreboard players add hide.litcnt board 1
$setblock $(x) $(y) $(z) soul_campfire[lit=true] replace
$execute positioned $(x) $(y) $(z) run playsound minecraft:block.beacon.activate player @a ~ ~ ~ 1 1 1
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"一个节点被点亮！节点位置会升起光柱。",color:"green"}]
$execute positioned $(x) $(y) $(z) as @a[team=hide.play.ani,gamemode=adventure,distance=..3,sort=nearest,limit=1] run tag @s add hide.completer
$execute positioned $(x) $(y) $(z) as @a[team=hide.play.ani,gamemode=adventure,distance=..3,tag=hide.completer] run function hideseek/cp/add {n:4}
$execute positioned $(x) $(y) $(z) as @a[team=hide.play.ani,gamemode=adventure,distance=..3,tag=!hide.completer] run function hideseek/cp/add {n:1}
$execute positioned $(x) $(y) $(z) as @a[team=hide.play.ani,gamemode=adventure,distance=..3,tag=hide.completer] run tellraw @s [{"text":"[躲猫猫] 你点亮了节点！贡献 +4",color:"green"}]
$execute positioned $(x) $(y) $(z) as @a[team=hide.play.ani,gamemode=adventure,distance=..3,tag=hide.completer] run title @s title {"text":"节点已点亮！","color":"green","bold":true}
title @s actionbar [{"text":"正在点亮：","color":"gold"},{"text":"2","color":"yellow"},{"text":" / ","color":"dark_gray"},{"score":{"name":"hide.need","objective":"board"},"color":"yellow"}]
tag @a[tag=hide.completer] remove hide.completer
execute as @a[team=hide.play.ani,gamemode=adventure] run effect give @s minecraft:speed 2 0 true
