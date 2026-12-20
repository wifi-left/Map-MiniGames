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

# 玩家转为旁观并清理物品与临时状态（保留 ranch.play 以便展示与后续传送）
execute as @a[tag=ranch.play] run function minecraft:ranch/over/player_freeze

# 结果展示
execute if score ranch.win.red board matches 1 run title @a[tag=ranch.play] title {text:"红队获胜！",color:"red",bold:true}
execute if score ranch.win.blue board matches 1 run title @a[tag=ranch.play] title {text:"蓝队获胜！",color:"blue",bold:true}
execute if score ranch.win.draw board matches 1 run title @a[tag=ranch.play] title {text:"平局！",color:"gold",bold:true}
title @a[tag=ranch.play] subtitle {text:"兽圈争霸",color:"aqua"}
tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"兽圈争霸"},"§c游戏结束。"]
tellraw @a[tag=ranch.play] ["§6[兽圈争霸] §7本局捕获：§c红 ",{"score":{"name":"ranch.captured.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.captured.blue","objective":"board"}}," §7| 最终存活：§c红 ",{"score":{"name":"ranch.alive.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.alive.blue","objective":"board"}}]
tellraw @a[tag=ranch.play] ["§e你将在 §c5s §e后返回等候大厅。"]

# 小游戏派对积分（胜方 +2；平局双方各 +1）
execute if score ranch.win.red board matches 1 as @a[tag=ranch.play,team=ranch.red] run function minecraft:small_games/total/win_score {score:2}
execute if score ranch.win.blue board matches 1 as @a[tag=ranch.play,team=ranch.blue] run function minecraft:small_games/total/win_score {score:2}
execute if score ranch.win.draw board matches 1 as @a[tag=ranch.play] run function minecraft:small_games/total/win_score {score:1}

execute as @a[tag=ranch.play] at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1 1
schedule function minecraft:ranch/over/tp 5s replace
