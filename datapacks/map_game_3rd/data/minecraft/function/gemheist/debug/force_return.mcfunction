## 强制触发掉线回收（对地面赃物与所有携带赃物的玩家执行回收）
execute as @e[type=interaction,tag=gemheist.gem.ground,tag=gemheist.gem.stolen] at @s run function minecraft:gemheist/gem/ground_timeout_stolen
execute as @a[team=gemheist.red,tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/recover_logout
execute as @a[team=gemheist.blue,tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/recover_logout
execute as @a[team=gemheist.yellow,tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/recover_logout
execute as @a[team=gemheist.green,tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/recover_logout
function minecraft:gemheist/rules/update_counts
