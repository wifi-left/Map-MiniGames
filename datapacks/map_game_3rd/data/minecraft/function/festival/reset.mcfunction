##
## 节日游戏：清理上一场并初始化本场（静态场地，不 clone）
##
schedule clear minecraft:festival/try_reset
function minecraft:festival/setup
function minecraft:festival/cleanup/world
function minecraft:festival/reset_board

# 清理本游戏队伍残留临时状态（保留 start 打上的 festival.play）
tag @a[team=festival] remove festival.win
tag @a[team=festival] remove festival.tobecalc
scoreboard players reset @a[team=festival] number
scoreboard players set festival.pcount board 0
execute as @a[tag=festival.play] run function minecraft:festival/reset/prepare_player
execute if score festival.pcount board < festival.cfg.min_players board run return run function minecraft:festival/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=festival,tag=!festival.play] 27 28 -375 0 90

# 初始化共享状态
scoreboard players set festival.time board 0
scoreboard players set festival.elapsed board 0
scoreboard players set festival.alive board 0
scoreboard players operation festival.phase board = festival.cfg.prep_seconds board
scoreboard players set festival.state state 2

title @a[team=festival] title {"bold":true,"color":"gold","text":"节日游戏"}
title @a[team=festival] subtitle [{"score":{"name":"festival.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
execute if score festival.mode board matches 0 run tellraw @a[tag=festival.play] ["\n ",{"bold":true,"color":"gold","text":"节日游戏"},"§6（春节·红包雨）：空中随机落下红包、金色福袋和炸弹，靠近自动拾取。普通红包随机 +1~10 分、金色福袋随机 +5~20 分、炸弹随机 -1~-5 分（最低 0 分）；红包存活 30 秒，每秒检测场上数量，少于 32 个则补 1 个；限时结束按个人总分排名（同分并列）！\n"]
execute if score festival.mode board matches 1 run tellraw @a[tag=festival.play] ["\n ",{"bold":true,"color":"gold","text":"节日游戏"},"§6（元旦·烟花大战）：用弩发射烟花火箭互相攻击！每命中一枪固定扣 5 血（20 血 4 枪淘汰），命中 0 血转旁观；只剩你一人立即获胜，或时间到按剩余血量排名（同血量并列），淘汰/获胜发放派对积分！\n"]

