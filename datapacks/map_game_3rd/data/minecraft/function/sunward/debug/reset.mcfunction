## 阳光守卫战调试：清场重置并让玩家回等候大厅（与正常退出清理一致）
scoreboard players set sunward.state state 0
schedule clear minecraft:sunward/try_reset
schedule clear minecraft:sunward/over/tp
schedule clear minecraft:sunward/round/after_end
function minecraft:sunward/cleanup/world
tag @a[team=sunward] add sunward.play
execute as @a[tag=sunward.play] run function minecraft:sunward/cleanup/players
scoreboard players set sunward.round board 0
scoreboard players set sunward.time board 0
scoreboard players set sunward.zcount board 0
scoreboard players set sunward.winner board 0
execute in minecraft:overworld run forceload remove -677 31 -619 141
execute as @a[team=sunward,gamemode=!creative] run function minecraft:sunward/join
tellraw @s ["§a[调试] 已重置阳光守卫战场地与队伍状态。"]
