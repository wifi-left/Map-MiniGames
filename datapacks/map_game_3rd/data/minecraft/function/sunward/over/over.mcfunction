##
## 阳光守卫战：整场结算（记录胜负、清理、派对积分、5 秒后回大厅）
##
execute if score sunward.state state matches 100 run return 0
scoreboard players set sunward.state state 100
# 结算开始时立即隐藏 BossBar，避免结束后仍显示在屏幕上方
bossbar set minecraft:sunward players
schedule clear minecraft:sunward/try_reset
schedule clear minecraft:sunward/round/after_end
schedule clear minecraft:sunward/over/tp

# 结算胜负：sunward.winner（0=平局 1=红队 2=蓝队）
# 有一方全员离场时，剩余一方直接获胜（提前结束）；双方都在或都无人时按常规规则结算
execute if entity @a[tag=sunward.play,tag=sunward.red] unless entity @a[tag=sunward.play,tag=sunward.blue] run scoreboard players set sunward.winner board 1
execute if entity @a[tag=sunward.play,tag=sunward.red] unless entity @a[tag=sunward.play,tag=sunward.blue] run scoreboard players set sunward.reason board 4
execute if entity @a[tag=sunward.play,tag=sunward.blue] unless entity @a[tag=sunward.play,tag=sunward.red] run scoreboard players set sunward.winner board 2
execute if entity @a[tag=sunward.play,tag=sunward.blue] unless entity @a[tag=sunward.play,tag=sunward.red] run scoreboard players set sunward.reason board 4
execute if entity @a[tag=sunward.play,tag=sunward.red] if entity @a[tag=sunward.play,tag=sunward.blue] run function minecraft:sunward/game/decide_winner
execute unless entity @a[tag=sunward.play,tag=sunward.red] unless entity @a[tag=sunward.play,tag=sunward.blue] run function minecraft:sunward/game/decide_winner

# 清理场地并把参与者转为旁观
function minecraft:sunward/cleanup/world
gamemode spectator @a[tag=sunward.play]
execute in minecraft:overworld run tp @a[tag=sunward.play] -648 -10 79 180 90
execute as @a[tag=sunward.play] run experience set @s 0 levels
execute as @a[tag=sunward.play] run experience set @s 0 points

title @a[team=sunward] title {text:"游戏结束",color:"gold",bold:true}
tellraw @a[team=sunward] ["\n§a§l[阳光守卫战]§r §a结算结果\n"]
tellraw @a[team=sunward] ["§7第 1 轮（红队防守）§f核心剩余：",{"score":{"name":"sunward.r1.defhp","objective":"board"}}," §8| §7蓝队进攻伤害：",{"score":{"name":"sunward.r1.dmg","objective":"board"}}," §8| §7破核心用时：",{"score":{"name":"sunward.r1.break","objective":"board"}},"§7 秒\n"]
tellraw @a[team=sunward] ["§7第 2 轮（蓝队防守）§f核心剩余：",{"score":{"name":"sunward.r2.defhp","objective":"board"}}," §8| §7红队进攻伤害：",{"score":{"name":"sunward.r2.dmg","objective":"board"}}," §8| §7破核心用时：",{"score":{"name":"sunward.r2.break","objective":"board"}},"§7 秒\n"]

