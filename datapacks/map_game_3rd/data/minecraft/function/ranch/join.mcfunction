##
## 兽圈争霸：加入等候大厅
## 入口：/function ranch/join（或快捷开始「休闲类游戏」/小游戏派对）
##
# 组队统一 API：多人游戏“仅队长可进入 + 队长进入时自动把队员一起拉进来”
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"ranch",join:"function ranch/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
# 准备阶段参与者仍在 ranch 队伍（冒险模式），分队后为 ranch.red / ranch.blue 队伍成员
execute if score ranch.state state matches 1 if entity @s[team=ranch,gamemode=adventure] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
execute if score ranch.state state matches 2..99 if entity @s[team=ranch.red] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
execute if score ranch.state state matches 2..99 if entity @s[team=ranch.blue] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]

team join ranch @s
# 阶段一允许玩家互相击退（抗性 25 保证不掉血）；其余状态保持关闭互伤
execute unless score ranch.state state matches 3 run team modify ranch friendlyFire false
team modify ranch collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"aqua",text:" 兽圈争霸"}]
title @s title [{bold:true,color:"aqua",text:"兽圈争霸"}]
title @s subtitle ["驱赶野兽 · 兽圈对决！"]
tellraw @s ["\n ",{bold:true,color:"aqua",text:"兽圈争霸"},"§6：阶段一把怪物击退进自家兽圈（蓝=绿宝石块、红=金块）即可捕获；阶段二双方捕获怪在中央竞技场对决，最后存活的一方获胜！\n"]
execute in minecraft:overworld run function minecraft:ranch/tp/lobby

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分项与武器
clear @s *[custom_data~{ranch_weapon:1}]
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
advancement revoke @s only ranch/player_hurt_by_mob_heavy
advancement revoke @s only ranch/player_hurt_by_mob_light

# 游戏进行中加入：自动旁观当前阶段位置，等本场结束后参加下一场
execute if score ranch.state state matches 1..99 run function minecraft:ranch/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
