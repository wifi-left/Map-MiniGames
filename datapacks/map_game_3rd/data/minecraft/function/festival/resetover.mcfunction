##
## 节日游戏：准备结束，正式开始（恢复冒险模式、散布出生、启动本模式）
##
execute unless score festival.state state matches 2 run return 0
execute unless entity @a[tag=festival.play] run return run function minecraft:festival/over/over

gamemode adventure @a[tag=festival.play]
# 两模式共用出生散布（竞技场内随机落点）
execute in minecraft:overworld run spreadplayers 27 -375 0 20 under 15 false @a[tag=festival.play,gamemode=adventure]
execute in minecraft:overworld run tp @a[team=festival,tag=!festival.play] 27 28 -375 0 90
execute as @a[tag=festival.play] run function player:full_health

# 初始化对局数据
function minecraft:festival/calc_limit
scoreboard players operation festival.time board = festival.limit board
scoreboard players set festival.elapsed board 0
scoreboard players set festival.alive board 0
execute as @a[tag=festival.play,gamemode=adventure] run scoreboard players add festival.alive board 1
scoreboard players set festival.state state 3

title @a[team=festival] title {"bold":true,"color":"gold","text":"节日游戏"}
execute if score festival.mode board matches 0 run title @a[team=festival] subtitle {"color":"green","text":"春节·红包雨 开始！"}
execute if score festival.mode board matches 1 run title @a[team=festival] subtitle {"color":"green","text":"元旦·烟花大战 开始！"}
execute as @a[tag=festival.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2

# 元旦·烟花大战：发放弩与烟花火箭
execute if score festival.mode board matches 1 run function minecraft:festival/firework/start


