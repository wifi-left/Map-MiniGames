##
## 打地鼠：调试立即公告当前前 3 名排行榜
##
execute unless score whack.state state matches 3 run return run tellraw @s ["§c[打地鼠调试] 仅对局进行中可公告排行榜。"]
function minecraft:whack/show_rank
tellraw @s ["§a[打地鼠调试] 已公告当前前 3 名排行榜。"]
