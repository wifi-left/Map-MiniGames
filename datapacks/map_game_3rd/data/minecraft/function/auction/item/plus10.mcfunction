##
## 盲盒拍卖会：使用 +10 加价牌（自由竞价，随时可出价）
##
advancement revoke @s only minecraft:auction/use_plus10
execute unless score auction.state state matches 3 run return 0
execute unless entity @s[tag=auction.in] run return 0
execute if entity @s[tag=auction.high] run return 0

scoreboard players operation auction.need board = auction.price board
scoreboard players add auction.need board 10
execute if score @s auction.gold < auction.need board run return run function minecraft:auction/item/not_enough

function minecraft:auction/item/consume
scoreboard players add auction.price board 10
scoreboard players set auction.time board 10
tag @a[team=auction,tag=auction.high] remove auction.high
tag @s add auction.high
tellraw @a[team=auction] [{"selector":"@s","color":"yellow"}," §6加价 +10，当前价 §e",{"score":{"name":"auction.price","objective":"board"},"color":"gold"}," §6金币！"]
execute in minecraft:overworld run playsound minecraft:ui.button.click player @a[team=auction] -452 -59 389 1 1.2 1
function minecraft:auction/turn/give
function minecraft:auction/display/dynamic
function minecraft:auction/hud
function minecraft:auction/flow/check
