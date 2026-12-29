##
## 记忆配对：调试设置玩家冷却剩余刻（执行者为玩家）
## 用法：/execute as <玩家> run function memory/debug/set_cd {ticks:0}
##
$scoreboard players set @s memory.cd $(ticks)
$tellraw @s ["§a[记忆配对调试] 冷却剩余刻已设为 $(ticks)。"]
