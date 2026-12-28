##
## 抢尾巴：管理员直接设置每局秒数（正整数）
## 用法：/function tail_tag/set_time {seconds:60}
##
execute unless score tail_tag.state state matches 0 run return run tellraw @s ["§c[抢尾巴] 游戏已开始，当前不能设置每局时长。"]
$scoreboard players set tail_tag.limit board $(seconds)
scoreboard players set tail_tag.setting.valid board 0
execute if score tail_tag.limit board matches 1.. run scoreboard players set tail_tag.setting.valid board 1
execute if score tail_tag.setting.valid board matches 0 run scoreboard players set tail_tag.limit board 120
execute if score tail_tag.setting.valid board matches 0 run tellraw @s ["§c[抢尾巴] 时长必须为正整数，已恢复默认 120 秒。"]
execute if score tail_tag.setting.valid board matches 1 run tellraw @s ["§a[抢尾巴] 每局时长已设为 ",{"score":{"name":"tail_tag.limit","objective":"board"}}," 秒（下一场生效）。"]
