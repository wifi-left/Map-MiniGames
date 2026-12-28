##
## 激流回旋：整场结算（恢复场地、清理与结束展示；派对给分已在完赛时按完成先后发放），5 秒后回大厅/派对下一局
##
execute if score riptide.state state matches 100 run return 0
scoreboard players set riptide.state state 100
schedule clear minecraft:riptide/try_reset
schedule clear minecraft:riptide/over/tp

# 恢复起点玻璃等待围墙并清理掉落物
function minecraft:riptide/cleanup/world

# 参与者转旁观并移到起点旁观位（保留 play.total 标签供之后的派对下一局流程）
tag @a[team=riptide] remove riptide.in_finish
tag @a[team=riptide] remove riptide.in_cp
tag @a[team=riptide] remove riptide.checkpoint
tag @a[team=riptide] remove riptide.finish
gamemode spectator @a[team=riptide]
execute in parkourworld run tp @a[team=riptide] 641 -46 4 -90 0
clear @a[team=riptide]
item replace entity @a[team=riptide] armor.feet with air

title @a[team=riptide] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=riptide] subtitle {"color":"aqua","text":"激流回旋"}
tellraw @a[team=riptide] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:riptide/over/tp 5s replace
