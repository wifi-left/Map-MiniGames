##
## 幽匿潜行：管理员直接设置每局秒数（正整数）
## 用法：/function sculk/set_time {seconds:180}
##
execute unless score sculk.state state matches 0 run return run tellraw @s ["§c[幽匿潜行] 游戏已开始，当前不能设置每局时长。"]
$scoreboard players set sculk.limit board $(seconds)
scoreboard players set sculk.setting.valid board 0
execute if score sculk.limit board matches 1.. run scoreboard players set sculk.setting.valid board 1
execute if score sculk.setting.valid board matches 0 run scoreboard players set sculk.limit board 240
execute if score sculk.setting.valid board matches 0 run tellraw @s ["§c[幽匿潜行] 时长必须为正整数，已恢复默认 240 秒。"]
execute if score sculk.setting.valid board matches 1 run tellraw @s ["§a[幽匿潜行] 每局时长已设为 ",{"score":{"name":"sculk.limit","objective":"board"},"color":"yellow"},{"text":" 秒（下一场生效）。","color":"green"}]
