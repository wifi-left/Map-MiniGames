##
## 节日游戏：整场结算（清理场地与状态、按模式排名展示并发放派对积分，5 秒后回大厅/派对下一局）
##
execute if score festival.state state matches 100 run return 0
scoreboard players set festival.state state 100
schedule clear minecraft:festival/try_reset
schedule clear minecraft:festival/over/tp

function minecraft:festival/cleanup/world

team modify festival friendlyFire false
team modify festival collisionRule never

# 按模式排名并发放小游戏派对积分（并列同名次）
execute if score festival.mode board matches 0 run function minecraft:festival/over/redpacket
execute if score festival.mode board matches 1 run function minecraft:festival/over/firework

title @a[team=festival] title {"text":"游戏结束!","color":"gold","bold":true}
execute if score festival.mode board matches 0 run title @a[team=festival] subtitle {"color":"gold","text":"春节·红包雨"}
execute if score festival.mode board matches 1 run title @a[team=festival] subtitle {"color":"aqua","text":"元旦·烟花大战"}

gamemode spectator @a[tag=festival.play]
execute in minecraft:overworld run tp @a[tag=festival.play] 27 28 -375 0 90
clear @a[tag=festival.play]
effect clear @a[tag=festival.play]

tellraw @a[team=festival] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:festival/over/tp 5s replace
