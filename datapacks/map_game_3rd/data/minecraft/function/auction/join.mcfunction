##
## 盲盒拍卖会：加入等待大厅
##
# 组队统一 API：多人游戏“仅队长可进入 + 队长进入时自动把队员一起拉进来”
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"auction",join:"function auction/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

team join auction @s
team modify auction friendlyFire false
team modify auction collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"gold",text:"盲盒拍卖会"}]
title @s title [{bold:true,color:"gold",text:"盲盒拍卖会"}]
title @s subtitle ["举牌竞价 · 揭晓盲盒！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"盲盒拍卖会"},"§6：2 人以上同场举牌竞拍盲盒！所有人随时可右键举牌加价，每次加价后 10 秒无人加价即定音；放弃或金币不足会退出本轮。成交后才揭晓真实物品与金币价值，而且可能有错误包装！成交扣价并把盲盒价值计入金币；最终金币最多者获胜！\n"]
function minecraft:auction/disclaimer
execute in minecraft:overworld run tp @s -452 -45 376 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 376

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理可能的残留标签与计分
tag @s remove auction.play
tag @s remove auction.in
tag @s remove auction.high
tag @s remove auction.turn
tag @s remove auction.ordered
tag @a remove auction.rank.new
tag @a remove auction.ranked
scoreboard players reset @s auction.gold
scoreboard players reset @s auction.rank
scoreboard players reset @s auction.idx
scoreboard players reset @s auction.rnd
scoreboard players reset @s auction.wins

# 游戏进行中加入：自动旁观
execute if score auction.state state matches 1..99 run function minecraft:auction/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
