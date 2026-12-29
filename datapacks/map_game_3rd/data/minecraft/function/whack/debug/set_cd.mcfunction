##
## 打地鼠：调试设置玩家炸弹冷却剩余刻（执行者为玩家）
## 用法：/execute as <玩家> run function whack/debug/set_cd {ticks:20}
##
execute unless score whack.state state matches 1..100 run return run tellraw @s ["§c[打地鼠调试] 仅对局期间可设置冷却。"]
$scoreboard players set @s whack.cd $(ticks)
$tellraw @s ["§a[打地鼠调试] 冷却剩余刻已设为 $(ticks)。"]