execute if score sunward.winner board matches 1 run title @a[tag=sunward.red] title {text:"红队胜利！",color:"red",bold:true}
execute if score sunward.winner board matches 1 run title @a[tag=sunward.blue] title {text:"蓝队失败",color:"gray",bold:true}
execute if score sunward.winner board matches 2 run title @a[tag=sunward.blue] title {text:"蓝队胜利！",color:"blue",bold:true}
execute if score sunward.winner board matches 2 run title @a[tag=sunward.red] title {text:"红队失败",color:"gray",bold:true}
execute if score sunward.winner board matches 0 run title @a[team=sunward] title {text:"平局",color:"yellow",bold:true}
# 具体胜因文案（按 sunward.reason 分支；红队进攻数据在 r2.*，蓝队进攻数据在 r1.*）
execute if score sunward.winner board matches 1 if score sunward.reason board matches 1 run tellraw @a[team=sunward] ["§c§l红队获胜！§7（防守轮核心剩余血量更高：",{"score":{"name":"sunward.r1.defhp","objective":"board"},"color":"yellow"},"§7 > ",{"score":{"name":"sunward.r2.defhp","objective":"board"},"color":"yellow"},"§7）"]
execute if score sunward.winner board matches 1 if score sunward.reason board matches 2 run tellraw @a[team=sunward] ["§c§l红队获胜！§7（双方均击破核心，红队破核用时更短：",{"score":{"name":"sunward.r2.break","objective":"board"},"color":"yellow"},"§7s < ",{"score":{"name":"sunward.r1.break","objective":"board"},"color":"yellow"},"§7s）"]
execute if score sunward.winner board matches 1 if score sunward.reason board matches 3 run tellraw @a[team=sunward] ["§c§l红队获胜！§7（核心剩余血量相同，红队进攻累计伤害更高：",{"score":{"name":"sunward.r2.dmg","objective":"board"},"color":"yellow"},"§7 > ",{"score":{"name":"sunward.r1.dmg","objective":"board"},"color":"yellow"},"§7）"]
execute if score sunward.winner board matches 1 if score sunward.reason board matches 4 run tellraw @a[team=sunward] ["§c§l红队获胜！§7（对方全员离场，提前结束）"]
execute if score sunward.winner board matches 2 if score sunward.reason board matches 1 run tellraw @a[team=sunward] ["§9§l蓝队获胜！§7（防守轮核心剩余血量更高：",{"score":{"name":"sunward.r2.defhp","objective":"board"},"color":"yellow"},"§7 > ",{"score":{"name":"sunward.r1.defhp","objective":"board"},"color":"yellow"},"§7）"]
execute if score sunward.winner board matches 2 if score sunward.reason board matches 2 run tellraw @a[team=sunward] ["§9§l蓝队获胜！§7（双方均击破核心，蓝队破核用时更短：",{"score":{"name":"sunward.r1.break","objective":"board"},"color":"yellow"},"§7s < ",{"score":{"name":"sunward.r2.break","objective":"board"},"color":"yellow"},"§7s）"]
execute if score sunward.winner board matches 2 if score sunward.reason board matches 3 run tellraw @a[team=sunward] ["§9§l蓝队获胜！§7（核心剩余血量相同，蓝队进攻累计伤害更高：",{"score":{"name":"sunward.r1.dmg","objective":"board"},"color":"yellow"},"§7 > ",{"score":{"name":"sunward.r2.dmg","objective":"board"},"color":"yellow"},"§7）"]
execute if score sunward.winner board matches 2 if score sunward.reason board matches 4 run tellraw @a[team=sunward] ["§9§l蓝队获胜！§7（对方全员离场，提前结束）"]
execute if score sunward.winner board matches 0 if score sunward.r1.defhp board matches 0 if score sunward.r2.defhp board matches 0 run tellraw @a[team=sunward] ["§e§l平局！§7（双方均击破核心，破核用时相同）"]
execute if score sunward.winner board matches 0 unless score sunward.r1.defhp board matches 0 unless score sunward.r2.defhp board matches 0 run tellraw @a[team=sunward] ["§e§l平局！§7（核心剩余血量与进攻累计伤害均相同）"]

# 小游戏派对积分：胜方成员 +2；平局双方成员各 +1（win_score 仅对带 play.total 的派对玩家生效）
execute if score sunward.winner board matches 1 as @a[tag=sunward.play,tag=sunward.red] run function minecraft:small_games/total/win_score {score:2}
execute if score sunward.winner board matches 2 as @a[tag=sunward.play,tag=sunward.blue] run function minecraft:small_games/total/win_score {score:2}
execute if score sunward.winner board matches 0 as @a[tag=sunward.play,tag=sunward.red] run function minecraft:small_games/total/win_score {score:1}
execute if score sunward.winner board matches 0 as @a[tag=sunward.play,tag=sunward.blue] run function minecraft:small_games/total/win_score {score:1}

title @a[team=sunward] subtitle {text:"5 秒后返回大厅",color:"gray"}
tellraw @a[team=sunward] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:sunward/over/tp 5s replace
