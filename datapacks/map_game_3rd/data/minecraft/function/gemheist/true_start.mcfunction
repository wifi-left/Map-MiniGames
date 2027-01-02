##
## 宝石大劫案：开始对局（准备倒计时结束）
##
scoreboard players set gemheist.state state 3
scoreboard players set gemheist.time board 300
scoreboard players set gemheist.spawn.t board 15

## 重新确认队伍位置与状态
execute as @a[team=gemheist.red] in minecraft:overworld run function minecraft:gemheist/team/tp_red
execute as @a[team=gemheist.blue] in minecraft:overworld run function minecraft:gemheist/team/tp_blue
execute as @a[team=gemheist.yellow] in minecraft:overworld run function minecraft:gemheist/team/tp_yellow
execute as @a[team=gemheist.green] in minecraft:overworld run function minecraft:gemheist/team/tp_green

execute as @a[team=gemheist.red] run function minecraft:gemheist/true_start/player
execute as @a[team=gemheist.blue] run function minecraft:gemheist/true_start/player
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/true_start/player
execute as @a[team=gemheist.green] run function minecraft:gemheist/true_start/player

function minecraft:gemheist/gem/spawn_center
function minecraft:gemheist/rules/update_counts
function minecraft:gemheist/display
