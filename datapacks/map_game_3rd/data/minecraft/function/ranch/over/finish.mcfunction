##
## 兽圈争霸：整场结算（清场、展示胜方与数据，5 秒后回大厅/派对下一局）
##
execute if score ranch.state state matches 100 run return 0
scoreboard players set ranch.state state 100
schedule clear minecraft:ranch/try_reset
schedule clear minecraft:ranch/over/tp

# 清理前刷新存活数用于展示
execute store result score ranch.alive.red board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red]
execute store result score ranch.alive.blue board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue]

# 清理所有怪物、怪物队伍归属、掉落物与投射物
function minecraft:ranch/cleanup/all_entities

# 玩家转为旁观并清理物品与临时状态（仅 ranch.red / ranch.blue 队伍中的本场参与者）
execute as @a[team=ranch.red] run function minecraft:ranch/over/player_freeze
execute as @a[team=ranch.blue] run function minecraft:ranch/over/player_freeze

# 结果展示（逐玩家下发）
tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"兽圈争霸"},"§c游戏结束。"]
execute as @a[team=ranch.red] run function minecraft:ranch/over/notify
execute as @a[team=ranch.blue] run function minecraft:ranch/over/notify

# 小游戏派对积分（胜方 +2；平局双方各 +1；仅对仍在 play 队伍中的本场玩家发放）
execute if score ranch.win.red board matches 1 as @a[team=ranch.red] run function minecraft:small_games/total/win_score {score:2}
execute if score ranch.win.blue board matches 1 as @a[team=ranch.blue] run function minecraft:small_games/total/win_score {score:2}
execute if score ranch.win.draw board matches 1 as @a[team=ranch.red] run function minecraft:small_games/total/win_score {score:1}
execute if score ranch.win.draw board matches 1 as @a[team=ranch.blue] run function minecraft:small_games/total/win_score {score:1}

schedule function minecraft:ranch/over/tp 5s replace
