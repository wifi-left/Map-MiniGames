##
## 掉落：管理员直接设置每局秒数（正整数）
## 用法：/function platform_drop/set_time {seconds:60}
##
execute unless score platform_drop.state state matches 0 run return run tellraw @s ["§c[掉落] 游戏已开始，当前不能设置每局时长。"]
$scoreboard players set platform_drop.limit board $(seconds)
scoreboard players set platform_drop.setting.valid board 0
execute if score platform_drop.limit board matches 1.. run scoreboard players set platform_drop.setting.valid board 1
execute if score platform_drop.setting.valid board matches 0 run scoreboard players set platform_drop.limit board 120
execute if score platform_drop.setting.valid board matches 0 run tellraw @s ["§c[掉落] 时长必须为正整数，已恢复默认 120 秒。"]
execute if score platform_drop.setting.valid board matches 1 run tellraw @s ["§a[掉落] 每局时长已设为 ",{"score":{"name":"platform_drop.limit","objective":"board"}}," 秒（下一场生效）。"]
