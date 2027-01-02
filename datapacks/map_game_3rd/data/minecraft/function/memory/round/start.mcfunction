##
## 记忆配对：当前玩家回合开始——重置翻牌板、重新洗牌并进入亮牌展示阶段（state=4）
##
execute unless score memory.state state matches 3 run return 0
execute unless entity @a[team=memory,tag=memory.current] run return run function minecraft:memory/turn/next_turn
scoreboard players add memory.round board 1
scoreboard players set memory.pairs_left board 8
scoreboard players set memory.time board 0
scoreboard players operation memory.phase board = memory.cfg.show_seconds board

# 清理上一位玩家的选牌与冷却、全部卡牌状态（保留 number 累计总分）
tag @a[team=memory] remove memory.clicker
scoreboard players set @a[team=memory] memory.sel 0
scoreboard players set @a[team=memory] memory.cd 0
scoreboard players set memory.card.1.st board 0
scoreboard players set memory.card.2.st board 0
scoreboard players set memory.card.3.st board 0
scoreboard players set memory.card.4.st board 0
scoreboard players set memory.card.5.st board 0
scoreboard players set memory.card.6.st board 0
scoreboard players set memory.card.7.st board 0
scoreboard players set memory.card.8.st board 0
scoreboard players set memory.card.9.st board 0
scoreboard players set memory.card.10.st board 0
scoreboard players set memory.card.11.st board 0
scoreboard players set memory.card.12.st board 0
scoreboard players set memory.card.13.st board 0
scoreboard players set memory.card.14.st board 0
scoreboard players set memory.card.15.st board 0
scoreboard players set memory.card.16.st board 0
scoreboard players set memory.card.1.rev board 0
scoreboard players set memory.card.2.rev board 0
scoreboard players set memory.card.3.rev board 0
scoreboard players set memory.card.4.rev board 0
scoreboard players set memory.card.5.rev board 0
scoreboard players set memory.card.6.rev board 0
scoreboard players set memory.card.7.rev board 0
scoreboard players set memory.card.8.rev board 0
scoreboard players set memory.card.9.rev board 0
scoreboard players set memory.card.10.rev board 0
scoreboard players set memory.card.11.rev board 0
scoreboard players set memory.card.12.rev board 0
scoreboard players set memory.card.13.rev board 0
scoreboard players set memory.card.14.rev board 0
scoreboard players set memory.card.15.rev board 0
scoreboard players set memory.card.16.rev board 0

# 全部卡位翻开（先亮牌）；重新洗牌并刷新展示物品
function minecraft:memory/board/uncover_all
function minecraft:memory/gen/start
function minecraft:memory/gen/cards_start
function minecraft:memory/display/set_all

scoreboard players set memory.state state 4
title @a[team=memory] title [{"text":"轮到 ","color":"aqua","bold":true},{"selector":"@a[team=memory,tag=memory.current,limit=1]","color":"gold","bold":true}]
title @a[team=memory] subtitle [{"text":"亮牌 ","color":"yellow"},{"score":{"name":"memory.cfg.show_seconds","objective":"board"},"color":"red"},{"text":" 秒，记住牌面！","color":"yellow"}]
tellraw @a[team=memory] [{"selector":"@a[team=memory,tag=memory.current,limit=1]"},"§e 的回合开始！亮牌 ",{"score":{"name":"memory.cfg.show_seconds","objective":"board"}},"§e 秒，记住牌面！"]
execute as @a[team=memory,tag=memory.current] at @s run playsound minecraft:ui.toast.challenge_complete player @s ~ ~ ~ 0.5 1.2
