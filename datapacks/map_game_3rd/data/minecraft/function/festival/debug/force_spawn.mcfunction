##
## 节日游戏：调试强制在空域随机位置生成指定种类掉落物（春节对局中）
## 用法：/function festival/debug/force_spawn {kind:1}
## kind 1 普通红包 / 2 金色福袋 / 3 炸弹
##
$scoreboard players set festival.drop.kind board $(kind)
scoreboard players set festival.setting.valid board 1
execute unless score festival.drop.kind board matches 1..3 run scoreboard players set festival.setting.valid board 0
execute if score festival.setting.valid board matches 0 run return run tellraw @s ["§c[节日游戏调试] kind 需为 1（普通红包）/2（金色福袋）/3（炸弹）。"]
execute unless score festival.state state matches 3 run return run tellraw @s ["§c[节日游戏调试] 仅对局进行中可强制生成掉落物。"]
execute unless score festival.mode board matches 0 run return run tellraw @s ["§c[节日游戏调试] 仅春节·红包雨模式可强制生成掉落物。"]
execute store result storage minecraft:temp festival_drop.x int 1 run random value 2..52
execute store result storage minecraft:temp festival_drop.z int 1 run random value -400..-350
execute if score festival.drop.kind board matches 1 in minecraft:overworld run function minecraft:festival/redpacket/summon_normal with storage minecraft:temp festival_drop
execute if score festival.drop.kind board matches 2 in minecraft:overworld run function minecraft:festival/redpacket/summon_gold with storage minecraft:temp festival_drop
execute if score festival.drop.kind board matches 3 in minecraft:overworld run function minecraft:festival/redpacket/summon_bomb with storage minecraft:temp festival_drop
tellraw @s ["§a[节日游戏调试] 已强制生成掉落物（kind=",{"score":{"name":"festival.drop.kind","objective":"board"}},"）。"]
