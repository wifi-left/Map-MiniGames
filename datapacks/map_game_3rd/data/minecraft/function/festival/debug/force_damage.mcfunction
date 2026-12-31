##
## 节日游戏：调试强制 force_damage 扣血（执行者为玩家，元旦对局中）
## 用法：/execute as <玩家> run function festival/debug/force_damage {amount:5}
##
$scoreboard players set festival.setting.tmp board $(amount)
scoreboard players set festival.setting.valid board 1
execute unless score festival.setting.tmp board matches 0.. run scoreboard players set festival.setting.valid board 0
execute if score festival.setting.valid board matches 0 run return run tellraw @s ["§c[节日游戏调试] amount 需为 >= 0 的数。"]
execute unless score festival.state state matches 3 run return run tellraw @s ["§c[节日游戏调试] 仅对局进行中可强制扣血。"]
execute unless score festival.mode board matches 1 run return run tellraw @s ["§c[节日游戏调试] 仅元旦·烟花大战模式可强制扣血。"]
execute unless entity @s[tag=festival.play,gamemode=adventure] run return run tellraw @s ["§c[节日游戏调试] 需要对局中的存活玩家执行。"]
$execute if score festival.setting.valid board matches 1 run damage @s $(amount) minecraft:force_damage
$tellraw @s ["§a[节日游戏调试] 已强制造成 $(amount) 点 force_damage。"]
